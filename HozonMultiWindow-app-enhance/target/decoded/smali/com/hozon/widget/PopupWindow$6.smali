.class Lcom/hozon/widget/PopupWindow$6;
.super Landroid/transition/TransitionListenerAdapter;
.source "PopupWindow.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozon/widget/PopupWindow;->dismiss()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/PopupWindow;

.field final synthetic val$contentHolder:Landroid/view/ViewGroup;

.field final synthetic val$contentView:Landroid/view/View;

.field final synthetic val$decorView:Lcom/hozon/widget/PopupWindow$PopupDecorView;


# direct methods
.method constructor <init>(Lcom/hozon/widget/PopupWindow;Lcom/hozon/widget/PopupWindow$PopupDecorView;Landroid/view/ViewGroup;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            "this$0",
            "val$decorView",
            "val$contentHolder",
            "val$contentView"
        }
    .end annotation

    .line 1891
    iput-object p1, p0, Lcom/hozon/widget/PopupWindow$6;->this$0:Lcom/hozon/widget/PopupWindow;

    iput-object p2, p0, Lcom/hozon/widget/PopupWindow$6;->val$decorView:Lcom/hozon/widget/PopupWindow$PopupDecorView;

    iput-object p3, p0, Lcom/hozon/widget/PopupWindow$6;->val$contentHolder:Landroid/view/ViewGroup;

    iput-object p4, p0, Lcom/hozon/widget/PopupWindow$6;->val$contentView:Landroid/view/View;

    invoke-direct {p0}, Landroid/transition/TransitionListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onTransitionEnd(Landroid/transition/Transition;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "transition"
        }
    .end annotation

    .line 1894
    iget-object p1, p0, Lcom/hozon/widget/PopupWindow$6;->this$0:Lcom/hozon/widget/PopupWindow;

    iget-object v0, p0, Lcom/hozon/widget/PopupWindow$6;->val$decorView:Lcom/hozon/widget/PopupWindow$PopupDecorView;

    iget-object v1, p0, Lcom/hozon/widget/PopupWindow$6;->val$contentHolder:Landroid/view/ViewGroup;

    iget-object v2, p0, Lcom/hozon/widget/PopupWindow$6;->val$contentView:Landroid/view/View;

    invoke-static {p1, v0, v1, v2}, Lcom/hozon/widget/PopupWindow;->access$200(Lcom/hozon/widget/PopupWindow;Landroid/view/View;Landroid/view/ViewGroup;Landroid/view/View;)V

    return-void
.end method
