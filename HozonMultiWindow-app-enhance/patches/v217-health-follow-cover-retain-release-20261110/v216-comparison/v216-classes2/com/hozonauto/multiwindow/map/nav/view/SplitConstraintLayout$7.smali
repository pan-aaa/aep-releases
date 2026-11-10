.class Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$7;
.super Ljava/lang/Object;
.source "SplitConstraintLayout.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->faultViewShow(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)V
    .registers 2

    .line 450
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$7;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic lambda$run$0$SplitConstraintLayout$7()V
    .registers 4

    .line 467
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$7;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->access$500(Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)Lcom/hozonauto/commonbase/widget/HzHorizontalScrollView;

    move-result-object v0

    if-eqz v0, :cond_26

    .line 468
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$7;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->access$500(Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)Lcom/hozonauto/commonbase/widget/HzHorizontalScrollView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->setVisibility(I)V

    const-string v0, "zzy"

    const-string v1, "space_scrollView------VISIBLE---"

    .line 469
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 470
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/hozonauto/commonbase/event/ShortcutButtonActionEvent;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Lcom/hozonauto/commonbase/event/ShortcutButtonActionEvent;-><init>(Z)V

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    :cond_26
    return-void
.end method

.method public run()V
    .registers 4

    .line 460
    sget v0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    sget v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->SMALL_CARD:I

    if-eq v0, v1, :cond_1d

    .line 461
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$7;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->access$200(Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 462
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$7;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->access$200(Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)Landroid/view/View;

    move-result-object v0

    const-string v1, "hide"

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    return-void

    .line 465
    :cond_1d
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$7;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->access$200(Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 466
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$7;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->access$400(Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$7;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->access$300(Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)Lcom/hozonauto/widget/animation/BezierInterpolator;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x15e

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/hozonauto/multiwindow/map/nav/view/-$$Lambda$SplitConstraintLayout$7$6n1L0u05p6N54l9wwOmkwYqDBq4;

    invoke-direct {v1, p0}, Lcom/hozonauto/multiwindow/map/nav/view/-$$Lambda$SplitConstraintLayout$7$6n1L0u05p6N54l9wwOmkwYqDBq4;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$7;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 472
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 473
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout$7;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->access$400(Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xa6

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method
