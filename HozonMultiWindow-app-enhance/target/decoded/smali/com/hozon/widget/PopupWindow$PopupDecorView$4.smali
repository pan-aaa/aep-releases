.class Lcom/hozon/widget/PopupWindow$PopupDecorView$4;
.super Landroid/transition/Transition$EpicenterCallback;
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

.field final synthetic val$epicenter:Landroid/graphics/Rect;


# direct methods
.method constructor <init>(Lcom/hozon/widget/PopupWindow$PopupDecorView;Landroid/graphics/Rect;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$1",
            "val$epicenter"
        }
    .end annotation

    .line 2512
    iput-object p1, p0, Lcom/hozon/widget/PopupWindow$PopupDecorView$4;->this$1:Lcom/hozon/widget/PopupWindow$PopupDecorView;

    iput-object p2, p0, Lcom/hozon/widget/PopupWindow$PopupDecorView$4;->val$epicenter:Landroid/graphics/Rect;

    invoke-direct {p0}, Landroid/transition/Transition$EpicenterCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onGetEpicenter(Landroid/transition/Transition;)Landroid/graphics/Rect;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "transition"
        }
    .end annotation

    .line 2515
    iget-object p1, p0, Lcom/hozon/widget/PopupWindow$PopupDecorView$4;->val$epicenter:Landroid/graphics/Rect;

    return-object p1
.end method
