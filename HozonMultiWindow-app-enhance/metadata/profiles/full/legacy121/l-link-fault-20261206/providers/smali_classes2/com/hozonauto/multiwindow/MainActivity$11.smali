.class Lcom/hozonauto/multiwindow/MainActivity$11;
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
    .locals 0

    .line 908
    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity$11;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic lambda$showFaultCard$0$MainActivity$11(ZZ)V
    .locals 1

    .line 912
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity$11;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-static {v0, p1}, Lcom/hozonauto/multiwindow/MainActivity;->access$1102(Lcom/hozonauto/multiwindow/MainActivity;Z)Z

    .line 913
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity$11;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-static {v0, p2, p1}, Lcom/hozonauto/multiwindow/MainActivity;->access$1400(Lcom/hozonauto/multiwindow/MainActivity;ZZ)V

    return-void
.end method

.method public synthetic lambda$showSmallFaultCard$1$MainActivity$11(Z)V
    .locals 3

    .line 920
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity$11;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-static {v0, p1}, Lcom/hozonauto/multiwindow/MainActivity;->access$1202(Lcom/hozonauto/multiwindow/MainActivity;Z)Z

    .line 921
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

    iget-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity$11;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/MainActivity;->access$1300(Lcom/hozonauto/multiwindow/MainActivity;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " showIgnore:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity$11;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/MainActivity;->access$1100(Lcom/hozonauto/multiwindow/MainActivity;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MultiMainActivity"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 922
    sget v0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    sget v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->SMALL_CARD:I

    const/16 v2, 0x8

    if-ne v0, v1, :cond_0

    .line 923
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity$11;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/MainActivity;->faultBigCardLayout:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 924
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity$11;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/MainActivity;->access$1300(Lcom/hozonauto/multiwindow/MainActivity;)Z

    move-result v0

    iget-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity$11;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/MainActivity;->access$1100(Lcom/hozonauto/multiwindow/MainActivity;)Z

    move-result v1

    invoke-static {p1, v0, v1}, Lcom/hozonauto/multiwindow/MainActivity;->access$1400(Lcom/hozonauto/multiwindow/MainActivity;ZZ)V

    goto :goto_0

    .line 926
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity$11;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/MainActivity;->faultBigCardLayout:Landroid/widget/FrameLayout;

    if-eqz p1, :cond_1

    const/4 v2, 0x0

    :cond_1
    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public showFaultCard(ZZ)V
    .locals 2

    .line 911
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity$11;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    new-instance v1, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$11$wDPzQFzTUfBhKomjC3kijSiDjEc;

    invoke-direct {v1, p0, p2, p1}, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$11$wDPzQFzTUfBhKomjC3kijSiDjEc;-><init>(Lcom/hozonauto/multiwindow/MainActivity$11;ZZ)V

    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks;->runOnUiThread(Landroid/app/Activity;Ljava/lang/Runnable;)V

    return-void
.end method

.method public showSmallFaultCard(Z)V
    .locals 2

    .line 919
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity$11;->this$0:Lcom/hozonauto/multiwindow/MainActivity;

    new-instance v1, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$11$EH2Nz43PPeviDJ6FtrhH_bxful4;

    invoke-direct {v1, p0, p1}, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$11$EH2Nz43PPeviDJ6FtrhH_bxful4;-><init>(Lcom/hozonauto/multiwindow/MainActivity$11;Z)V

    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/roadtest/fault/FaultActivityHooks;->runOnUiThread(Landroid/app/Activity;Ljava/lang/Runnable;)V

    return-void
.end method
