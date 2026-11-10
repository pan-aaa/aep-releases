.class Lcom/hozonauto/widget/SwitchButton$7;
.super Ljava/lang/Object;
.source "SwitchButton.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/widget/SwitchButton;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/widget/SwitchButton;


# direct methods
.method constructor <init>(Lcom/hozonauto/widget/SwitchButton;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 1383
    iput-object p1, p0, Lcom/hozonauto/widget/SwitchButton$7;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "animation"
        }
    .end annotation

    .line 1416
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$7;->this$0:Lcom/hozonauto/widget/SwitchButton;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 1417
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$7;->this$0:Lcom/hozonauto/widget/SwitchButton;

    const/16 v0, 0x2003

    invoke-static {p1, v0}, Lcom/hozonauto/widget/SwitchButton;->access$2302(Lcom/hozonauto/widget/SwitchButton;I)I

    .line 1418
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$7;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-virtual {p1}, Landroid/view/View;->postInvalidate()V

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "animation"
        }
    .end annotation

    .line 1401
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$7;->this$0:Lcom/hozonauto/widget/SwitchButton;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 1402
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$7;->this$0:Lcom/hozonauto/widget/SwitchButton;

    const/16 v1, 0x2003

    invoke-static {p1, v1}, Lcom/hozonauto/widget/SwitchButton;->access$2302(Lcom/hozonauto/widget/SwitchButton;I)I

    .line 1404
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$7;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {p1}, Lcom/hozonauto/widget/SwitchButton;->access$2400(Lcom/hozonauto/widget/SwitchButton;)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    sub-long/2addr v1, v3

    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$7;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {p1}, Lcom/hozonauto/widget/SwitchButton;->access$2200(Lcom/hozonauto/widget/SwitchButton;)I

    move-result p1

    int-to-long v3, p1

    cmp-long p1, v1, v3

    const/4 v1, 0x0

    if-ltz p1, :cond_29

    goto :goto_2a

    :cond_29
    move v0, v1

    :goto_2a
    if-eqz v0, :cond_31

    .line 1406
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$7;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {p1, v1}, Lcom/hozonauto/widget/SwitchButton;->access$302(Lcom/hozonauto/widget/SwitchButton;I)I

    .line 1408
    :cond_31
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$7;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-virtual {p1}, Landroid/view/View;->postInvalidate()V

    .line 1409
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$7;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {p1}, Lcom/hozonauto/widget/SwitchButton;->access$2500(Lcom/hozonauto/widget/SwitchButton;)Lcom/hozonauto/widget/SwitchButton$ILoadingAnimatorListener;

    move-result-object p1

    if-eqz p1, :cond_49

    .line 1410
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$7;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {p1}, Lcom/hozonauto/widget/SwitchButton;->access$2500(Lcom/hozonauto/widget/SwitchButton;)Lcom/hozonauto/widget/SwitchButton$ILoadingAnimatorListener;

    move-result-object p1

    iget-object v1, p0, Lcom/hozonauto/widget/SwitchButton$7;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-interface {p1, v1, v0}, Lcom/hozonauto/widget/SwitchButton$ILoadingAnimatorListener;->onLoadingAnimationEnd(Lcom/hozonauto/widget/SwitchButton;Z)V

    :cond_49
    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "animation"
        }
    .end annotation

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "animation"
        }
    .end annotation

    .line 1386
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$7;->this$0:Lcom/hozonauto/widget/SwitchButton;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 1387
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$7;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-virtual {p1, v0}, Landroid/view/View;->playSoundEffect(I)V

    .line 1388
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$7;->this$0:Lcom/hozonauto/widget/SwitchButton;

    const/16 v0, 0x2002

    invoke-static {p1, v0}, Lcom/hozonauto/widget/SwitchButton;->access$2302(Lcom/hozonauto/widget/SwitchButton;I)I

    .line 1389
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$7;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/hozonauto/widget/SwitchButton;->access$2402(Lcom/hozonauto/widget/SwitchButton;Ljava/lang/Long;)Ljava/lang/Long;

    .line 1391
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$7;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {p1}, Lcom/hozonauto/widget/SwitchButton;->access$1700(Lcom/hozonauto/widget/SwitchButton;)Z

    move-result p1

    if-eqz p1, :cond_50

    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$7;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {p1}, Lcom/hozonauto/widget/SwitchButton;->access$300(Lcom/hozonauto/widget/SwitchButton;)I

    move-result p1

    const/4 v0, 0x5

    if-eq p1, v0, :cond_39

    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$7;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {p1}, Lcom/hozonauto/widget/SwitchButton;->access$300(Lcom/hozonauto/widget/SwitchButton;)I

    move-result p1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_50

    .line 1393
    :cond_39
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$7;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {p1}, Lcom/hozonauto/widget/SwitchButton;->access$2500(Lcom/hozonauto/widget/SwitchButton;)Lcom/hozonauto/widget/SwitchButton$ILoadingAnimatorListener;

    move-result-object p1

    if-eqz p1, :cond_50

    .line 1394
    iget-object p1, p0, Lcom/hozonauto/widget/SwitchButton$7;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-static {p1}, Lcom/hozonauto/widget/SwitchButton;->access$2500(Lcom/hozonauto/widget/SwitchButton;)Lcom/hozonauto/widget/SwitchButton$ILoadingAnimatorListener;

    move-result-object p1

    iget-object v0, p0, Lcom/hozonauto/widget/SwitchButton$7;->this$0:Lcom/hozonauto/widget/SwitchButton;

    invoke-virtual {v0}, Lcom/hozonauto/widget/SwitchButton;->isChecked()Z

    move-result v1

    invoke-interface {p1, v0, v1}, Lcom/hozonauto/widget/SwitchButton$ILoadingAnimatorListener;->onLoadingAnimationStart(Lcom/hozonauto/widget/SwitchButton;Z)V

    :cond_50
    return-void
.end method
