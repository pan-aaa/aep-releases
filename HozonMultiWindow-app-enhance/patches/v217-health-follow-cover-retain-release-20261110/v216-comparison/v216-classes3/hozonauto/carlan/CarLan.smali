.class public Lhozonauto/carlan/CarLan;
.super Ljava/lang/Object;
.source "CarLan.java"


# instance fields
.field private final mCarManagerLock:Ljava/lang/Object;

.field private mConnectionRetryCount:I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "this"
        }
    .end annotation
.end field

.field private final mConnectionRetryFailedRunnable:Ljava/lang/Runnable;

.field private final mConnectionRetryRunnable:Ljava/lang/Runnable;

.field private mConnectionState:I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "this"
        }
    .end annotation
.end field

.field private final mContext:Landroid/content/Context;

.field private final mEventHandler:Landroid/os/Handler;

.field private final mMainThreadEventHandler:Landroid/os/Handler;

.field private final mOwnsService:Z

.field private mService:Lhozonauto/carlan/ICarLan;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "this"
        }
    .end annotation
.end field

.field private final mServiceConnectionListener:Landroid/content/ServiceConnection;

.field private final mServiceConnectionListenerClient:Landroid/content/ServiceConnection;

.field private final mServiceMap:Ljava/util/HashMap;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mCarManagerLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lhozonauto/carlan/CarLanManagerBase;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Landroid/content/Context;Landroid/content/ServiceConnection;Landroid/os/Handler;)V
    .registers 5

    .line 181
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 101
    new-instance v0, Lhozonauto/carlan/CarLan$1;

    invoke-direct {v0, p0}, Lhozonauto/carlan/CarLan$1;-><init>(Lhozonauto/carlan/CarLan;)V

    iput-object v0, p0, Lhozonauto/carlan/CarLan;->mConnectionRetryRunnable:Ljava/lang/Runnable;

    .line 108
    new-instance v0, Lhozonauto/carlan/CarLan$2;

    invoke-direct {v0, p0}, Lhozonauto/carlan/CarLan$2;-><init>(Lhozonauto/carlan/CarLan;)V

    iput-object v0, p0, Lhozonauto/carlan/CarLan;->mConnectionRetryFailedRunnable:Ljava/lang/Runnable;

    .line 116
    new-instance v0, Lhozonauto/carlan/CarLan$3;

    invoke-direct {v0, p0}, Lhozonauto/carlan/CarLan$3;-><init>(Lhozonauto/carlan/CarLan;)V

    iput-object v0, p0, Lhozonauto/carlan/CarLan;->mServiceConnectionListener:Landroid/content/ServiceConnection;

    .line 137
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lhozonauto/carlan/CarLan;->mCarManagerLock:Ljava/lang/Object;

    .line 138
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lhozonauto/carlan/CarLan;->mServiceMap:Ljava/util/HashMap;

    .line 182
    iput-object p1, p0, Lhozonauto/carlan/CarLan;->mContext:Landroid/content/Context;

    .line 183
    invoke-static {p3}, Lhozonauto/carlan/CarLan;->determineEventHandler(Landroid/os/Handler;)Landroid/os/Handler;

    move-result-object p1

    iput-object p1, p0, Lhozonauto/carlan/CarLan;->mEventHandler:Landroid/os/Handler;

    .line 184
    invoke-static {p1}, Lhozonauto/carlan/CarLan;->determineMainThreadEventHandler(Landroid/os/Handler;)Landroid/os/Handler;

    move-result-object p1

    iput-object p1, p0, Lhozonauto/carlan/CarLan;->mMainThreadEventHandler:Landroid/os/Handler;

    const/4 p1, 0x0

    .line 186
    iput-object p1, p0, Lhozonauto/carlan/CarLan;->mService:Lhozonauto/carlan/ICarLan;

    const/4 p1, 0x1

    .line 187
    iput-boolean p1, p0, Lhozonauto/carlan/CarLan;->mOwnsService:Z

    .line 188
    iput-object p2, p0, Lhozonauto/carlan/CarLan;->mServiceConnectionListenerClient:Landroid/content/ServiceConnection;

    return-void
