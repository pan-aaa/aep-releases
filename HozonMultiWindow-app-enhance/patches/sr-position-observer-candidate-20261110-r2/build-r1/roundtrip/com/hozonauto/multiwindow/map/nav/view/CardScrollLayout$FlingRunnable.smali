.class Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;
.super Ljava/lang/Object;
.source "CardScrollLayout.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FlingRunnable"
.end annotation


# instance fields
.field private mLastScrollX:I

.field private final mScroller:Landroid/widget/Scroller;

.field private final sInterpolator:Landroid/view/animation/Interpolator;

.field final synthetic this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;


# direct methods
.method private constructor <init>(Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;)V
    .registers 4

    .line 745
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 738
    new-instance v0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable$1;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->sInterpolator:Landroid/view/animation/Interpolator;

    .line 746
    new-instance v0, Landroid/widget/Scroller;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->sInterpolator:Landroid/view/animation/Interpolator;

    invoke-direct {v0, p1, v1}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$1;)V
    .registers 3

    .line 735
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;)V

    return-void
.end method

.method static synthetic access$100(Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;)Landroid/widget/Scroller;
    .registers 1

    .line 735
    iget-object p0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    return-object p0
.end method

.method private sPositionTerminal()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->sPosition(I)V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_6} :catch_7

    return-void

    :catch_7
    move-exception v0

    return-void
.end method

.method private scrollToNext(I)V
    .registers 9

    const/4 v0, 0x0

    .line 801
    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->mLastScrollX:I

    mul-int/lit8 p1, p1, -0x1

    .line 802
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->getIntervalWidth()I

    move-result v1

    rem-int/2addr p1, v1

    .line 803
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->getIntervalWidth()I

    move-result v1

    sub-int/2addr v1, p1

    .line 804
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->getIntervalWidth()I

    move-result p1

    if-ne v1, p1, :cond_16

    goto :goto_17

    :cond_16
    move v0, v1

    :goto_17
    neg-int p1, v0

    .line 809
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x3c

    move v4, p1

    invoke-virtual/range {v1 .. v6}, Landroid/widget/Scroller;->startScroll(IIIII)V

    .line 810
    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->updateCurrentPage(I)V

    .line 811
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->setMoveFromUserTag()V

    .line 812
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "scrollToNext isMoveFromUser="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    iget-boolean v1, v1, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->isMoveFromUser:Z

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ",currentPage="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    iget v1, v1, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " extraLeftPositive:"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "zzy"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private scrollToPrev(I)V
    .registers 9

    const/4 v0, 0x0

    .line 816
    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->mLastScrollX:I

    mul-int/lit8 p1, p1, -0x1

    .line 817
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->getIntervalWidth()I

    move-result v0

    rem-int/2addr p1, v0

    .line 819
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x3c

    move v4, p1

    invoke-virtual/range {v1 .. v6}, Landroid/widget/Scroller;->startScroll(IIIII)V

    .line 820
    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->updateCurrentPage(I)V

    .line 821
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->setMoveFromUserTag()V

    .line 822
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "scrollToPrev isMoveFromUser="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    iget-boolean v1, v1, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->isMoveFromUser:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ",currentPage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    iget v1, v1, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " extraLeftPositive:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "zzy"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private setMoveFromUserTag()V
    .registers 6

    .line 826
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    iget-boolean v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->isInBigLayout:Z

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_10

    .line 827
    iget v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I

    if-ne v1, v3, :cond_d

    move v2, v3

    :cond_d
    iput-boolean v2, v0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->isMoveFromUser:Z

    goto :goto_2e

    .line 829
    :cond_10
    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->tbtLayout:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_25

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_25

    .line 830
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    iget v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I

    const/4 v4, 0x2

    if-ne v1, v4, :cond_22

    move v2, v3

    :cond_22
    iput-boolean v2, v0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->isMoveFromUser:Z

    goto :goto_2e

    .line 832
    :cond_25
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    iget v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I

    if-ne v1, v3, :cond_2c

    move v2, v3

    :cond_2c
    iput-boolean v2, v0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->isMoveFromUser:Z

    :goto_2e
    return-void
.end method


# virtual methods
.method public getIntervalWidth()I
    .registers 2

    .line 754
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    return v0
.end method

.method public isFinished()Z
    .registers 2

    .line 750
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    return v0
.end method

.method public run()V
    .registers 6

    .line 880
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->computeScrollOffset()Z

    move-result v0

    .line 882
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v1}, Landroid/widget/Scroller;->getCurrX()I

    move-result v1

    .line 883
    iget v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->mLastScrollX:I

    sub-int v2, v1, v2

    .line 889
    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    const/4 v4, 0x0

    invoke-virtual {v3, v2, v4}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->trackMotionScroll(IZ)Z

    move-result v2

    if-nez v2, :cond_25

    if-eqz v0, :cond_25

    .line 893
    iput v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->mLastScrollX:I

    .line 894
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mainHandler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_39

    .line 896
    :cond_25
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mainHandler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 897
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    .line 898
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->requestLayout()V

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->sPositionTerminal()V

    :goto_39
    return-void
