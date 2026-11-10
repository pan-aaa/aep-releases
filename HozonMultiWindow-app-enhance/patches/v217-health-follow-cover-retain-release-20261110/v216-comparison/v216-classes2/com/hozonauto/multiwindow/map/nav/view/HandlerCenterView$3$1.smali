.class Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$3$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "HandlerCenterView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$3;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$3;)V
    .registers 2

    .line 391
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$3$1;->this$1:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$3;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 3

    .line 394
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    .line 395
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$3$1;->this$1:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$3;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$3;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->srMask:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 396
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$3$1;->this$1:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$3;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$3;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->dockCardMask:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
