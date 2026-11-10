.class public final Lcom/hozonauto/maplibs/navi/Navi;
.super Ljava/lang/Object;
.source "Navi.java"


# instance fields
.field private mComponentName:Landroid/content/ComponentName;

.field private mConnectionRetryCount:I
    .annotation build Landroidx/annotation/GuardedBy;
        value = "this"
    .end annotation
.end field

.field private final mConnectionRetryFailedRunnable:Ljava/lang/Runnable;

.field private final mConnectionRetryRunnable:Ljava/lang/Runnable;

.field private mConnectionState:I
    .annotation build Landroidx/annotation/GuardedBy;
        value = "this"
    .end annotation
.end field

.field private final mContext:Landroid/content/Context;

.field private final mEventHandler:Landroid/os/Handler;

.field private final mMainThreadEventHandler:Landroid/os/Handler;

.field private final mOwnsService:Z

.field private mService:Lcom/hozonauto/maplibs/INavi;
    .annotation build Landroidx/annotation/GuardedBy;
        value = "this"
    .end annotation
.end field

.field private final mServiceConnectionListener:Landroid/content/ServiceConnection;

.field private final mServiceConnectionListenerClient:Landroid/content/ServiceConnection;

.field private mServiceDied:Z

.field private mServiceDisconnectRunnable:Ljava/lang/Runnable;

.field private final mServiceMap:Ljava/util/HashMap;
    .annotation build Landroidx/annotation/GuardedBy;
        value = "mCarManagerLock"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/hozonauto/maplibs/navi/NavManagerBase;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Landroid/content/Context;Landroid/content/ServiceConnection;Landroid/os/Handler;)V
    .registers 5

    .line 117
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 51
    iput-boolean v0, p0, Lcom/hozonauto/maplibs/navi/Navi;->mServiceDied:Z

    .line 57
    new-instance v0, Lcom/hozonauto/maplibs/navi/Navi$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/maplibs/navi/Navi$1;-><init>(Lcom/hozonauto/maplibs/navi/Navi;)V

    iput-object v0, p0, Lcom/hozonauto/maplibs/navi/Navi;->mConnectionRetryRunnable:Ljava/lang/Runnable;

    .line 65
    new-instance v0, Lcom/hozonauto/maplibs/navi/Navi$2;

    invoke-direct {v0, p0}, Lcom/hozonauto/maplibs/navi/Navi$2;-><init>(Lcom/hozonauto/maplibs/navi/Navi;)V

    iput-object v0, p0, Lcom/hozonauto/maplibs/navi/Navi;->mConnectionRetryFailedRunnable:Ljava/lang/Runnable;

    .line 72
    new-instance v0, Lcom/hozonauto/maplibs/navi/Navi$3;

    invoke-direct {v0, p0}, Lcom/hozonauto/maplibs/navi/Navi$3;-><init>(Lcom/hozonauto/maplibs/navi/Navi;)V

    iput-object v0, p0, Lcom/hozonauto/maplibs/navi/Navi;->mServiceConnectionListener:Landroid/content/ServiceConnection;

    .line 110
    new-instance v0, Lcom/hozonauto/maplibs/navi/Navi$4;

    invoke-direct {v0, p0}, Lcom/hozonauto/maplibs/navi/Navi$4;-><init>(Lcom/hozonauto/maplibs/navi/Navi;)V

    iput-object v0, p0, Lcom/hozonauto/maplibs/navi/Navi;->mServiceDisconnectRunnable:Ljava/lang/Runnable;

    .line 118
    iput-object p1, p0, Lcom/hozonauto/maplibs/navi/Navi;->mContext:Landroid/content/Context;

    .line 120
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/maplibs/navi/Navi;->mServiceMap:Ljava/util/HashMap;

    .line 121
    iput-object p2, p0, Lcom/hozonauto/maplibs/navi/Navi;->mServiceConnectionListenerClient:Landroid/content/ServiceConnection;

    .line 122
    invoke-static {p3}, Lcom/hozonauto/maplibs/navi/Navi;->determineEventHandler(Landroid/os/Handler;)Landroid/os/Handler;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/maplibs/navi/Navi;->mEventHandler:Landroid/os/Handler;

    .line 123
    invoke-static {p1}, Lcom/hozonauto/maplibs/navi/Navi;->determineMainThreadEventHandler(Landroid/os/Handler;)Landroid/os/Handler;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/maplibs/navi/Navi;->mMainThreadEventHandler:Landroid/os/Handler;

    const/4 p1, 0x1

    .line 124
    iput-boolean p1, p0, Lcom/hozonauto/maplibs/navi/Navi;->mOwnsService:Z

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/maplibs/navi/Navi;)I
    .registers 1

    .line 33
    iget p0, p0, Lcom/hozonauto/maplibs/navi/Navi;->mConnectionRetryCount:I

    return p0
