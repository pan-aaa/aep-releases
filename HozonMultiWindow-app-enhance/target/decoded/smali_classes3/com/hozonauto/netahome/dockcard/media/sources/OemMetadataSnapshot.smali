.class final Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;
.super Ljava/lang/Object;
.source "OemMetadataSnapshot.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;,
        Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;,
        Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;
    }
.end annotation


# static fields
.field private static final DEADLINE_MS:J = 0xbb8L

.field private static final LOCK:Ljava/lang/Object;

.field private static final MAIN:Landroid/os/Handler;

.field private static final NATIVE_DELIVERY:Ljava/lang/Runnable;

.field private static final RESULT_DELIVERY:Ljava/lang/Runnable;

.field private static final REVISIONS:[Ljava/lang/Object;

.field private static final WORKER:Ljava/util/concurrent/ThreadPoolExecutor;

.field private static active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

.field private static nativePosted:Z

.field private static pendingNative:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

.field private static pendingResult:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;

.field private static replayCallback:Ljava/lang/Object;

.field private static replayValue:Ljava/lang/Object;

.field private static resultPosted:Z


# direct methods
.method static constructor <clinit>()V
    .registers 10

    .line 19
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->MAIN:Landroid/os/Handler;

    .line 20
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->LOCK:Ljava/lang/Object;

    .line 21
    const/16 v0, 0xb

    new-array v0, v0, [Ljava/lang/Object;

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->REVISIONS:[Ljava/lang/Object;

    .line 28
    new-instance v1, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/ArrayBlockingQueue;

    const/4 v0, 0x1

    invoke-direct {v7, v0}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    new-instance v8, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$1;

    invoke-direct {v8}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$1;-><init>()V

    new-instance v9, Ljava/util/concurrent/ThreadPoolExecutor$AbortPolicy;

    invoke-direct {v9}, Ljava/util/concurrent/ThreadPoolExecutor$AbortPolicy;-><init>()V

    const/4 v2, 0x1

    const/4 v3, 0x1

    const-wide/16 v4, 0x1e

    invoke-direct/range {v1 .. v9}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;Ljava/util/concurrent/RejectedExecutionHandler;)V

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->WORKER:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 34
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->WORKER:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    .line 35
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$2;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$2;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->RESULT_DELIVERY:Ljava/lang/Runnable;

    .line 42
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$3;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$3;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->NATIVE_DELIVERY:Ljava/lang/Runnable;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/Object;
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$100()Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingResult:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;

    return-object v0
.end method

.method static synthetic access$1000()[Ljava/lang/Object;
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->REVISIONS:[Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$102(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;)Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;
    .registers 1

    .line 17
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingResult:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;

    return-object p0
.end method

.method static synthetic access$1100(Ljava/lang/Object;)I
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 17
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->source(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method static synthetic access$1200(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 2

    .line 17
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->invokeCallback(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$200()Z
    .registers 1

    .line 17
    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->resultPosted:Z

    return v0
.end method

.method static synthetic access$202(Z)Z
    .registers 1

    .line 17
    sput-boolean p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->resultPosted:Z

    return p0
.end method

.method static synthetic access$300()Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    return-object v0
.end method

.method static synthetic access$302(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;)Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;
    .registers 1

    .line 17
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    return-object p0
.end method

.method static synthetic access$402(Z)Z
    .registers 1

    .line 17
    sput-boolean p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->nativePosted:Z

    return p0
.end method

.method static synthetic access$500(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;)V
    .registers 1

    .line 17
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->deliverNative(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;)V

    return-void
.end method

.method static synthetic access$600()Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    return-object v0
.end method

.method static synthetic access$602(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;)Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;
    .registers 1

    .line 17
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    return-object p0
.end method

.method static synthetic access$700()Ljava/util/concurrent/ThreadPoolExecutor;
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->WORKER:Ljava/util/concurrent/ThreadPoolExecutor;

    return-object v0
.end method

.method static synthetic access$800()Ljava/lang/Runnable;
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->RESULT_DELIVERY:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic access$900()Landroid/os/Handler;
    .registers 1

    .line 17
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static cancel()V
    .registers 3

    .line 89
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 90
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 91
    :try_start_6
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    if-eqz v1, :cond_18

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->expired:Z

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->MAIN:Landroid/os/Handler;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 92
    :cond_18
    const/4 v1, 0x0

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->WORKER:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v2}, Ljava/util/concurrent/ThreadPoolExecutor;->getQueue()Ljava/util/concurrent/BlockingQueue;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/concurrent/BlockingQueue;->clear()V

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingResult:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;

    .line 93
    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    const/4 v1, 0x0

    sput-boolean v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->resultPosted:Z

    sput-boolean v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->nativePosted:Z

    .line 94
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->MAIN:Landroid/os/Handler;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->RESULT_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->MAIN:Landroid/os/Handler;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->NATIVE_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 95
    monitor-exit v0

    .line 96
    return-void

    .line 95
    :catchall_3d
    move-exception v1

    monitor-exit v0
    :try_end_3f
    .catchall {:try_start_6 .. :try_end_3f} :catchall_3d

    throw v1
.end method

.method private static deliverNative(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;)V
    .registers 5

    .line 78
    if-eqz p0, :cond_5f

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_5f

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->allowOemMetadata(I)Z

    move-result v0

    if-nez v0, :cond_13

    goto :goto_5f

    .line 79
    :cond_13
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->at:J

    sub-long/2addr v0, v2

    .line 80
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-ltz v2, :cond_5e

    const-wide/16 v2, 0xbb8

    cmp-long v0, v0, v2

    if-lez v0, :cond_27

    goto :goto_5e

    .line 81
    :cond_27
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_2a
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->REVISIONS:[Ljava/lang/Object;

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    aget-object v1, v1, v2

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->revision:Ljava/lang/Object;

    if-eq v1, v2, :cond_36

    monitor-exit v0

    return-void

    :cond_36
    monitor-exit v0
    :try_end_37
    .catchall {:try_start_2a .. :try_end_37} :catchall_5b

    .line 82
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->callback:Ljava/lang/Object;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->value:Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->invokeCallback(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_42

    return-void

    .line 83
    :cond_42
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 84
    :try_start_45
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->REVISIONS:[Ljava/lang/Object;

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    aget-object v0, v0, v2

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->revision:Ljava/lang/Object;

    if-eq v0, v2, :cond_51

    monitor-exit v1

    return-void

    .line 85
    :cond_51
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->pause:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->acceptNativeMetadataPause(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)V

    .line 86
    monitor-exit v1

    .line 87
    return-void

    .line 86
    :catchall_58
    move-exception p0

    monitor-exit v1
    :try_end_5a
    .catchall {:try_start_45 .. :try_end_5a} :catchall_58

    throw p0

    .line 81
    :catchall_5b
    move-exception p0

    :try_start_5c
    monitor-exit v0
    :try_end_5d
    .catchall {:try_start_5c .. :try_end_5d} :catchall_5b

    throw p0

    .line 80
    :cond_5e
    :goto_5e
    return-void

    .line 78
    :cond_5f
    :goto_5f
    return-void
.end method

.method static dispatchNative(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 12

    .line 55
    const/4 v1, 0x0

    if-nez p1, :cond_4

    return v1

    .line 56
    :cond_4
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    const/4 v3, 0x1

    if-ne v0, v2, :cond_11

    move v0, v3

    goto :goto_12

    :cond_11
    move v0, v1

    .line 57
    :goto_12
    if-eqz v0, :cond_1d

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayCallback:Ljava/lang/Object;

    if-ne v2, p0, :cond_1d

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayValue:Ljava/lang/Object;

    if-ne v2, p1, :cond_1d

    return v1

    .line 59
    :cond_1d
    :try_start_1d
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->source(Ljava/lang/Object;)I

    move-result v7
    :try_end_21
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1d .. :try_end_21} :catch_66
    .catch Ljava/lang/RuntimeException; {:try_start_1d .. :try_end_21} :catch_64

    .line 60
    nop

    .line 61
    invoke-static {v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->isOem(I)Z

    move-result v2

    if-nez v2, :cond_29

    return v1

    .line 63
    :cond_29
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->LOCK:Ljava/lang/Object;

    monitor-enter v2

    .line 64
    :try_start_2c
    new-instance v9, Ljava/lang/Object;

    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->REVISIONS:[Ljava/lang/Object;

    aput-object v9, v1, v7

    .line 65
    invoke-static {v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->allowOemMetadata(I)Z

    move-result v1

    if-nez v1, :cond_3d

    monitor-exit v2

    return v3

    .line 66
    :cond_3d
    new-instance v4, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v8

    move-object v5, p0

    move-object v6, p1

    invoke-direct/range {v4 .. v9}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/Object;)V

    .line 67
    if-nez v0, :cond_5b

    .line 68
    sput-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    .line 69
    sget-boolean p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->nativePosted:Z

    if-nez p0, :cond_59

    sput-boolean v3, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->nativePosted:Z

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->MAIN:Landroid/os/Handler;

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->NATIVE_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 70
    :cond_59
    monitor-exit v2

    return v3

    .line 72
    :cond_5b
    monitor-exit v2
    :try_end_5c
    .catchall {:try_start_2c .. :try_end_5c} :catchall_60

    .line 74
    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->deliverNative(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;)V

    .line 75
    return v3

    .line 72
    :catchall_60
    move-exception v0

    move-object p0, v0

    :try_start_62
    monitor-exit v2
    :try_end_63
    .catchall {:try_start_62 .. :try_end_63} :catchall_60

    throw p0

    .line 60
    :catch_64
    move-exception v0

    goto :goto_67

    :catch_66
    move-exception v0

    :goto_67
    return v1
.end method

.method private static invokeCallback(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 9

    .line 120
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 122
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_5
    const-string v2, "of.mediaserver.hz.HzMediaInfo"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 123
    const-string v3, "of.mediaserver.hz.IAudioSourceInfoCallbackInterface"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "onMediaInfoChanged"

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Class;

    aput-object v2, v6, v0

    invoke-virtual {v3, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 124
    sput-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayValue:Ljava/lang/Object;

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayCallback:Ljava/lang/Object;

    .line 125
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v2, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_27
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_5 .. :try_end_27} :catch_31
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_27} :catch_2f
    .catchall {:try_start_5 .. :try_end_27} :catchall_2d

    .line 126
    nop

    .line 130
    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayValue:Ljava/lang/Object;

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayCallback:Ljava/lang/Object;

    .line 126
    return v5

    .line 130
    :catchall_2d
    move-exception p0

    goto :goto_43

    .line 127
    :catch_2f
    move-exception p0

    goto :goto_32

    :catch_31
    move-exception p0

    .line 128
    :goto_32
    :try_start_32
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    const/16 p1, 0x1a

    invoke-static {p1, p0, v0, v0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V
    :try_end_3d
    .catchall {:try_start_32 .. :try_end_3d} :catchall_2d

    .line 129
    nop

    .line 130
    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayValue:Ljava/lang/Object;

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayCallback:Ljava/lang/Object;

    .line 129
    return v0

    .line 130
    :goto_43
    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayValue:Ljava/lang/Object;

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->replayCallback:Ljava/lang/Object;

    throw p0
.end method

.method static request(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Ljava/lang/Object;Landroid/view/View;Ljava/lang/Object;)V
    .registers 16

    .line 99
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 100
    invoke-static/range {p0 .. p5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->snapshotCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Ljava/lang/Object;Landroid/view/View;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    return-void

    .line 102
    :cond_a
    const/16 v8, 0x1a

    const/4 v9, 0x0

    :try_start_d
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;
    :try_end_f
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_d .. :try_end_f} :catch_78
    .catch Ljava/lang/RuntimeException; {:try_start_d .. :try_end_f} :catch_76

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    :try_start_15
    invoke-direct/range {v1 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Ljava/lang/Object;Landroid/view/View;Ljava/lang/Object;)V
    :try_end_18
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_15 .. :try_end_18} :catch_73
    .catch Ljava/lang/RuntimeException; {:try_start_15 .. :try_end_18} :catch_71

    .line 105
    nop

    .line 106
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->LOCK:Ljava/lang/Object;

    monitor-enter p1

    .line 107
    :try_start_1c
    sget-object p2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    const/4 p3, 0x1

    if-eqz p2, :cond_2e

    sget-object p2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    iput-boolean p3, p2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->expired:Z

    sget-object p2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->MAIN:Landroid/os/Handler;

    sget-object p4, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    iget-object p4, p4, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->timeout:Ljava/lang/Runnable;

    invoke-virtual {p2, p4}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 108
    :cond_2e
    sget-object p2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->WORKER:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {p2}, Ljava/util/concurrent/ThreadPoolExecutor;->getQueue()Ljava/util/concurrent/BlockingQueue;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/concurrent/BlockingQueue;->clear()V

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    .line 109
    sget-object p2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->REVISIONS:[Ljava/lang/Object;

    iget p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    aget-object p2, p2, p4

    iput-object p2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->revision:Ljava/lang/Object;

    .line 110
    sget-object p2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->MAIN:Landroid/os/Handler;

    iget-object p4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->timeout:Ljava/lang/Runnable;

    const-wide/16 v2, 0xbb8

    invoke-virtual {p2, p4, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_4a
    .catchall {:try_start_1c .. :try_end_4a} :catchall_6d

    .line 111
    :try_start_4a
    sget-object p2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->WORKER:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {p2, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_4f
    .catch Ljava/lang/RuntimeException; {:try_start_4a .. :try_end_4f} :catch_59
    .catchall {:try_start_4a .. :try_end_4f} :catchall_6d

    .line 115
    nop

    .line 116
    :try_start_50
    monitor-exit p1
    :try_end_51
    .catchall {:try_start_50 .. :try_end_51} :catchall_6d

    .line 117
    const/16 p1, 0x18

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {p1, p0, v9, v9, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    .line 118
    return-void

    .line 112
    :catch_59
    move-exception v0

    .line 113
    :try_start_5a
    iput-boolean p3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->expired:Z

    const/4 p2, 0x0

    sput-object p2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->active:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    sget-object p2, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->MAIN:Landroid/os/Handler;

    iget-object p3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->timeout:Ljava/lang/Runnable;

    invoke-virtual {p2, p3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 114
    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v8, p0, v9, v9, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    monitor-exit p1

    return-void

    .line 116
    :catchall_6d
    move-exception v0

    move-object p0, v0

    monitor-exit p1
    :try_end_70
    .catchall {:try_start_5a .. :try_end_70} :catchall_6d

    throw p0

    .line 103
    :catch_71
    move-exception v0

    goto :goto_74

    :catch_73
    move-exception v0

    :goto_74
    move-object p0, v2

    goto :goto_79

    :catch_76
    move-exception v0

    goto :goto_79

    :catch_78
    move-exception v0

    .line 104
    :goto_79
    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v8, p0, v9, v9, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    return-void
.end method

.method private static source(Ljava/lang/Object;)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 51
    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Class;

    new-array v0, v0, [Ljava/lang/Object;

    const-string v2, "getSourceType"

    invoke-static {p0, v2, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method
