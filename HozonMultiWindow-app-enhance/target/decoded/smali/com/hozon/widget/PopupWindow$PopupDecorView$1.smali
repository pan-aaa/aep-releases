.class Lcom/hozon/widget/PopupWindow$PopupDecorView$1;
.super Ljava/lang/Object;
.source "PopupWindow.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozon/widget/PopupWindow$PopupDecorView;->requestEnterTransition(Landroid/transition/Transition;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/hozon/widget/PopupWindow$PopupDecorView;

.field final synthetic val$enterTransition:Landroid/transition/Transition;


# direct methods
.method constructor <init>(Lcom/hozon/widget/PopupWindow$PopupDecorView;Landroid/transition/Transition;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$1",
            "val$enterTransition"
        }
    .end annotation

    .line 2423
    iput-object p1, p0, Lcom/hozon/widget/PopupWindow$PopupDecorView$1;->this$1:Lcom/hozon/widget/PopupWindow$PopupDecorView;

    iput-object p2, p0, Lcom/hozon/widget/PopupWindow$PopupDecorView$1;->val$enterTransition:Landroid/transition/Transition;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 3

    .line 2426
    iget-object v0, p0, Lcom/hozon/widget/PopupWindow$PopupDecorView$1;->this$1:Lcom/hozon/widget/PopupWindow$PopupDecorView;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2428
    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 2431
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/PopupWindow$PopupDecorView$1;->this$1:Lcom/hozon/widget/PopupWindow$PopupDecorView;

    iget-object v0, v0, Lcom/hozon/widget/PopupWindow$PopupDecorView;->this$0:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {v0}, Lcom/hozon/widget/PopupWindow;->getTransitionEpicenter()Landroid/graphics/Rect;

    move-result-object v0

    .line 2432
    iget-object v1, p0, Lcom/hozon/widget/PopupWindow$PopupDecorView$1;->val$enterTransition:Landroid/transition/Transition;

    new-instance v2, Lcom/hozon/widget/PopupWindow$PopupDecorView$1$1;

    invoke-direct {v2, p0, v0}, Lcom/hozon/widget/PopupWindow$PopupDecorView$1$1;-><init>(Lcom/hozon/widget/PopupWindow$PopupDecorView$1;Landroid/graphics/Rect;)V

    invoke-virtual {v1, v2}, Landroid/transition/Transition;->setEpicenterCallback(Landroid/transition/Transition$EpicenterCallback;)V

    .line 2438
    iget-object v0, p0, Lcom/hozon/widget/PopupWindow$PopupDecorView$1;->this$1:Lcom/hozon/widget/PopupWindow$PopupDecorView;

    iget-object v1, p0, Lcom/hozon/widget/PopupWindow$PopupDecorView$1;->val$enterTransition:Landroid/transition/Transition;

    invoke-static {v0, v1}, Lcom/hozon/widget/PopupWindow$PopupDecorView;->access$400(Lcom/hozon/widget/PopupWindow$PopupDecorView;Landroid/transition/Transition;)V

    return-void
.end method
