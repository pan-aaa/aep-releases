.class Lcom/hozonauto/adas/IntelligenceDrivingManager$4;
.super Ljava/lang/Object;
.source "IntelligenceDrivingManager.java"

# interfaces
.implements Lcom/hozonauto/libs/carmanager/CarServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/adas/IntelligenceDrivingManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/adas/IntelligenceDrivingManager;


# direct methods
.method constructor <init>(Lcom/hozonauto/adas/IntelligenceDrivingManager;)V
    .locals 0

    .line 393
    iput-object p1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager$4;->this$0:Lcom/hozonauto/adas/IntelligenceDrivingManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChangeEvent(Landroid/car/hardware/CarPropertyValue;)V
    .locals 6

    if-nez p1, :cond_0

    return-void

    .line 407
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager$4;->this$0:Lcom/hozonauto/adas/IntelligenceDrivingManager;

    invoke-static {v0}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->access$400(Lcom/hozonauto/adas/IntelligenceDrivingManager;)Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 411
    :cond_1
    invoke-static {p1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->observedProperty(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager$4;->this$0:Lcom/hozonauto/adas/IntelligenceDrivingManager;

    invoke-static {v0}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->access$500(Lcom/hozonauto/adas/IntelligenceDrivingManager;)Lcom/hozonauto/adas/IntelliValueStorage;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/adas/IntelliValueStorage;->isValueChange(Landroid/car/hardware/CarPropertyValue;)Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    .line 415
    :cond_2
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v0

    const v1, 0x2160064d

    if-ne v0, v1, :cond_4

    .line 416
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 417
    iget-object v2, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager$4;->this$0:Lcom/hozonauto/adas/IntelligenceDrivingManager;

    invoke-static {v2}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->access$600(Lcom/hozonauto/adas/IntelligenceDrivingManager;)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :cond_3

    iget-object v2, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager$4;->this$0:Lcom/hozonauto/adas/IntelligenceDrivingManager;

    invoke-static {v2}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->access$600(Lcom/hozonauto/adas/IntelligenceDrivingManager;)J

    move-result-wide v2

    sub-long v2, v0, v2

    iget-object v4, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager$4;->this$0:Lcom/hozonauto/adas/IntelligenceDrivingManager;

    invoke-static {v4}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->access$700(Lcom/hozonauto/adas/IntelligenceDrivingManager;)J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-gez v2, :cond_3

    return-void

    .line 420
    :cond_3
    iget-object v2, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager$4;->this$0:Lcom/hozonauto/adas/IntelligenceDrivingManager;

    invoke-static {v2, v0, v1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->access$602(Lcom/hozonauto/adas/IntelligenceDrivingManager;J)J

    .line 422
    :cond_4
    new-instance v0, Lcom/hozonauto/adas/IntelligenceDrivingManager$IntelliRunnable;

    iget-object v1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager$4;->this$0:Lcom/hozonauto/adas/IntelligenceDrivingManager;

    invoke-direct {v0, v1, p1}, Lcom/hozonauto/adas/IntelligenceDrivingManager$IntelliRunnable;-><init>(Lcom/hozonauto/adas/IntelligenceDrivingManager;Landroid/car/hardware/CarPropertyValue;)V

    .line 423
    iget-object p1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager$4;->this$0:Lcom/hozonauto/adas/IntelligenceDrivingManager;

    invoke-static {p1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->access$800(Lcom/hozonauto/adas/IntelligenceDrivingManager;)Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    if-nez p1, :cond_5

    .line 424
    iget-object p1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager$4;->this$0:Lcom/hozonauto/adas/IntelligenceDrivingManager;

    invoke-static {}, Lcom/hozonauto/commonbase/task/TaskManager;->getInstance()Lcom/hozonauto/commonbase/task/TaskManager;

    move-result-object v1

    sget-object v2, Lcom/hozonauto/commonbase/task/ExecutorServiceType;->AdasSignal:Lcom/hozonauto/commonbase/task/ExecutorServiceType;

    invoke-virtual {v1, v2}, Lcom/hozonauto/commonbase/task/TaskManager;->getExecutorService(Lcom/hozonauto/commonbase/task/ExecutorServiceType;)Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->access$802(Lcom/hozonauto/adas/IntelligenceDrivingManager;Ljava/util/concurrent/ExecutorService;)Ljava/util/concurrent/ExecutorService;

    .line 426
    :cond_5
    iget-object p1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager$4;->this$0:Lcom/hozonauto/adas/IntelligenceDrivingManager;

    invoke-static {p1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->access$800(Lcom/hozonauto/adas/IntelligenceDrivingManager;)Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onConnectSuccess()V
    .locals 0

    return-void
.end method

.method public onDisconnect()V
    .locals 0

    return-void
.end method

.method public onErrorEvent(II)V
    .locals 0

    return-void
.end method
