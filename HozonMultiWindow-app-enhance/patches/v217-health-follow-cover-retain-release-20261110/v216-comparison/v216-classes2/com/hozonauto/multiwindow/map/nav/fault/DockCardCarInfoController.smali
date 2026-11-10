.class public Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;
.super Ljava/lang/Object;
.source "DockCardCarInfoController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;,
        Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LazyHolder;
    }
.end annotation


# instance fields
.field private dockCardCarInfoConnection:Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

.field public final dockCardCarInfoListener:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;

.field public dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->setConnect(Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;)V

    .line 31
    new-instance v0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-direct {v0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    .line 32
    new-instance v0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;-><init>(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoListener:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LeftCardCarInfoListener;

    .line 33
    invoke-virtual {p0, v0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->addListener(Lcom/hozonauto/libs/carmanager/CarServiceListener;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$1;)V
    .registers 2

    .line 14
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;-><init>()V

    return-void
.end method

.method static synthetic access$200(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;)Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;
    .registers 1

    .line 14
    iget-object p0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoConnection:Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    return-object p0
.end method

.method public static declared-synchronized getInstance()Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;
    .registers 2

    const-class v0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    monitor-enter v0

    .line 26
    :try_start_3
    invoke-static {}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$LazyHolder;->access$100()Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    move-result-object v1
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_9

    monitor-exit v0

    return-object v1

    :catchall_9
    move-exception v1

    monitor-exit v0

    throw v1
.end method


# virtual methods
.method public addFaultStateListener(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$FaultStateCallBack;)V
    .registers 3

    .line 50
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    if-eqz v0, :cond_7

    .line 51
    invoke-virtual {v0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->setFaultStateCallBack(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$FaultStateCallBack;)V

    :cond_7
    return-void
.end method

.method public addListener(Lcom/hozonauto/libs/carmanager/CarServiceListener;)V
    .registers 4

    .line 41
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "addListener:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DockCardCarInfoControl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 42
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoConnection:Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    if-eqz v0, :cond_1e

    .line 43
    invoke-virtual {v0, p1}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->addListener(Lcom/hozonauto/libs/carmanager/CarServiceListener;)Z

    goto :goto_23

    :cond_1e
    const-string p1, "addListener:leftCardCarInfoConnection == null"

    .line 45
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_23
    return-void
.end method

.method public requestRefresh(Ljava/lang/Runnable;Landroid/os/Handler;)V
    .registers 5

    const-string v0, "DockCardCarInfoControl"

    const-string v1, "requestRefresh:"

    .line 137
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    new-instance v0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$1;

    invoke-direct {v0, p0, p2, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController$1;-><init>(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;Landroid/os/Handler;Ljava/lang/Runnable;)V

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Void;

    .line 164
    invoke-virtual {v0, p1}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public setConnect(Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;)V
    .registers 2

    .line 37
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoConnection:Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    return-void
.end method
