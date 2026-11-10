.class Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$2;
.super Ljava/lang/Object;
.source "HandlerCenterView.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->onTouchEvent(Landroid/view/MotionEvent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field isCancelled:Z

.field final synthetic this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;)V
    .registers 2

    .line 233
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 234
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$2;->isCancelled:Z

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .registers 2

    const/4 p1, 0x1

    .line 325
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$2;->isCancelled:Z

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 8

    .line 242
    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$2;->isCancelled:Z

    if-nez p1, :cond_147

    const/16 p1, 0x620

    .line 244
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    iget v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->targetStatus:I

    sput v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    .line 245
    sget v2, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->SMALL_CARD:I

    const/4 v3, -0x1

    if-ne v1, v2, :cond_19

    .line 246
    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/MainActivity;

    goto/16 :goto_99

    .line 248
    :cond_19
    sget v2, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->BIG_CARD_HANDLER_LEFT:I

    const/4 v4, 0x1

    const/16 v5, 0x10

    if-ne v1, v2, :cond_57

    .line 249
    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->srLayout:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 250
    iput v5, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 251
    iput p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    .line 252
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->srLayout:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    .line 255
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->cardLayout:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 256
    iput v4, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    .line 257
    iput v3, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 258
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->cardLayout:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    .line 260
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->rightView:Landroid/view/View;

    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->cardLayout:Landroid/view/View;

    if-ne v1, v2, :cond_99

    .line 261
    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/MainActivity;

    goto :goto_99

    .line 270
    :cond_57
    sget v2, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->BIG_CARD_HANDLER_RIGHT:I

    if-ne v1, v2, :cond_99

    .line 271
    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->srLayout:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 272
    iput v5, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 273
    iput p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    .line 274
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->srLayout:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    .line 277
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->cardLayout:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 278
    iput v4, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    .line 279
    iput v3, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 280
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->cardLayout:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    .line 282
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->leftView:Landroid/view/View;

    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->cardLayout:Landroid/view/View;

    if-ne v1, v2, :cond_92

    .line 283
    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/MainActivity;

    goto :goto_99

    :cond_92
    const-string v0, "zzy"

    const-string v1, "leftView != cardLayout"

    .line 293
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 296
    :cond_99
    :goto_99
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/hozonauto/commonbase/bean/CardSizeChange40Bean;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    iget-boolean v2, v2, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->targetStatusChanged:Z

    invoke-direct {v1, v2, v3}, Lcom/hozonauto/commonbase/bean/CardSizeChange40Bean;-><init>(ZI)V

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 297
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->access$000(Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 298
    sget v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    const-string v2, "cardSizeMode40"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 299
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 300
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    const-string v2, "sizeSizeBig"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 302
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->srMask:Landroid/view/View;

    if-nez v1, :cond_106

    .line 303
    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 304
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    const v2, 0x7f0902da

    invoke-virtual {v0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iput-object v2, v1, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->srMask:Landroid/view/View;

    .line 305
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    const v2, 0x7f0900f2

    invoke-virtual {v0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iput-object v2, v1, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->dockCardMask:Landroid/view/View;

    .line 306
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    const v2, 0x7f0900c0

    invoke-virtual {v0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iput-object v2, v1, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->srView:Landroid/view/View;

    .line 307
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    const v2, 0x7f0900be

    invoke-virtual {v0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, v1, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->dockCardView:Landroid/view/View;

    .line 309
    :cond_106
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->access$100(Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 310
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->access$100(Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->post(Ljava/lang/Runnable;)Z

    .line 312
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->srView:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 313
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->dockCardView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 314
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    iget v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->targetStatus:I

    sget v2, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->BIG_CARD_HANDLER_LEFT:I

    if-eq v1, v2, :cond_140

    sget v2, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->BIG_CARD_HANDLER_RIGHT:I

    if-ne v1, v2, :cond_134

    goto :goto_140

    .line 317
    :cond_134
    sget p1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->SMALL_CARD:I

    if-ne v1, p1, :cond_147

    const/16 p1, 0x3c6

    const/16 v1, 0x31e

    .line 318
    invoke-static {v0, p1, v1}, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->access$200(Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;II)V

    goto :goto_147

    .line 316
    :cond_140
    :goto_140
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    const/16 v1, 0x320

    invoke-static {v0, p1, v1}, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->access$200(Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;II)V

    :cond_147
    :goto_147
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
