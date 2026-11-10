.class Lskin/support/widgetMy/CompassView$1;
.super Ljava/lang/Object;
.source "CompassView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lskin/support/widgetMy/CompassView;->updateDirection(F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lskin/support/widgetMy/CompassView;


# direct methods
.method constructor <init>(Lskin/support/widgetMy/CompassView;)V
    .registers 2

    .line 415
    iput-object p1, p0, Lskin/support/widgetMy/CompassView$1;->this$0:Lskin/support/widgetMy/CompassView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 3

    if-eqz p1, :cond_1c

    .line 418
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1c

    .line 419
    iget-object v0, p0, Lskin/support/widgetMy/CompassView$1;->this$0:Lskin/support/widgetMy/CompassView;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {v0, p1}, Lskin/support/widgetMy/CompassView;->access$002(Lskin/support/widgetMy/CompassView;F)F

    .line 420
    iget-object p1, p0, Lskin/support/widgetMy/CompassView$1;->this$0:Lskin/support/widgetMy/CompassView;

    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    :cond_1c
    return-void
.end method
