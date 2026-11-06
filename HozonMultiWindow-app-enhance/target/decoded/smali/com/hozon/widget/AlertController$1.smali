.class Lcom/hozon/widget/AlertController$1;
.super Ljava/lang/Object;
.source "AlertController.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozon/widget/AlertController;->initDialogView(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozon/widget/AlertController;


# direct methods
.method constructor <init>(Lcom/hozon/widget/AlertController;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 248
    iput-object p1, p0, Lcom/hozon/widget/AlertController$1;->this$0:Lcom/hozon/widget/AlertController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "v",
            "event"
        }
    .end annotation

    .line 251
    iget-object p1, p0, Lcom/hozon/widget/AlertController$1;->this$0:Lcom/hozon/widget/AlertController;

    invoke-static {p1}, Lcom/hozon/widget/AlertController;->access$000(Lcom/hozon/widget/AlertController;)Lcom/hozon/widget/AlertDialog;

    move-result-object p1

    iget-boolean p1, p1, Lcom/hozon/widget/AlertDialog;->mCancelable:Z

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_1

    .line 252
    iget-object p1, p0, Lcom/hozon/widget/AlertController$1;->this$0:Lcom/hozon/widget/AlertController;

    invoke-static {p1}, Lcom/hozon/widget/AlertController;->access$100(Lcom/hozon/widget/AlertController;)Lcom/hozon/widget/AlertController$OnWindowDismissListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 253
    iget-object p1, p0, Lcom/hozon/widget/AlertController$1;->this$0:Lcom/hozon/widget/AlertController;

    invoke-static {p1}, Lcom/hozon/widget/AlertController;->access$100(Lcom/hozon/widget/AlertController;)Lcom/hozon/widget/AlertController$OnWindowDismissListener;

    move-result-object p1

    invoke-interface {p1}, Lcom/hozon/widget/AlertController$OnWindowDismissListener;->onWindowViewDismiss()V

    .line 255
    :cond_0
    iget-object p1, p0, Lcom/hozon/widget/AlertController$1;->this$0:Lcom/hozon/widget/AlertController;

    invoke-static {p1}, Lcom/hozon/widget/AlertController;->access$000(Lcom/hozon/widget/AlertController;)Lcom/hozon/widget/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozon/widget/AlertDialog;->dismiss()V

    :cond_1
    return v0
.end method