.end method

.method static synthetic access$000(Lhozonauto/carlan/CarLan;)V
    .registers 1

    .line 28
    invoke-direct {p0}, Lhozonauto/carlan/CarLan;->startCarService()V

    return-void
.end method

.method static synthetic access$100(Lhozonauto/carlan/CarLan;)Landroid/content/ServiceConnection;
    .registers 1

    .line 28
    iget-object p0, p0, Lhozonauto/carlan/CarLan;->mServiceConnectionListener:Landroid/content/ServiceConnection;

    return-object p0
.end method

.method static synthetic access$202(Lhozonauto/carlan/CarLan;Lhozonauto/carlan/ICarLan;)Lhozonauto/carlan/ICarLan;
    .registers 2

    .line 28
    iput-object p1, p0, Lhozonauto/carlan/CarLan;->mService:Lhozonauto/carlan/ICarLan;

    return-object p1
.end method

.method static synthetic access$302(Lhozonauto/carlan/CarLan;I)I
    .registers 2

    .line 28
    iput p1, p0, Lhozonauto/carlan/CarLan;->mConnectionState:I

    return p1
.end method

.method static synthetic access$400(Lhozonauto/carlan/CarLan;)Landroid/content/ServiceConnection;
    .registers 1

    .line 28
    iget-object p0, p0, Lhozonauto/carlan/CarLan;->mServiceConnectionListenerClient:Landroid/content/ServiceConnection;

    return-object p0
.end method

.method public static checkCarNotConnectedExceptionFromCarService(Ljava/lang/IllegalStateException;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lhozonauto/carlan/CarLanNotConnectedException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 338
    invoke-virtual {p0}, Ljava/lang/IllegalStateException;->getMessage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CarLanNotConnected"

    .line 339
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 340
    new-instance p0, Lhozonauto/carlan/CarLanNotConnectedException;

    invoke-direct {p0}, Lhozonauto/carlan/CarLanNotConnectedException;-><init>()V

    throw p0

    .line 342
    :cond_12
    throw p0
.end method

.method public static createCarLan(Landroid/content/Context;Landroid/content/ServiceConnection;Landroid/os/Handler;)Lhozonauto/carlan/CarLan;
    .registers 4

    .line 162
    :try_start_0
    new-instance v0, Lhozonauto/carlan/CarLan;

    invoke-direct {v0, p0, p1, p2}, Lhozonauto/carlan/CarLan;-><init>(Landroid/content/Context;Landroid/content/ServiceConnection;Landroid/os/Handler;)V
    :try_end_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_5} :catch_6

    return-object v0

    :catch_6
    move-exception p0

    .line 164
    invoke-virtual {p0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0
.end method

.method private createCarLanManager(Ljava/lang/String;Landroid/os/IBinder;)Lhozonauto/carlan/CarLanManagerBase;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lhozonauto/carlan/CarLanNotConnectedException;
        }
    .end annotation

    .line 360
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, -0x5c4b63f4

    const/4 v2, 0x1

    if-eq v0, v1, :cond_1a

    const v1, -0xc943f17

    if-eq v0, v1, :cond_10

    goto :goto_24

    :cond_10
    const-string v0, "com.hozonauto.carlanservice.LanCommonService"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_24

    const/4 p1, 0x0

    goto :goto_25

    :cond_1a
    const-string v0, "com.hozonauto.carlanservice.LanDmsService"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_24

    move p1, v2

    goto :goto_25

    :cond_24
    :goto_24
    const/4 p1, -0x1

    :goto_25
    if-eqz p1, :cond_35

    if-eq p1, v2, :cond_2b

    const/4 p1, 0x0

    goto :goto_3e

    .line 365
    :cond_2b
    new-instance p1, Lhozonauto/carlan/CarLanDmsManager;

    iget-object v0, p0, Lhozonauto/carlan/CarLan;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lhozonauto/carlan/CarLan;->mEventHandler:Landroid/os/Handler;

    invoke-direct {p1, p2, v0, v1}, Lhozonauto/carlan/CarLanDmsManager;-><init>(Landroid/os/IBinder;Landroid/content/Context;Landroid/os/Handler;)V

    goto :goto_3e

    .line 362
    :cond_35
    new-instance p1, Lhozonauto/carlan/CarLanCommonManager;

    iget-object v0, p0, Lhozonauto/carlan/CarLan;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lhozonauto/carlan/CarLan;->mEventHandler:Landroid/os/Handler;

    invoke-direct {p1, p2, v0, v1}, Lhozonauto/carlan/CarLanCommonManager;-><init>(Landroid/os/IBinder;Landroid/content/Context;Landroid/os/Handler;)V

    :goto_3e
    return-object p1