.end method

.method static synthetic access$100(Lcom/hozonauto/maplibs/navi/Navi;)V
    .registers 1

    .line 33
    invoke-direct {p0}, Lcom/hozonauto/maplibs/navi/Navi;->startNaviService()V

    return-void
.end method

.method static synthetic access$200(Lcom/hozonauto/maplibs/navi/Navi;)Landroid/content/ServiceConnection;
    .registers 1

    .line 33
    iget-object p0, p0, Lcom/hozonauto/maplibs/navi/Navi;->mServiceConnectionListener:Landroid/content/ServiceConnection;

    return-object p0
.end method

.method static synthetic access$300(Lcom/hozonauto/maplibs/navi/Navi;)Lcom/hozonauto/maplibs/INavi;
    .registers 1

    .line 33
    iget-object p0, p0, Lcom/hozonauto/maplibs/navi/Navi;->mService:Lcom/hozonauto/maplibs/INavi;

    return-object p0
.end method

.method static synthetic access$302(Lcom/hozonauto/maplibs/navi/Navi;Lcom/hozonauto/maplibs/INavi;)Lcom/hozonauto/maplibs/INavi;
    .registers 2

    .line 33
    iput-object p1, p0, Lcom/hozonauto/maplibs/navi/Navi;->mService:Lcom/hozonauto/maplibs/INavi;

    return-object p1
.end method

.method static synthetic access$400(Lcom/hozonauto/maplibs/navi/Navi;)I
    .registers 1

    .line 33
    iget p0, p0, Lcom/hozonauto/maplibs/navi/Navi;->mConnectionState:I

    return p0
.end method

.method static synthetic access$402(Lcom/hozonauto/maplibs/navi/Navi;I)I
    .registers 2

    .line 33
    iput p1, p0, Lcom/hozonauto/maplibs/navi/Navi;->mConnectionState:I

    return p1
.end method

.method static synthetic access$500(Lcom/hozonauto/maplibs/navi/Navi;)Ljava/util/HashMap;
    .registers 1

    .line 33
    iget-object p0, p0, Lcom/hozonauto/maplibs/navi/Navi;->mServiceMap:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic access$602(Lcom/hozonauto/maplibs/navi/Navi;Z)Z
    .registers 2

    .line 33
    iput-boolean p1, p0, Lcom/hozonauto/maplibs/navi/Navi;->mServiceDied:Z

    return p1
.end method

.method static synthetic access$700(Lcom/hozonauto/maplibs/navi/Navi;)Ljava/lang/Runnable;
    .registers 1

    .line 33
    iget-object p0, p0, Lcom/hozonauto/maplibs/navi/Navi;->mServiceDisconnectRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$800(Lcom/hozonauto/maplibs/navi/Navi;)Landroid/content/ServiceConnection;
    .registers 1

    .line 33
    iget-object p0, p0, Lcom/hozonauto/maplibs/navi/Navi;->mServiceConnectionListenerClient:Landroid/content/ServiceConnection;

    return-object p0
.end method

.method static synthetic access$900(Lcom/hozonauto/maplibs/navi/Navi;)Landroid/content/ComponentName;
    .registers 1

    .line 33
    iget-object p0, p0, Lcom/hozonauto/maplibs/navi/Navi;->mComponentName:Landroid/content/ComponentName;

    return-object p0
.end method

.method static synthetic access$902(Lcom/hozonauto/maplibs/navi/Navi;Landroid/content/ComponentName;)Landroid/content/ComponentName;
    .registers 2

    .line 33
    iput-object p1, p0, Lcom/hozonauto/maplibs/navi/Navi;->mComponentName:Landroid/content/ComponentName;

    return-object p1
