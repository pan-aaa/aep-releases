.class Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$7;
.super Ljava/lang/Object;
.source "ThemeConstraintLayout.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->splitDragEnd(FFLcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

.field final synthetic val$dragSource:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;)V
    .registers 3

    .line 460
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$7;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$7;->val$dragSource:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .registers 2

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 9

    .line 469
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$7;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

    iget v0, p1, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->dragDirection:I

    iget v1, p1, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->DRAG_DIRECTION_TO_LEFT:I

    const/16 v2, 0x3c4

    const/16 v3, 0x244

    const-string v4, "multiwidow drag save value is "

    const-string v5, "zzy"

    const-string v6, "splitMode"

    if-ne v0, v1, :cond_75

    .line 470
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$7;->val$dragSource:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    iget-object v1, p1, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    if-ne v0, v1, :cond_1d

    .line 471
    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->access$200(Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;)I

    move-result p1

    goto :goto_21

    .line 473
    :cond_1d
    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->access$300(Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;)I

    move-result p1

    .line 475
    :goto_21
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$7;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->access$400(Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 476
    invoke-interface {v0, v6, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 477
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 478
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 480
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$7;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->handlerView:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 481
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$7;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->access$200(Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;)I

    move-result v1

    if-ne p1, v1, :cond_58

    .line 482
    iput v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    goto :goto_5a

    .line 484
    :cond_58
    iput v3, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 486
    :goto_5a
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$7;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->handlerView:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    iget v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iput v0, p1, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->leftMargin:I

    .line 487
    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->requestLayout()V

    .line 488
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$7;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

    iget-object v0, p1, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->handlerView:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    iget-object v1, p1, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->leftLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    iget-object v2, p1, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->rightLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    iget-object v3, p1, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->cardLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {v0, v1, v2, v3, p1}, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->setLeftAndRightView(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V

    goto :goto_db

    .line 489
    :cond_75
    iget v1, p1, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->DRAG_DIRECTION_TO_RIGHT:I

    if-ne v0, v1, :cond_db

    .line 490
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$7;->val$dragSource:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    iget-object v1, p1, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    if-ne v0, v1, :cond_84

    .line 491
    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->access$300(Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;)I

    move-result p1

    goto :goto_88

    .line 493
    :cond_84
    invoke-static {p1}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->access$200(Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;)I

    move-result p1

    .line 495
    :goto_88
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$7;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->access$400(Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 496
    invoke-interface {v0, v6, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 497
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 498
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 500
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$7;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->handlerView:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 501
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$7;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->access$200(Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;)I

    move-result v1

    if-ne p1, v1, :cond_bf

    .line 502
    iput v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    goto :goto_c1

    .line 504
    :cond_bf
    iput v3, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 506
    :goto_c1
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$7;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->handlerView:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    iget v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iput v0, p1, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->leftMargin:I

    .line 507
    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->requestLayout()V

    .line 508
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout$7;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

    iget-object v0, p1, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->handlerView:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    iget-object v1, p1, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->leftLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    iget-object v2, p1, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->rightLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    iget-object v3, p1, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->cardLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {v0, v1, v2, v3, p1}, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->setLeftAndRightView(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V

    :cond_db
    :goto_db
    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .registers 2

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .registers 2

    return-void
.end method
