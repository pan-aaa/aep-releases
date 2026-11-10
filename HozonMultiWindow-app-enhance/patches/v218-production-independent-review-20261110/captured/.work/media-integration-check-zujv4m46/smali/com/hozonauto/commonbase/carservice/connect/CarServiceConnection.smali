.class public Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;
.super Ljava/lang/Object;
.source "CarServiceConnection.java"


# static fields
.field private static carServiceConnection:Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;


# instance fields
.field private mCarServiceHelper:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

.field private mCarServiceListener:Lcom/hozonauto/libs/carmanager/CarServiceListener;

.field public mListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/hozonauto/libs/carmanager/CarServiceListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->mListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 220
    new-instance v0, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection$1;-><init>(Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;)V

    iput-object v0, p0, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->mCarServiceListener:Lcom/hozonauto/libs/carmanager/CarServiceListener;

    .line 27
    new-instance v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    invoke-direct {v0}, Lcom/hozonauto/libs/carmanager/CarServiceHelper;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->mCarServiceHelper:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    .line 28
    iget-object v1, p0, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->mCarServiceListener:Lcom/hozonauto/libs/carmanager/CarServiceListener;

    invoke-virtual {v0, v1}, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->addListener(Lcom/hozonauto/libs/carmanager/CarServiceListener;)Z

    return-void
.end method

.method public static declared-synchronized getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;
    .locals 2

    const-class v0, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    monitor-enter v0

    .line 32
    :try_start_0
    sget-object v1, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->carServiceConnection:Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    if-nez v1, :cond_0

    .line 33
    new-instance v1, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    invoke-direct {v1}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;-><init>()V

    sput-object v1, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->carServiceConnection:Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    .line 35
    :cond_0
    sget-object v1, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->carServiceConnection:Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method


# virtual methods
.method public addListener(Lcom/hozonauto/libs/carmanager/CarServiceListener;)Z
    .locals 1

    .line 167
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->mListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 168
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->mListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public carPropertyEnergyFlowOts2Listener()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 117
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->mCarServiceHelper:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    if-nez v0, :cond_0

    return-void

    .line 120
    :cond_0
    invoke-virtual {v0}, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->carPropertyEnergyFlowOts2Listener()V

    return-void
.end method

.method public declared-synchronized connect(Landroid/content/pm/PackageManager;Landroid/content/Context;)Z
    .locals 1

    monitor-enter p0

    const/4 v0, 0x0

    .line 46
    :try_start_0
    invoke-virtual {p0, p1, p2, v0}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->connect(Landroid/content/pm/PackageManager;Landroid/content/Context;Landroid/os/Handler;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized connect(Landroid/content/pm/PackageManager;Landroid/content/Context;Landroid/os/Handler;)Z
    .locals 2

    monitor-enter p0

    :try_start_0
    const-string v0, "CarServiceConnection"

    const-string v1, "connect"

    .line 50
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 51
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->mCarServiceHelper:Lcom/hozonauto/libs/carmanager/CarServiceHelper;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    .line 52
    monitor-exit p0

    return p1

    .line 54
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->mCarServiceHelper:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    invoke-virtual {v0, p1, p2, p3}, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->connect(Landroid/content/pm/PackageManager;Landroid/content/Context;Landroid/os/Handler;)Z

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public getCarAudioManager()Landroid/car/hozon/HozonCarAudioManager;
    .locals 1

    .line 192
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->mCarServiceHelper:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 195
    :cond_0
    invoke-virtual {v0}, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->getCarAudioManager()Landroid/car/hozon/HozonCarAudioManager;

    move-result-object v0

    return-object v0
.end method

.method public getCarPropertyManager()Landroid/car/hardware/property/CarPropertyManager;
    .locals 1

    .line 181
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->mCarServiceHelper:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 184
    :cond_0
    invoke-virtual {v0}, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->getCarPropertyManager()Landroid/car/hardware/property/CarPropertyManager;

    move-result-object v0

    return-object v0
.end method

.method public getCarPropertyManagerReady()Ljava/lang/Object;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->mCarServiceHelper:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    if-nez v0, :cond_0

    .line 40
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    return-object v0

    .line 42
    :cond_0
    invoke-virtual {v0}, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->getCarPropertyManagerReady()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getCarServiceHelper()Lcom/hozonauto/libs/carmanager/CarServiceHelper;
    .locals 1

    .line 188
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->mCarServiceHelper:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    return-object v0
.end method

.method public getCarSpeed()F
    .locals 1

    .line 207
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->mCarServiceHelper:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    if-nez v0, :cond_0

    const/high16 v0, -0x40800000    # -1.0f

    return v0

    .line 210
    :cond_0
    invoke-virtual {v0}, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->getCarSpeed()F

    move-result v0

    return v0
.end method

.method public getGearState()I
    .locals 1

    .line 214
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->mCarServiceHelper:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    if-nez v0, :cond_0

    const/4 v0, -0x1

    return v0

    .line 217
    :cond_0
    invoke-virtual {v0}, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->getGearState()I

    move-result v0

    return v0
.end method

.method public getIntProperty(II)I
    .locals 1

    .line 200
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->mCarServiceHelper:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    if-nez v0, :cond_0

    const/4 p1, -0x1

    return p1

    .line 203
    :cond_0
    invoke-virtual {v0, p1, p2}, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->getIntProperty(II)I

    move-result p1

    return p1
.end method

.method public leftCardCarInfoManagerRegisterListener()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 74
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->mCarServiceHelper:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    if-nez v0, :cond_0

    return-void

    .line 77
    :cond_0
    invoke-virtual {v0}, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->leftCardCarInfoManagerRegisterListener()V

    return-void
.end method

.method public mapInfoManagerRegisterListener()V
    .locals 1

    .line 89
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->mCarServiceHelper:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    if-nez v0, :cond_0

    return-void

    .line 92
    :cond_0
    invoke-virtual {v0}, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->nnpPilotPropertyManagerRegisterListener()V

    return-void
.end method

.method public registADASListener([I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 124
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->mCarServiceHelper:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    if-nez v0, :cond_0

    return-void

    .line 127
    :cond_0
    invoke-virtual {v0, p1}, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->registADASListener([I)V

    return-void
.end method

.method public removeListener(Lcom/hozonauto/libs/carmanager/CarServiceListener;)Z
    .locals 1

    .line 174
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->mListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 175
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->mListenerList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public setCarHalType(III)V
    .locals 1

    .line 138
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->mCarServiceHelper:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    if-eqz v0, :cond_0

    .line 139
    invoke-virtual {v0, p1, p2, p3}, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->setCarHalType(III)V

    :cond_0
    return-void
.end method