.end method

.method public static create(Landroid/content/Context;Landroid/content/ServiceConnection;Landroid/os/Handler;)Lcom/hozonauto/maplibs/navi/Navi;
    .registers 4

    .line 128
    new-instance v0, Lcom/hozonauto/maplibs/navi/Navi;

    invoke-direct {v0, p0, p1, p2}, Lcom/hozonauto/maplibs/navi/Navi;-><init>(Landroid/content/Context;Landroid/content/ServiceConnection;Landroid/os/Handler;)V

    return-object v0
.end method

.method private createCarManager(Ljava/lang/String;)Lcom/hozonauto/maplibs/navi/NavManagerBase;
    .registers 5

    .line 268
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, 0x3164ae

    const/4 v2, 0x1

    if-eq v0, v1, :cond_1a

    const v1, 0x262c06e5

    if-eq v0, v1, :cond_10

    goto :goto_24

    :cond_10
    const-string v0, "multiscreen"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    move v0, v2

    goto :goto_25

    :cond_1a
    const-string v0, "info"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    const/4 v0, 0x0

    goto :goto_25

    :cond_24
    :goto_24
    const/4 v0, -0x1

    :goto_25
    if-eqz v0, :cond_4a

    if-ne v0, v2, :cond_33

    .line 273
    new-instance v0, Lcom/hozonauto/maplibs/navi/manager/RemoteSurfaceManager;

    iget-object v1, p0, Lcom/hozonauto/maplibs/navi/Navi;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/hozonauto/maplibs/navi/Navi;->mEventHandler:Landroid/os/Handler;

    invoke-direct {v0, p1, v1, v2}, Lcom/hozonauto/maplibs/navi/manager/RemoteSurfaceManager;-><init>(Ljava/lang/String;Landroid/content/Context;Landroid/os/Handler;)V

    goto :goto_53

    .line 276
    :cond_33
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "not find service="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 270
    :cond_4a
    new-instance v0, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;

    iget-object v1, p0, Lcom/hozonauto/maplibs/navi/Navi;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/hozonauto/maplibs/navi/Navi;->mEventHandler:Landroid/os/Handler;

    invoke-direct {v0, p1, v1, v2}, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;-><init>(Ljava/lang/String;Landroid/content/Context;Landroid/os/Handler;)V

    :goto_53
    return-object v0
.end method

.method private static determineEventHandler(Landroid/os/Handler;)Landroid/os/Handler;
    .registers 2

    if-nez p0, :cond_c

    .line 204
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p0

    .line 205
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    move-object p0, v0

    :cond_c
    return-object p0
.end method

.method private static determineMainThreadEventHandler(Landroid/os/Handler;)Landroid/os/Handler;
    .registers 3

    .line 198
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    .line 199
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

.method private handleRemoteException(Landroid/os/RemoteException;)V
    .registers 4

    const-string v0, "NaVI.L"

    const-string v1, "RemoteException"

    .line 282
    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 283
    invoke-virtual {p0}, Lcom/hozonauto/maplibs/navi/Navi;->disconnect()V

    return-void
.end method

