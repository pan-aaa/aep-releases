.class final Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;
.super Ljava/lang/Object;
.source "FollowDiagnostics.java"


# static fields
.field static final CHANGED:I = 0xa

.field static final CONFIRMING:I = 0xb

.field private static final COUNTS:[J

.field static final DETACHED:I = 0x10

.field private static final DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

.field static final HOST:I = 0x12

.field static final IDENTITY:I = 0x8

.field private static final LAST:[J

.field static final LIMIT:I = 0x3

.field static final MANUAL:I = 0x11

.field static final MULTI_PLAYING:I = 0x5

.field static final MULTI_TOKEN:I = 0x6

.field static final NOT_JOINED:I = 0x7

.field static final NO_PLAYING:I = 0x4

.field static final OEM_BOUND:I = 0xd

.field static final OEM_CONFLICT:I = 0xe

.field static final OEM_DIRECT:I = 0x13

.field static final OEM_INFO_ACCEPTED:I = 0x17

.field static final OEM_INFO_TIMEOUT:I = 0x16

.field static final OEM_INFO_WAIT:I = 0x15

.field static final OEM_PENDING:I = 0x14

.field static final OEM_SNAPSHOT_ACCEPTED:I = 0x19

.field static final OEM_SNAPSHOT_FAILED:I = 0x1a

.field static final OEM_SNAPSHOT_REQUEST:I = 0x18

.field static final OEM_SNAPSHOT_STALE:I = 0x1c

.field static final OEM_SNAPSHOT_TIMEOUT:I = 0x1b

.field static final OK:I = 0x0

.field static final PERMISSION:I = 0x1

.field static final PUBLIC_BOUND:I = 0xc

.field private static final QUEUE:Ljava/util/concurrent/ThreadPoolExecutor;

.field static final STALE:I = 0xf

.field static final STATE_MISSING:I = 0x9

.field static final UNREADABLE:I = 0x2


# direct methods
.method static constructor <clinit>()V
    .registers 10

    .line 19
    const/16 v0, 0x1d

    new-array v1, v0, [J

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->COUNTS:[J

    new-array v0, v0, [J

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->LAST:[J

    .line 20
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 21
    new-instance v1, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/ArrayBlockingQueue;

    const/16 v0, 0x10

    invoke-direct {v7, v0}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    new-instance v8, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$1;

    invoke-direct {v8}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$1;-><init>()V

    new-instance v9, Ljava/util/concurrent/ThreadPoolExecutor$AbortPolicy;

    invoke-direct {v9}, Ljava/util/concurrent/ThreadPoolExecutor$AbortPolicy;-><init>()V

    const/4 v2, 0x1

    const/4 v3, 0x1

    const-wide/16 v4, 0x1e

    invoke-direct/range {v1 .. v9}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;Ljava/util/concurrent/RejectedExecutionHandler;)V

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->QUEUE:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 25
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->QUEUE:Ljava/util/concurrent/ThreadPoolExecutor;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/util/concurrent/atomic/AtomicLong;
    .registers 1

    .line 12
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    return-object v0
.end method

.method static declared-synchronized record(IIIII)V
    .registers 20

    const-class v13, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;

    monitor-enter v13

    .line 28
    if-ltz p0, :cond_6b

    :try_start_5
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->COUNTS:[J

    array-length v0, v0

    if-lt p0, v0, :cond_b

    goto :goto_6b

    .line 29
    :cond_b
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->COUNTS:[J

    aget-wide v0, v0, p0

    const-wide v4, 0x7fffffffffffffffL

    cmp-long v2, v0, v4

    if-nez v2, :cond_19

    goto :goto_1c

    :cond_19
    const-wide/16 v4, 0x1

    add-long/2addr v0, v4

    :goto_1c
    move-wide v9, v0

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->COUNTS:[J

    aput-wide v9, v0, p0

    .line 30
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->LAST:[J

    aget-wide v4, v0, p0

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-eqz v0, :cond_3d

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->LAST:[J

    aget-wide v4, v0, p0
    :try_end_33
    .catchall {:try_start_5 .. :try_end_33} :catchall_68

    sub-long v4, v1, v4

    const-wide/16 v6, 0x1388

    cmp-long v0, v4, v6

    if-gez v0, :cond_3d

    monitor-exit v13

    return-void

    :cond_3d
    :try_start_3d
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->LAST:[J

    aput-wide v1, v0, p0

    .line 31
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v8

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v11
    :try_end_4b
    .catchall {:try_start_3d .. :try_end_4b} :catchall_68

    .line 32
    :try_start_4b
    sget-object v14, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->QUEUE:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;

    move v3, p0

    move/from16 v4, p1

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    invoke-direct/range {v0 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;-><init>(JIIIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JJ)V

    invoke-virtual {v14, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_5e
    .catch Ljava/lang/RuntimeException; {:try_start_4b .. :try_end_5e} :catch_5f
    .catchall {:try_start_4b .. :try_end_5e} :catchall_68

    goto :goto_65

    .line 37
    :catch_5f
    move-exception v0

    :try_start_60
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_65
    .catchall {:try_start_60 .. :try_end_65} :catchall_68

    :goto_65
    nop

    .line 38
    monitor-exit v13

    return-void

    .line 27
    :catchall_68
    move-exception v0

    :try_start_69
    monitor-exit v13
    :try_end_6a
    .catchall {:try_start_69 .. :try_end_6a} :catchall_68

    throw v0

    .line 28
    :cond_6b
    :goto_6b
    monitor-exit v13

    return-void
.end method
