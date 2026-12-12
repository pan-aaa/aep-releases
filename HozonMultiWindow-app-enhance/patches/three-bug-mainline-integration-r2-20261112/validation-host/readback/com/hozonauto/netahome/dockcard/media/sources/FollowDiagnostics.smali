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

.method private static enqueue(IIIIIIIIIJLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V
    .registers 37

    .line 43
    move/from16 v3, p0

    if-ltz v3, :cond_8c

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->COUNTS:[J

    array-length v0, v0

    if-lt v3, v0, :cond_b

    goto/16 :goto_8c

    .line 44
    :cond_b
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->COUNTS:[J

    aget-wide v0, v0, v3

    const-wide v4, 0x7fffffffffffffffL

    cmp-long v2, v0, v4

    if-nez v2, :cond_19

    goto :goto_1c

    :cond_19
    const-wide/16 v4, 0x1

    add-long/2addr v0, v4

    :goto_1c
    move-wide v12, v0

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->COUNTS:[J

    aput-wide v12, v0, v3

    .line 45
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->LAST:[J

    aget-wide v4, v2, v3

    const-wide/16 v6, 0x0

    cmp-long v2, v4, v6

    if-eqz v2, :cond_3c

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->LAST:[J

    aget-wide v4, v2, v3

    sub-long v4, v0, v4

    const-wide/16 v6, 0x1388

    cmp-long v2, v4, v6

    if-gez v2, :cond_3c

    return-void

    :cond_3c
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->LAST:[J

    aput-wide v0, v2, v3

    .line 46
    if-eqz p5, :cond_49

    cmp-long v2, p12, v0

    if-gtz v2, :cond_49

    move/from16 v16, p5

    goto :goto_4c

    :cond_49
    const/4 v2, 0x0

    move/from16 v16, v2

    .line 47
    :goto_4c
    if-nez v16, :cond_53

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v2

    goto :goto_55

    :cond_53
    move-object/from16 v2, p11

    .line 48
    :goto_55
    iget-wide v8, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    iget-wide v10, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    .line 49
    if-nez v16, :cond_5d

    move-wide v1, v0

    goto :goto_5f

    :cond_5d
    move-wide/from16 v1, p12

    :goto_5f
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v14

    .line 50
    :try_start_65
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->QUEUE:Ljava/util/concurrent/ThreadPoolExecutor;

    move-object v4, v0

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    move/from16 v17, p6

    move/from16 v18, p7

    move/from16 v19, p8

    move-wide/from16 v20, p9

    move-object/from16 v22, v4

    move/from16 v4, p1

    invoke-direct/range {v0 .. v21}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;-><init>(JIIIIIJJJJIIIIJ)V

    move-object/from16 v4, v22

    invoke-virtual {v4, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_84
    .catch Ljava/lang/RuntimeException; {:try_start_65 .. :try_end_84} :catch_85

    .line 57
    goto :goto_8b

    :catch_85
    move-exception v0

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 58
    :goto_8b
    return-void

    .line 43
    :cond_8c
    :goto_8c
    return-void
.end method

.method static declared-synchronized missing(IIIIIIJLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V
    .registers 26

    move/from16 v3, p1

    move/from16 v0, p2

    move/from16 v7, p4

    const-class v14, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;

    monitor-enter v14

    .line 34
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_10

    const/4 v4, 0x2

    if-ne v0, v4, :cond_2f

    :cond_10
    if-gtz p3, :cond_2f

    if-lt p0, v2, :cond_2f

    const/16 v4, 0x40

    if-gt p0, v4, :cond_2f

    if-ltz v7, :cond_2f

    if-ge v7, p0, :cond_2f

    if-ltz v3, :cond_2f

    if-gt v3, v7, :cond_2f

    if-ltz p5, :cond_2f

    const-wide/16 v4, 0x0

    cmp-long v6, p6, v4

    if-ltz v6, :cond_2f

    if-eqz p8, :cond_2f

    cmp-long v4, p9, v4

    if-ltz v4, :cond_2f

    goto :goto_30

    :cond_2f
    move v2, v1

    .line 37
    :goto_30
    if-eqz v2, :cond_34

    move v5, v0

    goto :goto_35

    :cond_34
    move v5, v1

    :goto_35
    const/16 v0, 0x9

    const/4 v1, 0x0

    const/4 v4, 0x0

    move v2, p0

    move/from16 v6, p3

    move/from16 v8, p5

    move-wide/from16 v9, p6

    move-object/from16 v11, p8

    move-wide/from16 v12, p9

    :try_start_44
    invoke-static/range {v0 .. v13}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->enqueue(IIIIIIIIIJLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V
    :try_end_47
    .catchall {:try_start_44 .. :try_end_47} :catchall_48

    .line 38
    :goto_47
    goto :goto_4f

    :catchall_48
    move-exception v0

    :try_start_49
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_4e
    .catchall {:try_start_49 .. :try_end_4e} :catchall_51

    goto :goto_47

    .line 39
    :goto_4f
    monitor-exit v14

    return-void

    .line 33
    :catchall_51
    move-exception v0

    move-object p0, v0

    :try_start_53
    monitor-exit v14
    :try_end_54
    .catchall {:try_start_53 .. :try_end_54} :catchall_51

    throw p0
.end method

.method static declared-synchronized record(IIIII)V
    .registers 21

    const-class v1, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;

    monitor-enter v1

    .line 28
    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, -0x1

    const/4 v10, -0x1

    const-wide/16 v11, -0x1

    move/from16 v2, p0

    move/from16 v3, p1

    move/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    :try_start_16
    invoke-static/range {v2 .. v15}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->enqueue(IIIIIIIIIJLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V
    :try_end_19
    .catchall {:try_start_16 .. :try_end_19} :catchall_1b

    .line 29
    monitor-exit v1

    return-void

    .line 27
    :catchall_1b
    move-exception v0

    :try_start_1c
    monitor-exit v1
    :try_end_1d
    .catchall {:try_start_1c .. :try_end_1d} :catchall_1b

    throw v0
.end method