.method private startNaviService()V
    .registers 7

    .line 144
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 145
    iget-object v1, p0, Lcom/hozonauto/maplibs/navi/Navi;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.hozonauto.map"

    .line 146
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v3, "NaVI.L"

    if-eqz v1, :cond_1e

    .line 148
    invoke-virtual {v0, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "startNaviService com.hozonauto.map"

    .line 149
    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_23

    :cond_1e
    const-string v1, "com.hozonauto.launcher"

    .line 151
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    :goto_23
    const-string v1, "com.hozoauto.map.remote"

    .line 153
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 155
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "startNaviService mConnectionRetryCount="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/hozonauto/maplibs/navi/Navi;->mConnectionRetryCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    iget-object v1, p0, Lcom/hozonauto/maplibs/navi/Navi;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/hozonauto/maplibs/navi/Navi;->mServiceConnectionListener:Landroid/content/ServiceConnection;

    const/4 v4, 0x1

    invoke-virtual {v1, v0, v2, v4}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v0

    if-nez v0, :cond_6c

    .line 158
    iget v0, p0, Lcom/hozonauto/maplibs/navi/Navi;->mConnectionRetryCount:I

    add-int/2addr v0, v4

    iput v0, p0, Lcom/hozonauto/maplibs/navi/Navi;->mConnectionRetryCount:I

    int-to-long v0, v0

    const-wide/16 v4, 0x14

    cmp-long v0, v0, v4

    if-lez v0, :cond_62

    const-string v0, "cannot bind to navi service after max retry"

    .line 160
    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/Navi;->mMainThreadEventHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/hozonauto/maplibs/navi/Navi;->mConnectionRetryFailedRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_6f

    .line 163
    :cond_62
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/Navi;->mEventHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/hozonauto/maplibs/navi/Navi;->mConnectionRetryRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_6f

    :cond_6c
    const/4 v0, 0x0

    .line 166
    iput v0, p0, Lcom/hozonauto/maplibs/navi/Navi;->mConnectionRetryCount:I

    :goto_6f
    return-void
.end method

.method private tearDownCarManagersLocked()V
    .registers 3

    .line 188
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/Navi;->mServiceMap:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 189
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 190
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/maplibs/navi/NavManagerBase;

    .line 191
    invoke-virtual {v1}, Lcom/hozonauto/maplibs/navi/NavManagerBase;->onCarDisconnected()V

    goto :goto_a

    .line 194
    :cond_1a
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/Navi;->mServiceMap:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    return-void
.end method


# virtual methods
.method public connect()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 132
    monitor-enter p0

    .line 133
    :try_start_1
    iget v0, p0, Lcom/hozonauto/maplibs/navi/Navi;->mConnectionState:I

    if-eqz v0, :cond_d

    const-string v0, "NaVI.L"

    const-string v1, "connect error: already connected or connecting"

    .line 134
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_13

    :cond_d
    const/4 v0, 0x1

    .line 136
    iput v0, p0, Lcom/hozonauto/maplibs/navi/Navi;->mConnectionState:I

    .line 137
    invoke-direct {p0}, Lcom/hozonauto/maplibs/navi/Navi;->startNaviService()V

    .line 139
    :goto_13
    monitor-exit p0

    return-void

    :catchall_15
    move-exception v0

    monitor-exit p0
    :try_end_17
    .catchall {:try_start_1 .. :try_end_17} :catchall_15

    throw v0
.end method

.method public disconnect()V
    .registers 3

    .line 172
    monitor-enter p0

    .line 173
    :try_start_1
    iget v0, p0, Lcom/hozonauto/maplibs/navi/Navi;->mConnectionState:I

    if-eqz v0, :cond_2d

    .line 174
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/Navi;->mEventHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/hozonauto/maplibs/navi/Navi;->mConnectionRetryRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 175
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/Navi;->mMainThreadEventHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/hozonauto/maplibs/navi/Navi;->mConnectionRetryFailedRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 176
    iput v0, p0, Lcom/hozonauto/maplibs/navi/Navi;->mConnectionState:I

    .line 177
    iput v0, p0, Lcom/hozonauto/maplibs/navi/Navi;->mConnectionRetryCount:I

    .line 178
    invoke-direct {p0}, Lcom/hozonauto/maplibs/navi/Navi;->tearDownCarManagersLocked()V

    const/4 v0, 0x0

    .line 179
    iput-object v0, p0, Lcom/hozonauto/maplibs/navi/Navi;->mService:Lcom/hozonauto/maplibs/INavi;

    .line 180
    iget-boolean v0, p0, Lcom/hozonauto/maplibs/navi/Navi;->mOwnsService:Z

    if-eqz v0, :cond_2d

    iget-boolean v0, p0, Lcom/hozonauto/maplibs/navi/Navi;->mServiceDied:Z

    if-nez v0, :cond_2d

    .line 181
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/Navi;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/hozonauto/maplibs/navi/Navi;->mServiceConnectionListener:Landroid/content/ServiceConnection;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 184
    :cond_2d
    monitor-exit p0

    return-void

    :catchall_2f
    move-exception v0

    monitor-exit p0
    :try_end_31
    .catchall {:try_start_1 .. :try_end_31} :catchall_2f

    throw v0
.end method

.method public getNavManager(Ljava/lang/String;)Ljava/lang/Object;
    .registers 7

    .line 239
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "====== getNavManager !!!!!! ======, serviceName ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NaVI.L"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 240
    monitor-enter p0

    .line 241
    :try_start_17
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/Navi;->mServiceMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/maplibs/navi/NavManagerBase;
    :try_end_1f
    .catchall {:try_start_17 .. :try_end_1f} :catchall_73

    if-nez v0, :cond_71

    .line 244
    :try_start_21
    invoke-direct {p0, p1}, Lcom/hozonauto/maplibs/navi/Navi;->createCarManager(Ljava/lang/String;)Lcom/hozonauto/maplibs/navi/NavManagerBase;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_40

    const-string v2, "NaVI.L"

    .line 246
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getNavManager could not create manager for service:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3e
    .catch Landroid/os/RemoteException; {:try_start_21 .. :try_end_3e} :catch_6d
    .catchall {:try_start_21 .. :try_end_3e} :catchall_73

    .line 247
    :try_start_3e
    monitor-exit p0
    :try_end_3f
    .catchall {:try_start_3e .. :try_end_3f} :catchall_73

    return-object v1

    .line 249
    :cond_40
    :try_start_40
    iget-object v2, p0, Lcom/hozonauto/maplibs/navi/Navi;->mServiceMap:Ljava/util/HashMap;

    invoke-virtual {v2, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 250
    iget-object v2, p0, Lcom/hozonauto/maplibs/navi/Navi;->mService:Lcom/hozonauto/maplibs/INavi;

    if-eqz v2, :cond_71

    .line 251
    iget-object v2, p0, Lcom/hozonauto/maplibs/navi/Navi;->mService:Lcom/hozonauto/maplibs/INavi;

    invoke-interface {v2, p1}, Lcom/hozonauto/maplibs/INavi;->getNaviService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v2

    if-nez v2, :cond_69

    const-string v2, "NaVI.L"

    .line 253
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getNavManager could not get binder for service:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_67
    .catch Landroid/os/RemoteException; {:try_start_40 .. :try_end_67} :catch_6d
    .catchall {:try_start_40 .. :try_end_67} :catchall_73

    .line 254
    :try_start_67
    monitor-exit p0
    :try_end_68
    .catchall {:try_start_67 .. :try_end_68} :catchall_73

    return-object v1

    .line 256
    :cond_69
    :try_start_69
    invoke-virtual {v0, v2}, Lcom/hozonauto/maplibs/navi/NavManagerBase;->init(Landroid/os/IBinder;)V
    :try_end_6c
    .catch Landroid/os/RemoteException; {:try_start_69 .. :try_end_6c} :catch_6d
    .catchall {:try_start_69 .. :try_end_6c} :catchall_73

    goto :goto_71

    :catch_6d
    move-exception p1

    .line 259
    :try_start_6e
    invoke-direct {p0, p1}, Lcom/hozonauto/maplibs/navi/Navi;->handleRemoteException(Landroid/os/RemoteException;)V

    .line 262
    :cond_71
    :goto_71
    monitor-exit p0

    return-object v0

    :catchall_73
    move-exception p1

    .line 263
    monitor-exit p0
    :try_end_75
    .catchall {:try_start_6e .. :try_end_75} :catchall_73

    throw p1
.end method

.method public isConnected()Z
    .registers 2

    .line 212
    monitor-enter p0

    .line 213
    :try_start_1
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/Navi;->mService:Lcom/hozonauto/maplibs/INavi;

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

    .line 214
    monitor-exit p0
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_a

    throw v0
.end method

.method public isConnecting()Z
    .registers 3

    .line 218
    monitor-enter p0

    .line 219
    :try_start_1
    iget v0, p0, Lcom/hozonauto/maplibs/navi/Navi;->mConnectionState:I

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

    .line 220
    monitor-exit p0
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_a

    throw v0
.end method

.method public resetState()V
    .registers 2

    .line 224
    monitor-enter p0

    const/4 v0, 0x0

    .line 225
    :try_start_2
    iput v0, p0, Lcom/hozonauto/maplibs/navi/Navi;->mConnectionState:I

    .line 226
    monitor-exit p0

    return-void

    :catchall_6
    move-exception v0

    monitor-exit p0
    :try_end_8
    .catchall {:try_start_2 .. :try_end_8} :catchall_6

    throw v0
.end method
