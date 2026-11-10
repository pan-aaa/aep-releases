.class Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$3;
.super Ljava/lang/Object;
.source "HandlerCenterView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;)V
    .registers 2

    .line 374
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$3;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic lambda$run$0$HandlerCenterView$3(Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 387
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 388
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$3;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->srMask:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setAlpha(F)V

    .line 389
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$3;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->dockCardMask:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method

.method public run()V
    .registers 5

    .line 377
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$3;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->srMask:Landroid/view/View;

    if-nez v1, :cond_22

    .line 378
    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 379
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$3;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    const v2, 0x7f0902da

    invoke-virtual {v0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iput-object v2, v1, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->srMask:Landroid/view/View;

    .line 380
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$3;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    const v2, 0x7f0900f2

    invoke-virtual {v0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, v1, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->dockCardMask:Landroid/view/View;

    .line 383
    :cond_22
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$3;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    iget-object v3, v0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->srMask:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getAlpha()F

    move-result v3

    aput v3, v1, v2

    const/4 v2, 0x1

    const/4 v3, 0x0

    aput v3, v1, v2

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->access$302(Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;

    .line 384
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$3;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->access$300(Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;)Landroid/animation/ValueAnimator;

    move-result-object v0

    const-wide/16 v1, 0x4b0

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 385
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$3;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->access$300(Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;)Landroid/animation/ValueAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 386
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$3;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->access$300(Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;)Landroid/animation/ValueAnimator;

    move-result-object v0

    new-instance v1, Lcom/hozonauto/multiwindow/map/nav/view/-$$Lambda$HandlerCenterView$3$82AZfL1HofYEIwi8XIvk9pNnVSk;

    invoke-direct {v1, p0}, Lcom/hozonauto/multiwindow/map/nav/view/-$$Lambda$HandlerCenterView$3$82AZfL1HofYEIwi8XIvk9pNnVSk;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$3;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 391
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$3;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->access$300(Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;)Landroid/animation/ValueAnimator;

    move-result-object v0

    new-instance v1, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$3$1;

    invoke-direct {v1, p0}, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$3$1;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$3;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 399
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$3;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->access$300(Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;)Landroid/animation/ValueAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method
