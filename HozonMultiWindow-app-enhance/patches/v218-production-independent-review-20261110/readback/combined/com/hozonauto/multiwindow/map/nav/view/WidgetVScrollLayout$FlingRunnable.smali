.class Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;
.super Ljava/lang/Object;
.source "WidgetVScrollLayout.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FlingRunnable"
.end annotation


# instance fields
.field private mLastScrollY:I

.field private final mScroller:Landroid/widget/Scroller;

.field private final sInterpolator:Landroid/view/animation/Interpolator;

.field final synthetic this$0:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;


# direct methods
.method private constructor <init>(Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;)V
    .registers 4

    .line 646
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 639
    new-instance v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable$1;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->sInterpolator:Landroid/view/animation/Interpolator;

    .line 647
    new-instance v0, Landroid/widget/Scroller;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->sInterpolator:Landroid/view/animation/Interpolator;

    invoke-direct {v0, p1, v1}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$1;)V
    .registers 3

    .line 636
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;)V

    return-void
.end method

.method static synthetic access$100(Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;)Landroid/widget/Scroller;
    .registers 1

    .line 636
    iget-object p0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    return-object p0
.end method

.method private scrollToNext(I)V
    .registers 9

    const/4 v0, 0x0

    .line 698
    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->mLastScrollY:I

    mul-int/lit8 p1, p1, -0x1

    .line 699
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->getIntervalHeight()I

    move-result v1

    rem-int/2addr p1, v1

    .line 700
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->getIntervalHeight()I

    move-result v1

    sub-int/2addr v1, p1

    .line 701
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->getIntervalHeight()I

    move-result p1

    if-ne v1, p1, :cond_16

    goto :goto_17

    :cond_16
    move v0, v1

    :goto_17
    neg-int p1, v0

    .line 706
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v6, 0x3c

    move v5, p1

    invoke-virtual/range {v1 .. v6}, Landroid/widget/Scroller;->startScroll(IIIII)V

    .line 707
    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->updateCurrentPage(I)V

    return-void
.end method

.method private scrollToPrev(I)V
    .registers 9

    const/4 v0, 0x0

    .line 713
    iput v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->mLastScrollY:I

    mul-int/lit8 p1, p1, -0x1

    .line 714
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->getIntervalHeight()I

    move-result v0

    rem-int/2addr p1, v0

    .line 716
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v6, 0x3c

    move v5, p1

    invoke-virtual/range {v1 .. v6}, Landroid/widget/Scroller;->startScroll(IIIII)V

    .line 717
    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->updateCurrentPage(I)V

    return-void
.end method


# virtual methods
.method public getIntervalHeight()I
    .registers 2

    .line 655
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getHeight()I

    move-result v0

    return v0
.end method

.method public isFinished()Z
    .registers 2

    .line 651
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    return v0
.end method

.method public run()V
    .registers 6

    .line 765
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->computeScrollOffset()Z

    move-result v0

    .line 767
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v1}, Landroid/widget/Scroller;->getCurrY()I

    move-result v1

    .line 768
    iget v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->mLastScrollY:I

    sub-int v2, v1, v2

    .line 774
    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    const/4 v4, 0x0

    invoke-virtual {v3, v2, v4}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->trackMotionScroll(IZ)Z

    move-result v2

    if-nez v2, :cond_25

    if-eqz v0, :cond_25

    .line 778
    iput v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->mLastScrollY:I

    .line 779
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mainHandler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_36

    .line 781
    :cond_25
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mainHandler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 782
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    .line 783
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->requestLayout()V

    :goto_36
    return-void
.end method

