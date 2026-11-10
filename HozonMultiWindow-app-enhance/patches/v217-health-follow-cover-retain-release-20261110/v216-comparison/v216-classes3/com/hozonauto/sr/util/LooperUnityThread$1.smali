.class Lcom/hozonauto/sr/util/LooperUnityThread$1;
.super Ljava/lang/Object;
.source "LooperUnityThread.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/sr/util/LooperUnityThread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/sr/util/LooperUnityThread;


# direct methods
.method constructor <init>(Lcom/hozonauto/sr/util/LooperUnityThread;)V
    .registers 2

    .line 41
    iput-object p1, p0, Lcom/hozonauto/sr/util/LooperUnityThread$1;->this$0:Lcom/hozonauto/sr/util/LooperUnityThread;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 45
    :goto_0
    iget-object v0, p0, Lcom/hozonauto/sr/util/LooperUnityThread$1;->this$0:Lcom/hozonauto/sr/util/LooperUnityThread;

    invoke-static {v0}, Lcom/hozonauto/sr/util/LooperUnityThread;->access$000(Lcom/hozonauto/sr/util/LooperUnityThread;)Z

    move-result v0

    if-nez v0, :cond_6c

    .line 46
    iget-object v0, p0, Lcom/hozonauto/sr/util/LooperUnityThread$1;->this$0:Lcom/hozonauto/sr/util/LooperUnityThread;

    invoke-static {v0}, Lcom/hozonauto/sr/util/LooperUnityThread;->access$100(Lcom/hozonauto/sr/util/LooperUnityThread;)Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 49
    :try_start_11
    iget-object v0, p0, Lcom/hozonauto/sr/util/LooperUnityThread$1;->this$0:Lcom/hozonauto/sr/util/LooperUnityThread;

    invoke-static {v0}, Lcom/hozonauto/sr/util/LooperUnityThread;->access$200(Lcom/hozonauto/sr/util/LooperUnityThread;)Ljava/util/Queue;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/hardware/CarPropertyValue;

    if-eqz v0, :cond_2e

    const/16 v2, -0x1

    const/16 v1, 0x1b

    invoke-static {v0, v1, v2}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->event(Landroid/car/hardware/CarPropertyValue;II)V

    .line 51
    invoke-static {}, Lcom/hozonauto/sr/util/SrUnityHelper;->getInstance()Lcom/hozonauto/sr/util/SrUnityHelper;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/hozonauto/sr/util/SrUnityHelper;->sendCarPropertyValue(Landroid/car/hardware/CarPropertyValue;)V

    goto :goto_37

    .line 53
    :cond_2e
    iget-object v0, p0, Lcom/hozonauto/sr/util/LooperUnityThread$1;->this$0:Lcom/hozonauto/sr/util/LooperUnityThread;

    invoke-static {v0}, Lcom/hozonauto/sr/util/LooperUnityThread;->access$300(Lcom/hozonauto/sr/util/LooperUnityThread;)Ljava/util/concurrent/locks/Condition;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Condition;->await()V
    :try_end_37
    .catch Ljava/lang/InterruptedException; {:try_start_11 .. :try_end_37} :catch_43
    .catchall {:try_start_11 .. :try_end_37} :catchall_41

    .line 59
    :goto_37
    iget-object v0, p0, Lcom/hozonauto/sr/util/LooperUnityThread$1;->this$0:Lcom/hozonauto/sr/util/LooperUnityThread;

    invoke-static {v0}, Lcom/hozonauto/sr/util/LooperUnityThread;->access$100(Lcom/hozonauto/sr/util/LooperUnityThread;)Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    goto :goto_0

    :catchall_41
    move-exception v0

    goto :goto_62

    :catch_43
    move-exception v0

    .line 56
    :try_start_44
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    const-string v1, "LooperUnityThread"

    .line 57
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "InterruptedException :"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_61
    .catchall {:try_start_44 .. :try_end_61} :catchall_41

    goto :goto_37

    .line 59
    :goto_62
    iget-object v1, p0, Lcom/hozonauto/sr/util/LooperUnityThread$1;->this$0:Lcom/hozonauto/sr/util/LooperUnityThread;

    invoke-static {v1}, Lcom/hozonauto/sr/util/LooperUnityThread;->access$100(Lcom/hozonauto/sr/util/LooperUnityThread;)Ljava/util/concurrent/locks/Lock;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 60
    throw v0

    :cond_6c
    return-void
.end method
