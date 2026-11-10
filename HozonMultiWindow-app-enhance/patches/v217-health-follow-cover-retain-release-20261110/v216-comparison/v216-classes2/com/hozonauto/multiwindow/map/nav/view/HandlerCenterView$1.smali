.class Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$1;
.super Ljava/lang/Object;
.source "HandlerCenterView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->onTouchEvent(Landroid/view/MotionEvent;)Z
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

    .line 226
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 229
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, v0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->leftMargin:I

    .line 230
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView$1;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    iget v0, p1, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->leftMargin:I

    invoke-virtual {p1, v0}, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->updateLayout(I)V

    return-void
.end method