.method start(I)V
    .registers 7

    const/4 v0, 0x0

    move v1, v0

    .line 724
    :goto_2
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    invoke-virtual {v2}, Landroid/widget/RelativeLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_2b

    .line 725
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    invoke-virtual {v2, v1}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 726
    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v3

    const/16 v4, 0x8

    if-eq v3, v4, :cond_28

    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    iget-object v4, v3, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->vcWidgetButtonLayout:Landroid/widget/FrameLayout;

    if-eq v2, v4, :cond_28

    iget-object v4, v3, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigCardLayout:Landroid/widget/FrameLayout;

    if-eq v2, v4, :cond_28

    iget-object v3, v3, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigCardLayout:Landroid/widget/FrameLayout;

    if-eq v2, v3, :cond_28

    move v0, v1

    goto :goto_2b

    :cond_28
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 731
    :cond_2b
    :goto_2b
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v0

    .line 734
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->access$200(Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;)I

    move-result v1

    .line 735
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result v2

    const/4 v3, 0x2

    if-eqz v2, :cond_49

    .line 736
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->access$200(Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;)I

    move-result v1

    div-int/2addr v1, v3

    .line 738
    :cond_49
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    if-le p1, v1, :cond_5f

    .line 740
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->access$300(Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;)I

    move-result p1

    if-ne p1, v3, :cond_5b

    .line 741
    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->scrollToNext(I)V

    goto :goto_74

    .line 743
    :cond_5b
    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->scrollToPrev(I)V

    goto :goto_74

    :cond_5f
    mul-int/lit8 p1, v0, -0x1

    .line 747
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->getIntervalHeight()I

    move-result v1

    rem-int/2addr p1, v1

    .line 748
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->getIntervalHeight()I

    move-result v1

    div-int/2addr v1, v3

    if-ge p1, v1, :cond_71

    .line 750
    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->scrollToPrev(I)V

    goto :goto_74

    .line 755
    :cond_71
    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->scrollToNext(I)V

    .line 760
    :goto_74
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->mainHandler:Landroid/os/Handler;

    invoke-virtual {p1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public updateCurrentPage(I)V
    .registers 8

    .line 659
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getChildCount()I

    move-result v0

    if-eqz v0, :cond_d7

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->getIntervalHeight()I

    move-result v0

    if-nez v0, :cond_10

    goto/16 :goto_d7

    :cond_10
    const/4 v0, 0x0

    move v1, v0

    .line 663
    :goto_12
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    invoke-virtual {v2}, Landroid/widget/RelativeLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_3a

    .line 664
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    invoke-virtual {v2, v1}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 665
    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v3

    const/16 v4, 0x8

    if-eq v3, v4, :cond_37

    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    iget-object v4, v3, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->vcWidgetButtonLayout:Landroid/widget/FrameLayout;

    if-eq v2, v4, :cond_37

    iget-object v4, v3, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigCardLayout:Landroid/widget/FrameLayout;

    if-eq v2, v4, :cond_37

    iget-object v3, v3, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigCardLayout:Landroid/widget/FrameLayout;

    if-eq v2, v3, :cond_37

    goto :goto_3b

    :cond_37
    add-int/lit8 v1, v1, 0x1

    goto :goto_12

    :cond_3a
    move v1, v0

    .line 670
    :goto_3b
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    invoke-virtual {v2, v1}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v1

    add-int/2addr v1, p1

    mul-int/lit8 v1, v1, -0x1

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->getIntervalHeight()I

    move-result p1

    div-int/2addr v1, p1

    move p1, v0

    move v2, p1

    .line 673
    :goto_4f
    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    invoke-virtual {v3}, Landroid/widget/RelativeLayout;->getChildCount()I

    move-result v3

    if-ge p1, v3, :cond_88

    .line 674
    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    invoke-virtual {v3, p1}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_85

    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    invoke-virtual {v3, p1}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    iget-object v4, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    iget-object v5, v4, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->vcWidgetButtonLayout:Landroid/widget/FrameLayout;

    if-eq v3, v5, :cond_85

    invoke-virtual {v4, p1}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    iget-object v4, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    iget-object v5, v4, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->tbtBigCardLayout:Landroid/widget/FrameLayout;

    if-eq v3, v5, :cond_85

    invoke-virtual {v4, p1}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    iget-object v4, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    iget-object v4, v4, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigCardLayout:Landroid/widget/FrameLayout;

    if-eq v3, v4, :cond_85

    add-int/lit8 v2, v2, 0x1

    :cond_85
    add-int/lit8 p1, p1, 0x1

    goto :goto_4f

    :cond_88
    if-gez v1, :cond_8b

    goto :goto_91

    :cond_8b
    if-lt v1, v2, :cond_90

    add-int/lit8 v0, v2, -0x1

    goto :goto_91

    :cond_90
    move v0, v1

    .line 684
    :goto_91
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    iget p1, p1, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->currentPage:I

    if-ne v0, p1, :cond_9d

    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result p1

    if-eqz p1, :cond_d7

    .line 685
    :cond_9d
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    iput v0, p1, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->currentPage:I

    .line 686
    sget v0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    sget v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->SMALL_CARD:I

    if-eq v0, v1, :cond_ba

    .line 687
    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->getCurrentVisualPage()I

    move-result v0

    const-string v1, "bigCardIndex"

    invoke-static {p1, v1, v0}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 689
    :cond_ba
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/multiwindow/MainActivity;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/MainActivity;->sendCompassWidgetBroadcast()V

    .line 690
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->invalidate()V

    .line 691
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$FlingRunnable;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    iget-object v0, p1, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->cardScrollChangeListener:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$ICardScrollChangeListener;

    if-eqz v0, :cond_d7

    .line 692
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->getCurrentVisualPage()I

    move-result p1

    invoke-interface {v0, p1}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$ICardScrollChangeListener;->onPageChanged(I)V

    :cond_d7
    :goto_d7
    return-void
.end method