.end method

.method private static determineEventHandler(Landroid/os/Handler;)Landroid/os/Handler;
    .registers 2

    if-nez p0, :cond_c

    .line 214
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p0

    .line 215
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    move-object p0, v0

    :cond_c
    return-object p0
.end method

.method private static determineMainThreadEventHandler(Landroid/os/Handler;)Landroid/os/Handler;
    .registers 3

    .line 208
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    .line 209
    invoke-virtual {p0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v1, v0, :cond_b

    goto :goto_10

    :cond_b
    new-instance p0, Landroid/os/Handler;

    invoke-direct {p0, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    :goto_10
    return-object p0
.end method

.method private declared-synchronized getICarLanOrThrow()Lhozonauto/carlan/ICarLan;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    monitor-enter p0

    .line 396
    :try_start_1
    iget-object v0, p0, Lhozonauto/carlan/CarLan;->mService:Lhozonauto/carlan/ICarLan;

    if-eqz v0, :cond_9

    .line 399
    iget-object v0, p0, Lhozonauto/carlan/CarLan;->mService:Lhozonauto/carlan/ICarLan;
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_11

    monitor-exit p0

    return-object v0

    .line 397
    :cond_9
    :try_start_9
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "not connected"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_11
    .catchall {:try_start_9 .. :try_end_11} :catchall_11

    :catchall_11
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private handleRemoteException(Landroid/os/RemoteException;)V
    .registers 4

    const-string v0, "CARLAN.L"

    const-string v1, "RemoteException"

    .line 403
    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 404
    invoke-virtual {p0}, Lhozonauto/carlan/CarLan;->disconnect()V

    return-void
.end method

.method private startCarService()V
    .registers 7

    .line 374
    const-class v0, Lhozonauto/carlan/CarLan;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "startCarService mConnectionRetryCount="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lhozonauto/carlan/CarLan;->mConnectionRetryCount:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 375
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    const-string v2, "com.hozonauto.carlanservice"

    .line 376
    invoke-virtual {v1, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const-string v2, "com.hozonauto.carlanservice.ICarLan"

    .line 377
    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 378
    iget-object v2, p0, Lhozonauto/carlan/CarLan;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lhozonauto/carlan/CarLan;->mServiceConnectionListener:Landroid/content/ServiceConnection;

    sget-object v4, Landroid/os/UserHandle;->CURRENT_OR_SELF:Landroid/os/UserHandle;

    const/4 v5, 0x1

    invoke-virtual {v2, v1, v3, v5, v4}, Landroid/content/Context;->bindServiceAsUser(Landroid/content/Intent;Landroid/content/ServiceConnection;ILandroid/os/UserHandle;)Z

    move-result v1

    .line 380
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "bound="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v1, :cond_75

    .line 382
    iget v0, p0, Lhozonauto/carlan/CarLan;->mConnectionRetryCount:I

    add-int/2addr v0, v5

    iput v0, p0, Lhozonauto/carlan/CarLan;->mConnectionRetryCount:I

    int-to-long v0, v0

    const-wide/16 v2, 0x14

    cmp-long v0, v0, v2

    if-lez v0, :cond_6b

    const-string v0, "CARLAN.L"

    const-string v1, "cannot bind to car lan service after max retry"

    .line 384
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 385
    iget-object v0, p0, Lhozonauto/carlan/CarLan;->mMainThreadEventHandler:Landroid/os/Handler;

    iget-object v1, p0, Lhozonauto/carlan/CarLan;->mConnectionRetryFailedRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_78

    .line 387
    :cond_6b
    iget-object v0, p0, Lhozonauto/carlan/CarLan;->mEventHandler:Landroid/os/Handler;

    iget-object v1, p0, Lhozonauto/carlan/CarLan;->mConnectionRetryRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_78

    :cond_75
    const/4 v0, 0x0

    .line 391
    iput v0, p0, Lhozonauto/carlan/CarLan;->mConnectionRetryCount:I

    :goto_78
    return-void
.end method

.method private tearDownCarManagers()V
    .registers 4

    .line 408
    iget-object v0, p0, Lhozonauto/carlan/CarLan;->mCarManagerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 409
    :try_start_3
    iget-object v1, p0, Lhozonauto/carlan/CarLan;->mServiceMap:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lhozonauto/carlan/CarLanManagerBase;

    .line 410
    invoke-interface {v2}, Lhozonauto/carlan/CarLanManagerBase;->onCarLanDisconnected()V

    goto :goto_d

    :cond_1d
    const-string v1, "CARLAN.L"

    const-string v2, "clear mServiceMap"

    .line 412
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 413
    iget-object v1, p0, Lhozonauto/carlan/CarLan;->mServiceMap:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    .line 414
    monitor-exit v0

    return-void

    :catchall_2b
    move-exception v1

    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_3 .. :try_end_2d} :catchall_2b

    throw v1
.end method


# virtual methods
.method public connect()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 226
    monitor-enter p0

    .line 227
    :try_start_1
    iget v0, p0, Lhozonauto/carlan/CarLan;->mConnectionState:I

    if-nez v0, :cond_d

    const/4 v0, 0x1

    .line 230
    iput v0, p0, Lhozonauto/carlan/CarLan;->mConnectionState:I

    .line 231
    invoke-direct {p0}, Lhozonauto/carlan/CarLan;->startCarService()V

    .line 232
    monitor-exit p0

    return-void

    .line 228
    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "already connected or connecting"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_15
    move-exception v0

    .line 232
    monitor-exit p0
    :try_end_17
    .catchall {:try_start_1 .. :try_end_17} :catchall_15

    throw v0
.end method

.method public disconnect()V
    .registers 3

    .line 241
    monitor-enter p0

    .line 242
    :try_start_1
    iget v0, p0, Lhozonauto/carlan/CarLan;->mConnectionState:I

    if-nez v0, :cond_7

    .line 243
    monitor-exit p0

    return-void

    .line 245
    :cond_7
    iget-object v0, p0, Lhozonauto/carlan/CarLan;->mEventHandler:Landroid/os/Handler;

    iget-object v1, p0, Lhozonauto/carlan/CarLan;->mConnectionRetryRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 246
    iget-object v0, p0, Lhozonauto/carlan/CarLan;->mMainThreadEventHandler:Landroid/os/Handler;

    iget-object v1, p0, Lhozonauto/carlan/CarLan;->mConnectionRetryFailedRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 247
    iput v0, p0, Lhozonauto/carlan/CarLan;->mConnectionRetryCount:I

    .line 248
    invoke-direct {p0}, Lhozonauto/carlan/CarLan;->tearDownCarManagers()V

    const/4 v1, 0x0

    .line 249
    iput-object v1, p0, Lhozonauto/carlan/CarLan;->mService:Lhozonauto/carlan/ICarLan;

    .line 250
    iput v0, p0, Lhozonauto/carlan/CarLan;->mConnectionState:I

    .line 252
    iget-boolean v0, p0, Lhozonauto/carlan/CarLan;->mOwnsService:Z

    if-eqz v0, :cond_2b

    .line 253
    iget-object v0, p0, Lhozonauto/carlan/CarLan;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lhozonauto/carlan/CarLan;->mServiceConnectionListener:Landroid/content/ServiceConnection;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 255
    :cond_2b
    monitor-exit p0

    return-void

    :catchall_2d
    move-exception v0

    monitor-exit p0
    :try_end_2f
    .catchall {:try_start_1 .. :try_end_2f} :catchall_2d

    throw v0
.end method

.method public getCarLanManager(Ljava/lang/String;)Ljava/lang/Object;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lhozonauto/carlan/CarLanNotConnectedException;
        }
    .end annotation

    .line 290
    invoke-direct {p0}, Lhozonauto/carlan/CarLan;->getICarLanOrThrow()Lhozonauto/carlan/ICarLan;

    move-result-object v0

    .line 291
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mServiceMap.size="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lhozonauto/carlan/CarLan;->mServiceMap:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CARLAN.L"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 292
    iget-object v1, p0, Lhozonauto/carlan/CarLan;->mCarManagerLock:Ljava/lang/Object;

    monitor-enter v1

    .line 293
    :try_start_23
    iget-object v2, p0, Lhozonauto/carlan/CarLan;->mServiceMap:Ljava/util/HashMap;

    invoke-virtual {v2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lhozonauto/carlan/CarLanManagerBase;
    :try_end_2b
    .catchall {:try_start_23 .. :try_end_2b} :catchall_76

    if-nez v2, :cond_74

    .line 296
    :try_start_2d
    invoke-interface {v0, p1}, Lhozonauto/carlan/ICarLan;->getCarLanService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    const/4 v3, 0x0

    if-nez v0, :cond_4c

    const-string v0, "CARLAN.L"

    .line 298
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getCarLanManager could not get binder for service:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4a
    .catch Landroid/os/RemoteException; {:try_start_2d .. :try_end_4a} :catch_70
    .catchall {:try_start_2d .. :try_end_4a} :catchall_76

    .line 300
    :try_start_4a
    monitor-exit v1
    :try_end_4b
    .catchall {:try_start_4a .. :try_end_4b} :catchall_76

    return-object v3

    .line 302
    :cond_4c
    :try_start_4c
    invoke-direct {p0, p1, v0}, Lhozonauto/carlan/CarLan;->createCarLanManager(Ljava/lang/String;Landroid/os/IBinder;)Lhozonauto/carlan/CarLanManagerBase;

    move-result-object v2

    if-nez v2, :cond_6a

    const-string v0, "CARLAN.L"

    .line 304
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getCarLanManager could not create manager for service:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_68
    .catch Landroid/os/RemoteException; {:try_start_4c .. :try_end_68} :catch_70
    .catchall {:try_start_4c .. :try_end_68} :catchall_76

    .line 307
    :try_start_68
    monitor-exit v1
    :try_end_69
    .catchall {:try_start_68 .. :try_end_69} :catchall_76

    return-object v3

    .line 309
    :cond_6a
    :try_start_6a
    iget-object v0, p0, Lhozonauto/carlan/CarLan;->mServiceMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6f
    .catch Landroid/os/RemoteException; {:try_start_6a .. :try_end_6f} :catch_70
    .catchall {:try_start_6a .. :try_end_6f} :catchall_76

    goto :goto_74

    :catch_70
    move-exception p1

    .line 311
    :try_start_71
    invoke-direct {p0, p1}, Lhozonauto/carlan/CarLan;->handleRemoteException(Landroid/os/RemoteException;)V

    .line 314
    :cond_74
    :goto_74
    monitor-exit v1

    return-object v2

    :catchall_76
    move-exception p1

    monitor-exit v1
    :try_end_78
    .catchall {:try_start_71 .. :try_end_78} :catchall_76

    throw p1
.end method

.method public isConnected()Z
    .registers 2

    .line 264
    monitor-enter p0

    .line 265
    :try_start_1
    iget-object v0, p0, Lhozonauto/carlan/CarLan;->mService:Lhozonauto/carlan/ICarLan;

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    monitor-exit p0

    return v0

    :catchall_a
    move-exception v0

    .line 266
    monitor-exit p0
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_a

    throw v0
.end method

.method public isConnecting()Z
    .registers 3

    .line 274
    monitor-enter p0

    .line 275
    :try_start_1
    iget v0, p0, Lhozonauto/carlan/CarLan;->mConnectionState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_7

    goto :goto_8

    :cond_7
    const/4 v1, 0x0

    :goto_8
    monitor-exit p0

    return v1

    :catchall_a
    move-exception v0

    .line 276
    monitor-exit p0
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_a

    throw v0
.end method
