.class public Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;
.super Ljava/lang/Object;
.source "DockCardCarInfoManager.java"


# static fields
.field private static leftCardManagerInstance:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;


# instance fields
.field private mCarStatusViewLists:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;",
            ">;"
        }
    .end annotation
.end field

.field private mLeftCardCarInfoController:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->mCarStatusViewLists:Ljava/util/ArrayList;

    .line 17
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;)Ljava/util/ArrayList;
    .registers 1

    .line 11
    iget-object p0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->mCarStatusViewLists:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$100(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;)Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;
    .registers 1

    .line 11
    iget-object p0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->mLeftCardCarInfoController:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    return-object p0
.end method

.method public static declared-synchronized getInstance()Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;
    .registers 2

    const-class v0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;

    monitor-enter v0

    .line 23
    :try_start_3
    sget-object v1, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->leftCardManagerInstance:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;

    if-nez v1, :cond_e

    .line 24
    new-instance v1, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;

    invoke-direct {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;-><init>()V

    sput-object v1, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->leftCardManagerInstance:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;

    .line 26
    :cond_e
    sget-object v1, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->leftCardManagerInstance:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_12

    monitor-exit v0

    return-object v1

    :catchall_12
    move-exception v1

    monitor-exit v0

    throw v1
.end method


# virtual methods
.method public clickIgnoreBtn()V
    .registers 2

    .line 72
    :try_start_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->mLeftCardCarInfoController:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->mLeftCardCarInfoController:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    if-eqz v0, :cond_16

    .line 73
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->mLeftCardCarInfoController:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->removeIgnoreMessage()V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_11} :catch_12

    goto :goto_16

    :catch_12
    move-exception v0

    .line 76
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_16
    :goto_16
    return-void
.end method

.method public create(Landroid/content/Context;)V
    .registers 6

    .line 31
    invoke-static {}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->getInstance()Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->mLeftCardCarInfoController:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    .line 32
    sget-object p1, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->leftCardManagerInstance:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;

    monitor-enter p1

    .line 33
    :try_start_9
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->mLeftCardCarInfoController:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    if-eqz v0, :cond_20

    .line 34
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->mLeftCardCarInfoController:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    new-instance v1, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager$1;

    invoke-direct {v1, p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager$1;-><init>(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;)V

    new-instance v2, Landroid/os/Handler;

    .line 43
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 34
    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->requestRefresh(Ljava/lang/Runnable;Landroid/os/Handler;)V

    .line 45
    :cond_20
    monitor-exit p1

    return-void

    :catchall_22
    move-exception v0

    monitor-exit p1
    :try_end_24
    .catchall {:try_start_9 .. :try_end_24} :catchall_22

    throw v0
.end method

.method public hasFault()Z
    .registers 2

    .line 87
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->mLeftCardCarInfoController:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    if-eqz v0, :cond_e

    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    if-nez v0, :cond_9

    goto :goto_e

    .line 89
    :cond_9
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->hasFault()Z

    move-result v0

    return v0

    :cond_e
    :goto_e
    const/4 v0, 0x0

    return v0
.end method

.method public removeHideMessage()V
    .registers 2

    .line 93
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->mLeftCardCarInfoController:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    if-eqz v0, :cond_b

    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    if-eqz v0, :cond_b

    .line 94
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->removeHideMessage()V

    :cond_b
    return-void
.end method

.method public setCarStatusView(Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;)V
    .registers 5

    .line 59
    sget-object v0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->leftCardManagerInstance:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;

    monitor-enter v0

    if-eqz p1, :cond_33

    .line 60
    :try_start_5
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->mLeftCardCarInfoController:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    if-eqz v1, :cond_33

    .line 61
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->mCarStatusViewLists:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 62
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->mLeftCardCarInfoController:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->mCarStatusViewLists:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->setCarStatusView(Ljava/util/ArrayList;)V

    .line 63
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->mCarStatusViewLists:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;

    .line 64
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->mLeftCardCarInfoController:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->dockCardCarInfoUtil:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-interface {v1, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;->updateCarStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    goto :goto_1d

    .line 67
    :cond_33
    monitor-exit v0

    return-void

    :catchall_35
    move-exception p1

    monitor-exit v0
    :try_end_37
    .catchall {:try_start_5 .. :try_end_37} :catchall_35

    throw p1
.end method

.method public setFaultStateCallBack(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$FaultStateCallBack;)V
    .registers 3

    .line 50
    :try_start_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->mLeftCardCarInfoController:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    if-eqz v0, :cond_e

    .line 51
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->mLeftCardCarInfoController:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;

    invoke-virtual {v0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoController;->addFaultStateListener(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$FaultStateCallBack;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_a

    goto :goto_e

    :catch_a
    move-exception p1

    .line 54
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_e
    :goto_e
    return-void
.end method
