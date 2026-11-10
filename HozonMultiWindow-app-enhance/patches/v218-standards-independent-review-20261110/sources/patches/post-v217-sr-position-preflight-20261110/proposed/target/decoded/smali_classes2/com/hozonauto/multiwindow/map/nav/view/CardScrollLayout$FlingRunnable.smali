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
    .locals 2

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
    .locals 0

    .line 735
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;)V

    return-void
.end method

.method static synthetic access$100(Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;)Landroid/widget/Scroller;
    .locals 0

    .line 735
    iget-object p0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    return-object p0
.end method

.method private scrollToNext(I)V
    .locals 7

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

    if-ne v1, p1, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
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
    .locals 7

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
    .locals 5

    .line 826
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    iget-boolean v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->isInBigLayout:Z

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    .line 827
    iget v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I

    if-ne v1, v3, :cond_0

    move v2, v3

    :cond_0
    iput-boolean v2, v0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->isMoveFromUser:Z

    goto :goto_0

    .line 829
    :cond_1
    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->tbtLayout:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_3

    .line 830
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    iget v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I

    const/4 v4, 0x2

    if-ne v1, v4, :cond_2

    move v2, v3

    :cond_2
    iput-boolean v2, v0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->isMoveFromUser:Z

    goto :goto_0

    .line 832
    :cond_3
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    iget v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I

    if-ne v1, v3, :cond_4

    move v2, v3

    :cond_4
    iput-boolean v2, v0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->isMoveFromUser:Z

    :goto_0
    return-void
.end method


# virtual methods
.method public getIntervalWidth()I
    .locals 1

    .line 754
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    return v0
.end method

.method public isFinished()Z
    .locals 1

    .line 750
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    return v0
.end method

.method public run()V
    .locals 5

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

    if-nez v2, :cond_0

    if-eqz v0, :cond_0

    .line 893
    iput v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->mLastScrollX:I

    .line 894
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mainHandler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 896
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mainHandler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 897
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    .line 898
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->requestLayout()V
    # sr_position_005_begin
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->sPositionTerminal()V
    # sr_position_005_end

    :goto_0
    return-void
.end method

.method start(I)V
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    .line 839
    :goto_0
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 840
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 841
    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    const/16 v3, 0x8

    if-eq v2, v3, :cond_0

    move v0, v1

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 846
    :cond_1
    :goto_1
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

    if-eqz v2, :cond_2

    .line 851
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->access$200(Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;)I

    move-result v1

    div-int/2addr v1, v3

    .line 853
    :cond_2
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    if-le p1, v1, :cond_4

    .line 855
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->access$300(Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;)I

    move-result p1

    if-ne p1, v3, :cond_3

    .line 856
    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->scrollToNext(I)V

    goto :goto_2

    .line 858
    :cond_3
    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->scrollToPrev(I)V

    goto :goto_2

    :cond_4
    mul-int/lit8 p1, v0, -0x1

    .line 862
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->getIntervalWidth()I

    move-result v1

    rem-int/2addr p1, v1

    .line 863
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->getIntervalWidth()I

    move-result v1

    div-int/2addr v1, v3

    if-ge p1, v1, :cond_5

    .line 865
    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->scrollToPrev(I)V

    goto :goto_2

    .line 870
    :cond_5
    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->scrollToNext(I)V

    .line 875
    :goto_2
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->mainHandler:Landroid/os/Handler;

    invoke-virtual {p1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public updateCurrentPage(I)V
    .locals 4

    .line 758
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->getIntervalWidth()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_4

    :cond_0
    const/4 v0, 0x0

    move v1, v0

    .line 762
    :goto_0
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 763
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 764
    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    const/16 v3, 0x8

    if-eq v2, v3, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    move v1, v0

    .line 769
    :goto_1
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
    :goto_2
    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v3

    if-ge p1, v3, :cond_4

    .line 774
    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {v3, p1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_3

    add-int/lit8 v2, v2, 0x1

    :cond_3
    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    :cond_4
    if-gez v1, :cond_5

    move v1, v0

    goto :goto_3

    :cond_5
    if-lt v1, v2, :cond_6

    add-int/lit8 v1, v2, -0x1

    .line 784
    :cond_6
    :goto_3
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    iget p1, p1, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I

    if-ne v1, p1, :cond_7

    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result p1

    if-eqz p1, :cond_a

    .line 785
    :cond_7
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    iget v2, p1, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I

    iput v2, p1, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->lastPage:I

    .line 786
    iput v1, p1, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I

    .line 787
    sget v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    sget v2, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->SMALL_CARD:I

    if-ne v1, v2, :cond_8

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
    :cond_8
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result p1

    if-eqz p1, :cond_9

    .line 791
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/multiwindow/MainActivity;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/MainActivity;->sendCompassWidgetBroadcast()V

    .line 793
    :cond_9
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

    if-eqz v0, :cond_a

    .line 795
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->getCurrentVisualPage()I

    move-result p1

    invoke-interface {v0, p1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$ICardScrollChangeListener;->onPageChanged(I)V

    :cond_a
    :goto_4
    return-void
.end method

.method private sPositionTerminal()V
    .locals 2
    :try_start_position
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;
    const/4 v1, 2
    invoke-virtual {v0, v1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->sPosition(I)V
    :try_end_position
    .catch Ljava/lang/Throwable; {:try_start_position .. :try_end_position} :catch_position
    return-void
    :catch_position
    move-exception v0
    return-void
.end method
