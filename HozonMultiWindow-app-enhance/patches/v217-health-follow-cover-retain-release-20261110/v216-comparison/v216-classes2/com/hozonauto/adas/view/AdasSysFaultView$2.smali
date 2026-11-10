.class Lcom/hozonauto/adas/view/AdasSysFaultView$2;
.super Ljava/lang/Object;
.source "AdasSysFaultView.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/adas/view/AdasSysFaultView;->setRootTouchListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/adas/view/AdasSysFaultView;


# direct methods
.method constructor <init>(Lcom/hozonauto/adas/view/AdasSysFaultView;)V
    .registers 2

    .line 394
    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView$2;->this$0:Lcom/hozonauto/adas/view/AdasSysFaultView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 4

    .line 397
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

    .line 398
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 p2, 0x1

    if-eqz p1, :cond_69

    if-eq p1, p2, :cond_2d

    const/4 v0, 0x4

    if-eq p1, v0, :cond_27

    goto :goto_8e

    .line 424
    :cond_27
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView$2;->this$0:Lcom/hozonauto/adas/view/AdasSysFaultView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasSysFaultView;->access$600(Lcom/hozonauto/adas/view/AdasSysFaultView;)V

    goto :goto_8e

    .line 411
    :cond_2d
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView$2;->this$0:Lcom/hozonauto/adas/view/AdasSysFaultView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasSysFaultView;->access$300(Lcom/hozonauto/adas/view/AdasSysFaultView;)Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getVisibility()I

    move-result p1

    if-nez p1, :cond_4b

    .line 412
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView$2;->this$0:Lcom/hozonauto/adas/view/AdasSysFaultView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasSysFaultView;->access$100(Lcom/hozonauto/adas/view/AdasSysFaultView;)Landroid/widget/TextView;

    move-result-object p1

    if-eqz p1, :cond_8e

    .line 413
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView$2;->this$0:Lcom/hozonauto/adas/view/AdasSysFaultView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasSysFaultView;->access$100(Lcom/hozonauto/adas/view/AdasSysFaultView;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/TextView;->performClick()Z

    goto :goto_8e

    .line 416
    :cond_4b
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView$2;->this$0:Lcom/hozonauto/adas/view/AdasSysFaultView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasSysFaultView;->access$400(Lcom/hozonauto/adas/view/AdasSysFaultView;)Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getVisibility()I

    move-result p1

    if-nez p1, :cond_8e

    .line 417
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView$2;->this$0:Lcom/hozonauto/adas/view/AdasSysFaultView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasSysFaultView;->access$500(Lcom/hozonauto/adas/view/AdasSysFaultView;)Landroid/widget/TextView;

    move-result-object p1

    if-eqz p1, :cond_8e

    .line 418
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView$2;->this$0:Lcom/hozonauto/adas/view/AdasSysFaultView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasSysFaultView;->access$500(Lcom/hozonauto/adas/view/AdasSysFaultView;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/TextView;->performClick()Z

    goto :goto_8e

    .line 400
    :cond_69
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView$2;->this$0:Lcom/hozonauto/adas/view/AdasSysFaultView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasSysFaultView;->access$300(Lcom/hozonauto/adas/view/AdasSysFaultView;)Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getVisibility()I

    move-result p1

    if-nez p1, :cond_7c

    .line 401
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView$2;->this$0:Lcom/hozonauto/adas/view/AdasSysFaultView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasSysFaultView;->access$100(Lcom/hozonauto/adas/view/AdasSysFaultView;)Landroid/widget/TextView;

    move-result-object p1

    goto :goto_8e

    .line 404
    :cond_7c
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView$2;->this$0:Lcom/hozonauto/adas/view/AdasSysFaultView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasSysFaultView;->access$400(Lcom/hozonauto/adas/view/AdasSysFaultView;)Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getVisibility()I

    move-result p1

    if-nez p1, :cond_8e

    .line 405
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView$2;->this$0:Lcom/hozonauto/adas/view/AdasSysFaultView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AdasSysFaultView;->access$500(Lcom/hozonauto/adas/view/AdasSysFaultView;)Landroid/widget/TextView;

    move-result-object p1

    :cond_8e
    :goto_8e
    return p2
.end method
