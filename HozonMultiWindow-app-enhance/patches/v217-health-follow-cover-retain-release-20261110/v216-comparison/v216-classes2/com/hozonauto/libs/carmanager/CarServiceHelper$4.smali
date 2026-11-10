.class Lcom/hozonauto/libs/carmanager/CarServiceHelper$4;
.super Ljava/lang/Object;
.source "CarServiceHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/libs/carmanager/CarServiceHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;


# direct methods
.method constructor <init>(Lcom/hozonauto/libs/carmanager/CarServiceHelper;)V
    .registers 2

    .line 567
    iput-object p1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$4;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 570
    iget-object v0, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$4;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    invoke-static {v0}, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->access$300(Lcom/hozonauto/libs/carmanager/CarServiceHelper;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$4;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    iget-object v1, v1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->runnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 571
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "car \u670d\u52a1\u91cd\u8fde runnable mConnectBinderStatus"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$4;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    iget-boolean v1, v1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mConnectBinderStatus:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CarServiceHelper"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 572
    iget-object v0, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$4;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    iget-boolean v0, v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mConnectBinderStatus:Z

    if-nez v0, :cond_7f

    .line 573
    iget-object v0, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$4;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    iget-boolean v0, v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mNeedReConnect:Z

    if-eqz v0, :cond_79

    .line 574
    iget-object v0, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$4;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    iget-object v0, v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarApiClient:Landroid/car/Car;

    if-eqz v0, :cond_51

    invoke-virtual {v0}, Landroid/car/Car;->isConnected()Z

    move-result v0

    if-nez v0, :cond_51

    iget-object v0, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$4;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    iget-object v0, v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarApiClient:Landroid/car/Car;

    invoke-virtual {v0}, Landroid/car/Car;->isConnecting()Z

    move-result v0

    if-nez v0, :cond_51

    .line 575
    iget-object v0, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$4;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    iget-object v0, v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarApiClient:Landroid/car/Car;

    invoke-virtual {v0}, Landroid/car/Car;->connect()V

    goto :goto_69

    .line 577
    :cond_51
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "car create fail mCarApiClient = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$4;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    iget-object v2, v2, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarApiClient:Landroid/car/Car;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 579
    :goto_69
    iget-object v0, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$4;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    invoke-static {v0}, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->access$300(Lcom/hozonauto/libs/carmanager/CarServiceHelper;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$4;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    iget-object v1, v1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->runnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_84

    :cond_79
    const-string v0, "mNeedReConnect == false, not to retry connect"

    .line 581
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_84

    :cond_7f
    const-string v0, "car service has been connected"

    .line 584
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_84
    return-void
.end method