.end method

.method start(I)V
    .registers 6

    const/4 v0, 0x0

    move v1, v0

    .line 839
    :goto_2
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_1d

    .line 840
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 841
    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    const/16 v3, 0x8

    if-eq v2, v3, :cond_1a

    move v0, v1

    goto :goto_1d

    :cond_1a
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 846
    :cond_1d
    :goto_1d
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v0

    .line 849
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->access$200(Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;)I

    move-result v1

    .line 850
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result v2

    const/4 v3, 0x2

    if-eqz v2, :cond_3b

    .line 851
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->access$200(Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;)I

    move-result v1

    div-int/2addr v1, v3

    .line 853
    :cond_3b
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    if-le p1, v1, :cond_51

    .line 855
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->access$300(Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;)I

    move-result p1

    if-ne p1, v3, :cond_4d

    .line 856
    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->scrollToNext(I)V

    goto :goto_66

    .line 858
    :cond_4d
    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->scrollToPrev(I)V

    goto :goto_66

    :cond_51
    mul-int/lit8 p1, v0, -0x1

    .line 862
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->getIntervalWidth()I

    move-result v1

    rem-int/2addr p1, v1

    .line 863
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->getIntervalWidth()I

    move-result v1

    div-int/2addr v1, v3

    if-ge p1, v1, :cond_63

    .line 865
    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->scrollToPrev(I)V

    goto :goto_66

    .line 870
    :cond_63
    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->scrollToNext(I)V

    .line 875
    :goto_66
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mainHandler:Landroid/os/Handler;

    invoke-virtual {p1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public updateCurrentPage(I)V
    .registers 6

    .line 758
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v0

    if-eqz v0, :cond_cb

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->getIntervalWidth()I

    move-result v0

    if-nez v0, :cond_10

    goto/16 :goto_cb

    :cond_10
    const/4 v0, 0x0

    move v1, v0

    .line 762
    :goto_12
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_2c

    .line 763
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 764
    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    const/16 v3, 0x8

    if-eq v2, v3, :cond_29

    goto :goto_2d

    :cond_29
    add-int/lit8 v1, v1, 0x1

    goto :goto_12

    :cond_2c
    move v1, v0

    .line 769
    :goto_2d
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v1

    add-int/2addr v1, p1

    mul-int/lit8 v1, v1, -0x1

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->getIntervalWidth()I

    move-result p1

    div-int/2addr v1, p1

    move p1, v0

    move v2, p1

    .line 773
    :goto_41
    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v3

    if-ge p1, v3, :cond_5a

    .line 774
    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {v3, p1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_57

    add-int/lit8 v2, v2, 0x1

    :cond_57
    add-int/lit8 p1, p1, 0x1

    goto :goto_41

    :cond_5a
    if-gez v1, :cond_5e

    move v1, v0

    goto :goto_62

    :cond_5e
    if-lt v1, v2, :cond_62

    add-int/lit8 v1, v2, -0x1

    .line 784
    :cond_62
    :goto_62
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    iget p1, p1, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I

    if-ne v1, p1, :cond_6e

    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result p1

    if-eqz p1, :cond_cb

    .line 785
    :cond_6e
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    iget v2, p1, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I

    iput v2, p1, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->lastPage:I

    .line 786
    iput v1, p1, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I

    .line 787
    sget v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    sget v2, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->SMALL_CARD:I

    if-ne v1, v2, :cond_8f

    .line 788
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->getCurrentVisualPage()I

    move-result v1

    const-string v2, "smallCardIndex"

    invoke-static {p1, v2, v1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 790
    :cond_8f
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result p1

    if-eqz p1, :cond_a0

    .line 791
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/multiwindow/MainActivity;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/MainActivity;->sendCompassWidgetBroadcast()V

    .line 793
    :cond_a0
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v1

    add-int/lit8 v1, v1, -0xc

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    iget v3, v2, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->SmallHalfLength:I

    mul-int/lit8 v3, v3, 0x2

    sub-int/2addr v1, v3

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v2

    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v3

    add-int/lit8 v3, v3, -0xc

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/widget/FrameLayout;->invalidate(IIII)V

    .line 794
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    iget-object v0, p1, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->cardScrollChangeListener:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$ICardScrollChangeListener;

    if-eqz v0, :cond_cb

    .line 795
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->getCurrentVisualPage()I

    move-result p1

    invoke-interface {v0, p1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$ICardScrollChangeListener;->onPageChanged(I)V

    :cond_cb
    :goto_cb
    return-void
.end method
