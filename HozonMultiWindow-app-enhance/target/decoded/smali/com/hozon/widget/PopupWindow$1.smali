.class Lcom/hozon/widget/PopupWindow$1;
.super Ljava/lang/Object;
.source "PopupWindow.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/PopupWindow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/PopupWindow;


# direct methods
.method constructor <init>(Lcom/hozon/widget/PopupWindow;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 181
    iput-object p1, p0, Lcom/hozon/widget/PopupWindow$1;->this$0:Lcom/hozon/widget/PopupWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "v"
        }
    .end annotation

    .line 185
    iget-object p1, p0, Lcom/hozon/widget/PopupWindow$1;->this$0:Lcom/hozon/widget/PopupWindow;

    invoke-static {p1}, Lcom/hozon/widget/PopupWindow;->access$000(Lcom/hozon/widget/PopupWindow;)V

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "v"
        }
    .end annotation

    const-string p1, "onViewDetachedFromWindow"

    .line 192
    invoke-static {p1}, Lcom/hozon/utils/FLog;->i(Ljava/lang/String;)V

    .line 193
    iget-object p1, p0, Lcom/hozon/widget/PopupWindow$1;->this$0:Lcom/hozon/widget/PopupWindow;

    invoke-virtual {p1}, Lcom/hozon/widget/PopupWindow;->dismiss()V

    return-void
.end method
