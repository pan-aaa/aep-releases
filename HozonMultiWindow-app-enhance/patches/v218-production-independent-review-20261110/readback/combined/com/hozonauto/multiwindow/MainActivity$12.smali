.class Lcom/hozonauto/multiwindow/MainActivity$12;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$FaultStateCallBack;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/MainActivity;->initRightFaultView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/MainActivity;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/MainActivity;)V
    .registers 2

    .line 992
    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity$12;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic lambda$showFaultCard$0$MainActivity$12(ZZ)V
    .registers 4

    .line 996
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity$12;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-static {v0, p1}, Lcom/hozonauto/multiwindow/MainActivity;->access$1002(Lcom/hozonauto/multiwindow/MainActivity;Z)Z

    .line 997
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity$12;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-static {v0, p2, p1}, Lcom/hozonauto/multiwindow/MainActivity;->access$1300(Lcom/hozonauto/multiwindow/MainActivity;ZZ)V

    return-void
.end method

.method public synthetic lambda$showSmallFaultCard$1$MainActivity$12(Z)V
    .registers 5

    .line 1004
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity$12;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-static {v0, p1}, Lcom/hozonauto/multiwindow/MainActivity;->access$1102(Lcom/hozonauto/multiwindow/MainActivity;Z)Z

    .line 1005
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "showSmallFaultCard showCard---:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " cardState:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " showFaultCard:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity$12;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/MainActivity;->access$1200(Lcom/hozonauto/multiwindow/MainActivity;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " showIgnore:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity$12;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/MainActivity;->access$1000(Lcom/hozonauto/multiwindow/MainActivity;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MultiMainActivity"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1006
    sget v0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    sget v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->SMALL_CARD:I

    const/16 v2, 0x8

    if-ne v0, v1, :cond_60

    .line 1007
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity$12;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/MainActivity;->faultBigCardLayout:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 1008
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity$12;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/MainActivity;->access$1200(Lcom/hozonauto/multiwindow/MainActivity;)Z

    move-result v0

    iget-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity$12;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/MainActivity;->access$1000(Lcom/hozonauto/multiwindow/MainActivity;)Z

    move-result v1

    invoke-static {p1, v0, v1}, Lcom/hozonauto/multiwindow/MainActivity;->access$1300(Lcom/hozonauto/multiwindow/MainActivity;ZZ)V

    goto :goto_6a

    .line 1010
    :cond_60
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity$12;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/MainActivity;->faultBigCardLayout:Landroid/widget/FrameLayout;

    if-eqz p1, :cond_67

    const/4 v2, 0x0

    :cond_67
    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    :goto_6a
    return-void
.end method

.method public showFaultCard(ZZ)V
    .registers 5

    .line 995
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity$12;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    new-instance v1, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$12$-egD0yZlgzNKaeKt9xDpwzx9i20;

    invoke-direct {v1, p0, p2, p1}, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$12$-egD0yZlgzNKaeKt9xDpwzx9i20;-><init>(Lcom/hozonauto/multiwindow/MainActivity$12;ZZ)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public showSmallFaultCard(Z)V
    .registers 4

    .line 1003
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity$12;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    new-instance v1, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$12$bPezMG0aixCuVnRcOSyLkjwjO54;

    invoke-direct {v1, p0, p1}, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$12$bPezMG0aixCuVnRcOSyLkjwjO54;-><init>(Lcom/hozonauto/multiwindow/MainActivity$12;Z)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
