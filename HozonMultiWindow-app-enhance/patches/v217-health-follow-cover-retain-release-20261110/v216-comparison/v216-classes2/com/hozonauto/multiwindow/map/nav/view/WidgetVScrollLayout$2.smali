.class Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$2;
.super Ljava/lang/Object;
.source "WidgetVScrollLayout.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;)V
    .registers 2

    .line 484
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 4

    .line 487
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 488
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$2;->this$0:Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    iget v1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigLeft:I

    sub-int v1, p1, v1

    .line 489
    iput p1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigLeft:I

    .line 490
    iget-object p1, v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->faultBigCardLayout:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v1}, Landroid/widget/FrameLayout;->offsetLeftAndRight(I)V

    return-void
.end method
