.class Lcom/hozonauto/adas/view/AdasDialogView$2;
.super Ljava/lang/Object;
.source "AdasDialogView.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/adas/view/AdasDialogView;->setRootTouchListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/adas/view/AdasDialogView;


# direct methods
.method constructor <init>(Lcom/hozonauto/adas/view/AdasDialogView;)V
    .registers 2

    .line 206
    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasDialogView$2;->this$0:Lcom/hozonauto/adas/view/AdasDialogView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 4

    .line 209
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "motionEvent.getAction() = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AdasSysFaultView"

    invoke-static {v0, p1}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 210
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 p2, 0x1

    if-eqz p1, :cond_55

    if-eq p1, p2, :cond_2d

    const/4 v0, 0x4

    if-eq p1, v0, :cond_27

    goto :goto_72

    .line 227
    :cond_27
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasDialogView$2;->this$0:Lcom/hozonauto/adas/view/AdasDialogView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasDialogView;->access$500(Lcom/hozonauto/adas/view/AdasDialogView;)V

    goto :goto_72

    .line 219
    :cond_2d
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasDialogView$2;->this$0:Lcom/hozonauto/adas/view/AdasDialogView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasDialogView;->access$300(Lcom/hozonauto/adas/view/AdasDialogView;)Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getVisibility()I

    move-result p1

    if-nez p1, :cond_72

    .line 220
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasDialogView$2;->this$0:Lcom/hozonauto/adas/view/AdasDialogView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasDialogView;->access$400(Lcom/hozonauto/adas/view/AdasDialogView;)Landroid/widget/TextView;

    move-result-object p1

    if-eqz p1, :cond_72

    .line 221
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasDialogView$2;->this$0:Lcom/hozonauto/adas/view/AdasDialogView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasDialogView;->access$400(Lcom/hozonauto/adas/view/AdasDialogView;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/TextView;->performClick()Z

    .line 222
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasDialogView$2;->this$0:Lcom/hozonauto/adas/view/AdasDialogView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasDialogView;->access$400(Lcom/hozonauto/adas/view/AdasDialogView;)Landroid/widget/TextView;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setPressed(Z)V

    goto :goto_72

    .line 212
    :cond_55
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasDialogView$2;->this$0:Lcom/hozonauto/adas/view/AdasDialogView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasDialogView;->access$300(Lcom/hozonauto/adas/view/AdasDialogView;)Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getVisibility()I

    move-result p1

    if-nez p1, :cond_72

    .line 213
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasDialogView$2;->this$0:Lcom/hozonauto/adas/view/AdasDialogView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasDialogView;->access$400(Lcom/hozonauto/adas/view/AdasDialogView;)Landroid/widget/TextView;

    move-result-object p1

    if-eqz p1, :cond_72

    .line 214
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasDialogView$2;->this$0:Lcom/hozonauto/adas/view/AdasDialogView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasDialogView;->access$400(Lcom/hozonauto/adas/view/AdasDialogView;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setPressed(Z)V

    :cond_72
    :goto_72
    return p2
.end method
