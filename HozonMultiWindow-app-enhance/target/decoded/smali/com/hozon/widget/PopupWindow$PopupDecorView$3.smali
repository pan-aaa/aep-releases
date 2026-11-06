.class Lcom/hozon/widget/PopupWindow$PopupDecorView$3;
.super Landroid/transition/TransitionListenerAdapter;
.source "PopupWindow.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozon/widget/PopupWindow$PopupDecorView;->startExitTransition(Landroid/transition/Transition;Landroid/view/View;Landroid/graphics/Rect;Landroid/transition/Transition$TransitionListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/hozon/widget/PopupWindow$PopupDecorView;


# direct methods
.method constructor <init>(Lcom/hozon/widget/PopupWindow$PopupDecorView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$1"
        }
    .end annotation

    .line 2500
    iput-object p1, p0, Lcom/hozon/widget/PopupWindow$PopupDecorView$3;->this$1:Lcom/hozon/widget/PopupWindow$PopupDecorView;

    invoke-direct {p0}, Landroid/transition/TransitionListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onTransitionEnd(Landroid/transition/Transition;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "t"
        }
    .end annotation

    .line 2503
    invoke-virtual {p1, p0}, Landroid/transition/Transition;->removeListener(Landroid/transition/Transition$TransitionListener;)Landroid/transition/Transition;

    .line 2507
    iget-object p1, p0, Lcom/hozon/widget/PopupWindow$PopupDecorView$3;->this$1:Lcom/hozon/widget/PopupWindow$PopupDecorView;

    invoke-static {p1}, Lcom/hozon/widget/PopupWindow$PopupDecorView;->access$600(Lcom/hozon/widget/PopupWindow$PopupDecorView;)Ljava/lang/Runnable;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 2508
    iget-object p1, p0, Lcom/hozon/widget/PopupWindow$PopupDecorView$3;->this$1:Lcom/hozon/widget/PopupWindow$PopupDecorView;

    invoke-static {p1}, Lcom/hozon/widget/PopupWindow$PopupDecorView;->access$600(Lcom/hozon/widget/PopupWindow$PopupDecorView;)Ljava/lang/Runnable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method
