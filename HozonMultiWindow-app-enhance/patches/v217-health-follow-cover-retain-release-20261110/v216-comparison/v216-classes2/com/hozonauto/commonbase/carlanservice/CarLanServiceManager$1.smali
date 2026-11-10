.class Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager$1;
.super Ljava/lang/Object;
.source "CarLanServiceManager.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;


# direct methods
.method constructor <init>(Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;)V
    .registers 2

    .line 31
    iput-object p1, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager$1;->this$0:Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 4

    .line 34
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "CarLanService connected."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Meter CarLanServiceManager"

    invoke-static {p2, p1}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 35
    iget-object p1, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager$1;->this$0:Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;

    invoke-static {p1}, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->access$000(Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;)Ljava/util/concurrent/Semaphore;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/Semaphore;->release()V

    .line 37
    :try_start_23
    iget-object p1, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager$1;->this$0:Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;

    iget-object p2, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager$1;->this$0:Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;

    invoke-static {p2}, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->access$200(Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;)Lhozonauto/carlan/CarLan;

    move-result-object p2

    const-string v0, "com.hozonauto.carlanservice.LanCommonService"

    invoke-virtual {p2, v0}, Lhozonauto/carlan/CarLan;->getCarLanManager(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lhozonauto/carlan/CarLanCommonManager;

    invoke-static {p1, p2}, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->access$102(Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;Lhozonauto/carlan/CarLanCommonManager;)Lhozonauto/carlan/CarLanCommonManager;

    .line 38
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp36()Z

    move-result p1

    if-eqz p1, :cond_4b

    .line 39
    iget-object p1, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager$1;->this$0:Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;

    invoke-static {p1}, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->access$100(Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;)Lhozonauto/carlan/CarLanCommonManager;

    move-result-object p1

    const/16 p2, 0x2004

    iget-object v0, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager$1;->this$0:Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;

    iget-object v0, v0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->listener:Lhozonauto/carlan/CarLanCommonManager$CarLanCommonListener;

    invoke-virtual {p1, p2, v0}, Lhozonauto/carlan/CarLanCommonManager;->registerListener(ILhozonauto/carlan/CarLanCommonManager$CarLanCommonListener;)V

    .line 41
    :cond_4b
    iget-object p1, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager$1;->this$0:Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;

    iget-object p1, p1, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->mListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_53
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_67

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceListener;

    .line 42
    invoke-interface {p2}, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceListener;->onConnected()V
    :try_end_62
    .catch Lhozonauto/carlan/CarLanNotConnectedException; {:try_start_23 .. :try_end_62} :catch_63

    goto :goto_53

    :catch_63
    move-exception p1

    .line 45
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 47
    :cond_67
    monitor-enter p0

    .line 48
    :try_start_68
    iget-object p1, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager$1;->this$0:Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->access$302(Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;Z)Z

    .line 49
    monitor-exit p0

    return-void

    :catchall_70
    move-exception p1

    monitor-exit p0
    :try_end_72
    .catchall {:try_start_68 .. :try_end_72} :catchall_70

    throw p1
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 3

    const-string p1, "Meter CarLanServiceManager"

    const-string v0, "service disconnected."

    .line 55
    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 56
    iget-object p1, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager$1;->this$0:Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;

    invoke-static {p1}, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->access$400(Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;)Z

    move-result p1

    if-eqz p1, :cond_10

    return-void

    .line 59
    :cond_10
    iget-object p1, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager$1;->this$0:Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;

    iget-object p1, p1, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->mListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_18
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceListener;

    .line 60
    invoke-interface {v0}, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceListener;->onDisconnected()V

    goto :goto_18

    .line 62
    :cond_28
    iget-object p1, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager$1;->this$0:Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;

    invoke-static {p1}, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->access$500(Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;)V

    .line 63
    monitor-enter p0

    .line 64
    :try_start_2e
    iget-object p1, p0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager$1;->this$0:Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->access$302(Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;Z)Z

    .line 65
    monitor-exit p0

    return-void

    :catchall_36
    move-exception p1

    monitor-exit p0
    :try_end_38
    .catchall {:try_start_2e .. :try_end_38} :catchall_36

    throw p1
.end method
