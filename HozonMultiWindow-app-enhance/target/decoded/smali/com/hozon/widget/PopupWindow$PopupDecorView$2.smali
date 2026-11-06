.class Lcom/hozon/widget/PopupWindow$PopupDecorView$2;
.super Ljava/lang/Object;
.source "PopupWindow.java"

# interfaces
.implements Ljava/lang/Runnable;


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

.field final synthetic val$anchorRoot:Landroid/view/View;

.field final synthetic val$listener:Landroid/transition/Transition$TransitionListener;

.field final synthetic val$transition:Landroid/transition/Transition;


# direct methods
.method constructor <init>(Lcom/hozon/widget/PopupWindow$PopupDecorView;Landroid/transition/Transition$TransitionListener;Landroid/transition/Transition;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            "this$1",
            "val$listener",
            "val$transition",
            "val$anchorRoot"
        }
    .end annotation

    .line 2485
    iput-object p1, p0, Lcom/hozon/widget/PopupWindow$PopupDecorView$2;->this$1:Lcom/hozon/widget/PopupWindow$PopupDecorView;

    iput-object p2, p0, Lcom/hozon/widget/PopupWindow$PopupDecorView$2;->val$listener:Landroid/transition/Transition$TransitionListener;

    iput-object p3, p0, Lcom/hozon/widget/PopupWindow$PopupDecorView$2;->val$transition:Landroid/transition/Transition;

    iput-object p4, p0, Lcom/hozon/widget/PopupWindow$PopupDecorView$2;->val$anchorRoot:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 2488
    iget-object v0, p0, Lcom/hozon/widget/PopupWindow$PopupDecorView$2;->val$listener:Landroid/transition/Transition$TransitionListener;

    iget-object v1, p0, Lcom/hozon/widget/PopupWindow$PopupDecorView$2;->val$transition:Landroid/transition/Transition;

    invoke-interface {v0, v1}, Landroid/transition/Transition$TransitionListener;->onTransitionEnd(Landroid/transition/Transition;)V

    .line 2490
    iget-object v0, p0, Lcom/hozon/widget/PopupWindow$PopupDecorView$2;->val$anchorRoot:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 2491
    iget-object v1, p0, Lcom/hozon/widget/PopupWindow$PopupDecorView$2;->this$1:Lcom/hozon/widget/PopupWindow$PopupDecorView;

    invoke-static {v1}, Lcom/hozon/widget/PopupWindow$PopupDecorView;->access$500(Lcom/hozon/widget/PopupWindow$PopupDecorView;)Landroid/view/View$OnAttachStateChangeListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 2495
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/PopupWindow$PopupDecorView$2;->this$1:Lcom/hozon/widget/PopupWindow$PopupDecorView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/hozon/widget/PopupWindow$PopupDecorView;->access$602(Lcom/hozon/widget/PopupWindow$PopupDecorView;Ljava/lang/Runnable;)Ljava/lang/Runnable;

    return-void
.end method
