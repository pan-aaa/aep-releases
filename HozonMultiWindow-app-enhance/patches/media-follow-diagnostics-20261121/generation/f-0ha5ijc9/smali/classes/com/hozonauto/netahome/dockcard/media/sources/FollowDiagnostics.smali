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

.field private static final IDENTITY_COUNTS:[J

.field private static final IDENTITY_LAST:[J

.field private static final INTENT_CONNECTION:[J

.field private static final INTENT_COUNTS:[J

.field private static final INTENT_LAST:[J

.field private static final INTENT_NEXT:[I

.field private static final INTENT_SELECTION:[J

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

.field static final ROUTE_ARBITRATION:I = 0x4

.field static final ROUTE_COMMIT:I = 0x5

.field private static final ROUTE_COUNTS:[J

.field static final ROUTE_DELIVERY:I = 0x3

.field static final ROUTE_HOLDER_GATE:I = 0xc

.field static final ROUTE_IN:I = 0x1

.field static final ROUTE_INFO_GATE:I = 0xb

.field private static final ROUTE_LAST:[J

.field static final ROUTE_META_DELIVERY:I = 0x9

.field static final ROUTE_META_IN:I = 0x8

.field static final ROUTE_META_REPLAY:I = 0xa

.field static final ROUTE_NOT_JOINED:I = 0x6

.field static final ROUTE_PENDING:I = 0x2

.field static final ROUTE_PUBLIC:I = 0x7

.field static final ROUTE_SNAPSHOT:I = 0xd

.field static final STALE:I = 0xf

.field static final STATE_MISSING:I = 0x9

.field static final UNREADABLE:I = 0x2

.field private static delegateCount:J

.field private static delegateLastAt:J

.field private static delegateLastCard:J

.field private static delegateLastConfirmation:I

.field private static delegateLastConnection:J

.field private static delegateLastResult:I

.field private static delegateLastSelection:J

.field private static delegateSequence:J

.field private static delegateSuppressed:J

.field private static intentSuppressed:J

.field private static intentWindow:J

.field private static intentWindowRows:I

.field private static routeSequence:J

.field private static routeSuppressed:J

.field private static routeWindow:J

.field private static routeWindowRows:I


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
    const/4 v0, 0x7

    new-array v1, v0, [J

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->IDENTITY_COUNTS:[J

    new-array v0, v0, [J

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->IDENTITY_LAST:[J

    .line 21
    const/16 v0, 0x700

    new-array v1, v0, [J

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->ROUTE_COUNTS:[J

    new-array v0, v0, [J

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->ROUTE_LAST:[J

    .line 28
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 29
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

    .line 33
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->QUEUE:Ljava/util/concurrent/ThreadPoolExecutor;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    .line 122
    const/4 v0, -0x1

    sput v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->delegateLastResult:I

    sput v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->delegateLastConfirmation:I

    .line 123
    const-wide/16 v0, -0x1

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->delegateLastSelection:J

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->delegateLastConnection:J

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->delegateLastCard:J

    .line 146
    const/16 v0, 0x50

    new-array v1, v0, [J

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->INTENT_COUNTS:[J

    new-array v1, v0, [J

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->INTENT_LAST:[J

    .line 147
    new-array v1, v0, [J

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->INTENT_SELECTION:[J

    new-array v1, v0, [J

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->INTENT_CONNECTION:[J

    .line 148
    new-array v0, v0, [I

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->INTENT_NEXT:[I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/util/concurrent/atomic/AtomicLong;
    .registers 1

    .line 12
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    return-object v0
.end method

.method private static append(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 184
    :try_start_0
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->QUEUE:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$3;

    invoke-direct {v1, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$3;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_a
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_a} :catch_b

    .line 187
    goto :goto_11

    :catch_b
    move-exception p0

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 188
    :goto_11
    return-void
.end method

.method static chainTask(IJLjava/lang/Runnable;)V
    .registers 6

    .line 173
    :try_start_0
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->QUEUE:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;

    invoke-direct {v1, p3, p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;-><init>(Ljava/lang/Runnable;IJ)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    .line 175
    goto :goto_15

    :catchall_b
    move-exception p3

    sget-object p3, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    const/4 p3, 0x1

    invoke-static {p0, p1, p2, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->loss(IJI)V

    .line 176
    :goto_15
    return-void
.end method

.method static chainWrite(IJLjava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 178
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string v0, " queue_drop="

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    invoke-virtual {p4, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    .line 179
    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x400

    if-le v0, v1, :cond_2f

    sget-object p3, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    const/4 p3, 0x3

    invoke-static {p0, p1, p2, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->loss(IJI)V

    return-void

    .line 180
    :cond_2f
    invoke-static {p3, p4}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_32
    .catchall {:try_start_0 .. :try_end_32} :catchall_33

    .line 181
    goto :goto_3d

    :catchall_33
    move-exception p3

    sget-object p3, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    const/4 p3, 0x4

    invoke-static {p0, p1, p2, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->loss(IJI)V

    .line 182
    :goto_3d
    return-void
.end method

.method static declared-synchronized delegate(IJJJIIII)V
    .registers 37

    move/from16 v0, p0

    move-wide/from16 v1, p1

    move-wide/from16 v3, p3

    move-wide/from16 v5, p5

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    const-class v11, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;

    monitor-enter v11

    .line 128
    if-ltz v0, :cond_195

    const/16 v12, 0x9

    if-gt v0, v12, :cond_195

    const-wide/16 v12, 0x0

    cmp-long v14, v1, v12

    if-lez v14, :cond_195

    cmp-long v14, v3, v12

    if-ltz v14, :cond_195

    cmp-long v14, v5, v12

    if-ltz v14, :cond_195

    if-ltz v7, :cond_195

    const/4 v14, 0x3

    if-gt v7, v14, :cond_195

    if-ltz v8, :cond_195

    const/4 v14, 0x1

    if-gt v8, v14, :cond_195

    if-ltz v9, :cond_195

    if-gt v9, v14, :cond_195

    if-ltz v10, :cond_195

    const/4 v15, 0x2

    if-le v10, v15, :cond_3d

    move-object v14, v11

    goto/16 :goto_196

    .line 131
    :cond_3d
    :try_start_3d
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v15

    move-wide/from16 v16, v12

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    .line 132
    sget-wide v18, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->delegateCount:J

    const-wide v20, 0x7fffffffffffffffL

    cmp-long v18, v18, v20

    const-wide/16 v22, 0x1

    if-gez v18, :cond_5a

    sget-wide v18, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->delegateCount:J

    add-long v18, v18, v22

    sput-wide v18, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->delegateCount:J

    .line 133
    :cond_5a
    sget v14, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->delegateLastResult:I

    if-ne v0, v14, :cond_7b

    sget v14, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->delegateLastConfirmation:I
    :try_end_60
    .catchall {:try_start_3d .. :try_end_60} :catchall_188

    if-ne v10, v14, :cond_7b

    move-object v14, v11

    :try_start_63
    iget-wide v10, v15, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    sget-wide v24, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->delegateLastSelection:J

    cmp-long v10, v10, v24

    if-nez v10, :cond_7c

    iget-wide v10, v15, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    sget-wide v24, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->delegateLastConnection:J

    cmp-long v10, v10, v24

    if-nez v10, :cond_7c

    sget-wide v10, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->delegateLastCard:J

    cmp-long v10, v3, v10

    if-nez v10, :cond_7c

    const/4 v10, 0x1

    goto :goto_7d

    :cond_7b
    move-object v14, v11

    :cond_7c
    const/4 v10, 0x0

    .line 135
    :goto_7d
    if-eqz v10, :cond_9d

    sget-wide v10, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->delegateLastAt:J

    cmp-long v10, v10, v16

    if-eqz v10, :cond_9d

    sget-wide v10, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->delegateLastAt:J

    sub-long v10, v12, v10

    const-wide/16 v16, 0x7530

    cmp-long v10, v10, v16

    if-gez v10, :cond_9d

    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->delegateSuppressed:J

    cmp-long v0, v0, v20

    if-gez v0, :cond_9b

    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->delegateSuppressed:J

    add-long v0, v0, v22

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->delegateSuppressed:J
    :try_end_9b
    .catchall {:try_start_63 .. :try_end_9b} :catchall_186

    :cond_9b
    monitor-exit v14

    return-void

    .line 136
    :cond_9d
    :try_start_9d
    sput v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->delegateLastResult:I

    sput p10, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->delegateLastConfirmation:I

    iget-wide v10, v15, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    sput-wide v10, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->delegateLastSelection:J

    .line 137
    iget-wide v10, v15, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    sput-wide v10, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->delegateLastConnection:J

    sput-wide v3, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->delegateLastCard:J

    sput-wide v12, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->delegateLastAt:J

    .line 138
    sget-wide v10, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->delegateSequence:J

    cmp-long v10, v10, v20

    if-gez v10, :cond_b9

    sget-wide v10, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->delegateSequence:J

    add-long v10, v10, v22

    sput-wide v10, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->delegateSequence:J

    .line 139
    :cond_b9
    const-string v10, "music_delegate"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v10

    const-string v10, "v=1 pid="

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " seq="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    sget-wide v8, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->delegateSequence:J

    invoke-virtual {v10, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " mono_ms="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " selection="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-wide v9, v15, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    invoke-virtual {v8, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " connection="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-wide v9, v15, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    invoke-virtual {v8, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " desktop="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " card="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " observation="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " origin="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " result="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " metadata_changed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v8, p8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " playback_changed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v9, p9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " confirmation="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v10, p10

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " count="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v1, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->delegateCount:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " suppressed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v1, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->delegateSuppressed:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " dropped="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 143
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 139
    move-object/from16 v1, v16

    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->append(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_185
    .catchall {:try_start_9d .. :try_end_185} :catchall_186

    goto :goto_18f

    .line 144
    :catchall_186
    move-exception v0

    goto :goto_18a

    :catchall_188
    move-exception v0

    move-object v14, v11

    :goto_18a
    :try_start_18a
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_18f
    .catchall {:try_start_18a .. :try_end_18f} :catchall_192

    :goto_18f
    nop

    .line 145
    monitor-exit v14

    return-void

    .line 127
    :catchall_192
    move-exception v0

    :try_start_193
    monitor-exit v14
    :try_end_194
    .catchall {:try_start_193 .. :try_end_194} :catchall_192

    throw v0

    .line 128
    :cond_195
    move-object v14, v11

    .line 130
    :goto_196
    monitor-exit v14

    return-void
.end method

.method private static enqueue(IIIIIIIIIJLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V
    .registers 30

    .line 51
    move/from16 v0, p0

    move/from16 v1, p6

    if-ltz v0, :cond_145

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->COUNTS:[J

    array-length v2, v2

    if-lt v0, v2, :cond_d

    goto/16 :goto_145

    .line 52
    :cond_d
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->COUNTS:[J

    aget-wide v2, v2, v0

    const-wide v4, 0x7fffffffffffffffL

    cmp-long v4, v2, v4

    if-nez v4, :cond_1b

    goto :goto_1e

    :cond_1b
    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    :goto_1e
    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->COUNTS:[J

    aput-wide v2, v4, v0

    .line 53
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->LAST:[J

    aget-wide v6, v6, v0

    const-wide/16 v8, 0x0

    cmp-long v6, v6, v8

    if-eqz v6, :cond_3d

    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->LAST:[J

    aget-wide v6, v6, v0

    sub-long v6, v4, v6

    const-wide/16 v8, 0x1388

    cmp-long v6, v6, v8

    if-gez v6, :cond_3d

    return-void

    :cond_3d
    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->LAST:[J

    aput-wide v4, v6, v0

    .line 54
    const/4 v6, 0x0

    if-eqz p5, :cond_4b

    cmp-long v7, p12, v4

    if-gtz v7, :cond_4b

    move/from16 v7, p5

    goto :goto_4c

    :cond_4b
    move v7, v6

    .line 55
    :goto_4c
    if-nez v7, :cond_53

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v8

    goto :goto_55

    :cond_53
    move-object/from16 v8, p11

    .line 56
    :goto_55
    iget-wide v9, v8, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    iget-wide v11, v8, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    .line 57
    if-nez v7, :cond_5c

    goto :goto_5e

    :cond_5c
    move-wide/from16 v4, p12

    :goto_5e
    sget-object v8, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v8}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v13

    .line 58
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "v=1 pid="

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v15

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v15, " mono_ms="

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " reason="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " source="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v4, p1

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " sessions="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v4, p2

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " playing="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v4, p3

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " tokens="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v4, p4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " selection="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " connection="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " count="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " dropped="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 61
    if-nez v7, :cond_e8

    const-string v1, ""

    goto :goto_137

    .line 62
    :cond_e8
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " origin="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " null_source="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " null_known="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 61
    if-nez v1, :cond_10a

    goto :goto_10b

    :cond_10a
    const/4 v6, 0x1

    :goto_10b
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " null_index="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v2, p7

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " null_uid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v2, p8

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " null_updated="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v2, p9

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_137
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 58
    const-string v1, "music_follow"

    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->append(Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    return-void

    .line 51
    :cond_145
    :goto_145
    return-void
.end method

.method static declared-synchronized identity(IIJJIIJJJJI)V
    .registers 27

    const-class v1, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;

    monitor-enter v1

    .line 68
    if-ltz p0, :cond_127

    :try_start_5
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->IDENTITY_COUNTS:[J

    array-length v0, v0

    if-lt p0, v0, :cond_c

    goto/16 :goto_127

    .line 69
    :cond_c
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->IDENTITY_COUNTS:[J

    aget-wide v2, v0, p0

    const-wide v4, 0x7fffffffffffffffL

    cmp-long v0, v2, v4

    if-nez v0, :cond_1a

    goto :goto_1d

    :cond_1a
    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    :goto_1d
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->IDENTITY_COUNTS:[J

    aput-wide v2, v0, p0

    .line 70
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    .line 71
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->IDENTITY_LAST:[J

    aget-wide v6, v0, p0

    const-wide/16 v8, 0x0

    cmp-long v0, v6, v8

    if-eqz v0, :cond_3d

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->IDENTITY_LAST:[J

    aget-wide v6, v0, p0
    :try_end_33
    .catchall {:try_start_5 .. :try_end_33} :catchall_11a

    sub-long v6, v4, v6

    const-wide/16 v8, 0x1388

    cmp-long v0, v6, v8

    if-gez v0, :cond_3d

    monitor-exit v1

    return-void

    .line 72
    :cond_3d
    :try_start_3d
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->IDENTITY_LAST:[J

    aput-wide v4, v0, p0

    .line 73
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    .line 74
    const-string v6, "music_identity"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "v=1 pid="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " mono_ms="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " kind="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v4, " source="

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " desktop="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " observation="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " selection="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-wide p1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " connection="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-wide p1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " expected_uid="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    move/from16 p1, p6

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " actual_uid="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    move/from16 p1, p7

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " expected_updated="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    move-wide/from16 p1, p8

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " actual_updated="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    move-wide/from16 p1, p10

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " expected_installed="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    move-wide/from16 p1, p12

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " actual_installed="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    move-wide/from16 p1, p14

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " signer="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    move/from16 p1, p16

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " count="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " dropped="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 80
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 74
    invoke-static {v6, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->append(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_119
    .catchall {:try_start_3d .. :try_end_119} :catchall_11a

    goto :goto_120

    .line 81
    :catchall_11a
    move-exception v0

    :try_start_11b
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_120
    .catchall {:try_start_11b .. :try_end_120} :catchall_123

    :goto_120
    nop

    .line 82
    monitor-exit v1

    return-void

    .line 67
    :catchall_123
    move-exception v0

    move-object p0, v0

    :try_start_125
    monitor-exit v1
    :try_end_126
    .catchall {:try_start_125 .. :try_end_126} :catchall_123

    throw p0

    .line 68
    :cond_127
    :goto_127
    monitor-exit v1

    return-void
.end method

.method static declared-synchronized intent(IIIIIII)V
    .registers 32

    move/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p3

    move/from16 v3, p4

    move/from16 v4, p5

    move/from16 v5, p6

    const-class v6, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;

    monitor-enter v6

    .line 153
    const/4 v7, 0x1

    if-lt v0, v7, :cond_19e

    const/4 v8, 0x4

    if-gt v0, v8, :cond_19e

    if-ltz v1, :cond_19e

    const/16 v8, 0xc

    if-gt v1, v8, :cond_19e

    if-ltz v3, :cond_19e

    if-ltz v4, :cond_19e

    if-gez v5, :cond_23

    goto/16 :goto_19e

    .line 154
    :cond_23
    mul-int/lit8 v8, v0, 0x10

    add-int/2addr v8, v1

    :try_start_26
    sget-object v9, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->INTENT_COUNTS:[J

    aget-wide v9, v9, v8

    const-wide v11, 0x7fffffffffffffffL

    cmp-long v13, v9, v11

    const-wide/16 v14, 0x1

    if-nez v13, :cond_36

    goto :goto_37

    :cond_36
    add-long/2addr v9, v14

    :goto_37
    sget-object v13, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->INTENT_COUNTS:[J

    aput-wide v9, v13, v8

    .line 155
    move v13, v7

    move/from16 v16, v8

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    move-wide/from16 v17, v11

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v11

    .line 156
    sget-object v12, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->INTENT_LAST:[J

    aget-wide v19, v12, v16

    const-wide/16 v21, 0x0

    cmp-long v12, v19, v21

    if-eqz v12, :cond_8e

    sget-object v12, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->INTENT_LAST:[J

    aget-wide v19, v12, v16

    sub-long v19, v7, v19

    const-wide/16 v23, 0x1388

    cmp-long v12, v19, v23

    if-gez v12, :cond_8e

    sget-object v12, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->INTENT_SELECTION:[J

    aget-wide v19, v12, v16

    move v12, v13

    move-wide/from16 v23, v14

    iget-wide v13, v11, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    cmp-long v13, v19, v13

    if-nez v13, :cond_8c

    sget-object v13, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->INTENT_CONNECTION:[J

    aget-wide v13, v13, v16

    move v15, v12

    move-wide/from16 v19, v13

    iget-wide v12, v11, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    cmp-long v12, v19, v12

    if-nez v12, :cond_91

    sget-object v12, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->INTENT_NEXT:[I

    aget v12, v12, v16

    if-ne v12, v2, :cond_91

    .line 158
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->intentSuppressed:J

    cmp-long v0, v0, v17

    if-gez v0, :cond_8a

    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->intentSuppressed:J

    add-long v0, v0, v23

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->intentSuppressed:J
    :try_end_8a
    .catchall {:try_start_26 .. :try_end_8a} :catchall_19a

    :cond_8a
    monitor-exit v6

    return-void

    .line 156
    :cond_8c
    move v15, v12

    goto :goto_91

    :cond_8e
    move-wide/from16 v23, v14

    move v15, v13

    .line 160
    :cond_91
    :goto_91
    :try_start_91
    sget-wide v12, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->intentWindow:J

    cmp-long v12, v12, v21

    if-eqz v12, :cond_a1

    sget-wide v12, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->intentWindow:J

    sub-long v12, v7, v12

    const-wide/16 v19, 0x2710

    cmp-long v12, v12, v19

    if-ltz v12, :cond_a6

    :cond_a1
    sput-wide v7, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->intentWindow:J

    const/4 v12, 0x0

    sput v12, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->intentWindowRows:I

    .line 161
    :cond_a6
    sget v12, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->intentWindowRows:I

    const/16 v13, 0x18

    if-lt v12, v13, :cond_ba

    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->intentSuppressed:J

    cmp-long v0, v0, v17

    if-gez v0, :cond_b8

    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->intentSuppressed:J

    add-long v0, v0, v23

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->intentSuppressed:J
    :try_end_b8
    .catchall {:try_start_91 .. :try_end_b8} :catchall_19a

    :cond_b8
    monitor-exit v6

    return-void

    .line 162
    :cond_ba
    :try_start_ba
    sget-object v12, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->INTENT_LAST:[J

    aput-wide v7, v12, v16

    sget-object v12, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->INTENT_SELECTION:[J

    iget-wide v13, v11, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    aput-wide v13, v12, v16

    sget-object v12, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->INTENT_CONNECTION:[J

    iget-wide v13, v11, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    aput-wide v13, v12, v16

    .line 163
    sget-object v12, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->INTENT_NEXT:[I

    aput v2, v12, v16

    sget v12, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->intentWindowRows:I

    add-int/2addr v12, v15

    sput v12, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->intentWindowRows:I

    .line 164
    const-string v12, "music_intent"

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "v=1 pid="

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, " mono_ms="

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " event="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " result="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " desired="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, p2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " next="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " selected="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v11, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " selection="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, v11, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " connection="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, v11, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " card="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 166
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardEpoch()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " order="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " visible="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " suspended="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " count="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " suppressed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v1, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->intentSuppressed:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " dropped="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 168
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 164
    invoke-static {v12, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->append(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_199
    .catchall {:try_start_ba .. :try_end_199} :catchall_19a

    goto :goto_19b

    .line 169
    :catchall_19a
    move-exception v0

    :goto_19b
    nop

    .line 170
    monitor-exit v6

    return-void

    .line 153
    :cond_19e
    :goto_19e
    monitor-exit v6

    return-void
.end method

.method static declared-synchronized missing(IIIIIIJLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V
    .registers 26

    move/from16 v3, p1

    move/from16 v0, p2

    move/from16 v7, p4

    const-class v14, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;

    monitor-enter v14

    .line 42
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

    .line 45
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

    .line 46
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

    .line 47
    :goto_4f
    monitor-exit v14

    return-void

    .line 41
    :catchall_51
    move-exception v0

    move-object p0, v0

    :try_start_53
    monitor-exit v14
    :try_end_54
    .catchall {:try_start_53 .. :try_end_54} :catchall_51

    throw p0
.end method

.method static declared-synchronized nextRouteSequence()J
    .registers 5

    const-class v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;

    monitor-enter v0

    .line 84
    :try_start_3
    sget-wide v1, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->routeSequence:J

    const-wide v3, 0x7fffffffffffffffL

    cmp-long v1, v1, v3

    if-gez v1, :cond_15

    sget-wide v1, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->routeSequence:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    sput-wide v1, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->routeSequence:J

    :cond_15
    sget-wide v1, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->routeSequence:J
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_19

    monitor-exit v0

    return-wide v1

    .line 85
    :catchall_19
    move-exception v1

    monitor-exit v0

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method static declared-synchronized record(IIIII)V
    .registers 21

    const-class v1, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;

    monitor-enter v1

    .line 36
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

    .line 37
    monitor-exit v1

    return-void

    .line 35
    :catchall_1b
    move-exception v0

    :try_start_1c
    monitor-exit v1
    :try_end_1d
    .catchall {:try_start_1c .. :try_end_1d} :catchall_1b

    throw v0
.end method

.method static declared-synchronized route(IJJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JJJJIIIIIIIIIII)V
    .registers 49

    move/from16 v0, p0

    move/from16 v5, p5

    move/from16 v6, p6

    const-class v17, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;

    monitor-enter v17

    .line 93
    const/4 v1, 0x1

    if-lt v0, v1, :cond_268

    const/4 v2, 0x3

    if-gt v0, v2, :cond_268

    if-lt v5, v1, :cond_268

    const/16 v2, 0xd

    if-gt v5, v2, :cond_268

    if-ltz v6, :cond_268

    const/16 v2, 0x80

    if-lt v6, v2, :cond_1d

    goto/16 :goto_268

    .line 94
    :cond_1d
    :try_start_1d
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v8

    .line 95
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v15

    move-wide/from16 v3, p3

    move/from16 v7, p7

    move-wide/from16 v9, p11

    move-wide/from16 v11, p13

    move/from16 v13, p21

    move/from16 v14, p22

    move/from16 v18, v1

    move-wide/from16 v1, p1

    invoke-static/range {v0 .. v16}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->route(IJJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JJIIJ)V

    .line 96
    mul-int/lit16 v1, v5, 0x80

    add-int/2addr v1, v6

    .line 97
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->ROUTE_COUNTS:[J

    aget-wide v2, v2, v1

    const-wide v7, 0x7fffffffffffffffL

    cmp-long v4, v2, v7

    const-wide/16 v9, 0x1

    if-nez v4, :cond_4b

    goto :goto_4c

    :cond_4b
    add-long/2addr v2, v9

    :goto_4c
    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->ROUTE_COUNTS:[J

    aput-wide v2, v4, v1

    .line 98
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    .line 99
    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->ROUTE_LAST:[J

    aget-wide v13, v4, v1

    const-wide/16 v15, 0x0

    cmp-long v4, v13, v15

    if-eqz v4, :cond_77

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->ROUTE_LAST:[J

    aget-wide v13, v4, v1

    sub-long v13, v11, v13

    const-wide/16 v19, 0x1388

    cmp-long v4, v13, v19

    if-gez v4, :cond_77

    .line 100
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->routeSuppressed:J

    cmp-long v0, v0, v7

    if-gez v0, :cond_75

    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->routeSuppressed:J

    add-long/2addr v0, v9

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->routeSuppressed:J
    :try_end_75
    .catchall {:try_start_1d .. :try_end_75} :catchall_264

    :cond_75
    monitor-exit v17

    return-void

    .line 102
    :cond_77
    :try_start_77
    sget-wide v13, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->routeWindow:J

    cmp-long v4, v13, v15

    const/4 v13, 0x0

    if-eqz v4, :cond_88

    sget-wide v14, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->routeWindow:J

    sub-long v14, v11, v14

    const-wide/16 v19, 0x2710

    cmp-long v4, v14, v19

    if-ltz v4, :cond_8c

    :cond_88
    sput-wide v11, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->routeWindow:J

    sput v13, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->routeWindowRows:I

    .line 103
    :cond_8c
    sget v4, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->routeWindowRows:I

    const/16 v14, 0x18

    if-lt v4, v14, :cond_9f

    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->routeSuppressed:J

    cmp-long v0, v0, v7

    if-gez v0, :cond_9d

    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->routeSuppressed:J

    add-long/2addr v0, v9

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->routeSuppressed:J
    :try_end_9d
    .catchall {:try_start_77 .. :try_end_9d} :catchall_264

    :cond_9d
    monitor-exit v17

    return-void

    .line 104
    :cond_9f
    :try_start_9f
    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->ROUTE_LAST:[J

    aput-wide v11, v4, v1

    sget v1, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->routeWindowRows:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->routeWindowRows:I

    .line 105
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v1

    .line 106
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "v=1 pid="

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v14

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v14, " mono_ms="

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v11, " observed_ms="

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move-wide/from16 v11, p15

    invoke-virtual {v4, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v11, " flow="

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " seq="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v11, p1

    invoke-virtual {v0, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " parent="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v11, p3

    invoke-virtual {v0, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " event="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " reason="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " source="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v4, p7

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " selected="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " selection="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " connection="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " captured_selection="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 109
    const-wide/16 v4, -0x1

    move-object/from16 v1, p8

    if-nez v1, :cond_14a

    move-wide v11, v4

    goto :goto_14c

    :cond_14a
    iget-wide v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    :goto_14c
    invoke-virtual {v0, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " captured_connection="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 110
    if-nez v1, :cond_159

    goto :goto_15b

    :cond_159
    iget-wide v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    :goto_15b
    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " explicit="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v4, p11

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " captured_explicit="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v4, p9

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " card="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v11, p13

    invoke-virtual {v0, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " uid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, p17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " catalog="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, p18

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " external="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, p19

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " joined="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, p20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " sessions="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, p21

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " playing="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v14, p22

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " root="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, p23

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " follower="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, p24

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " latest="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, p25

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " lease="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, p26

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " external_selected="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, p27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " main="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 115
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    if-ne v1, v4, :cond_21a

    move/from16 v1, v18

    goto :goto_21b

    :cond_21a
    move v1, v13

    :goto_21b
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " count="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " suppressed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v1, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->routeSuppressed:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " dropped="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 116
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 117
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x400

    if-le v1, v2, :cond_25e

    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->routeSuppressed:J

    cmp-long v0, v0, v7

    if-gez v0, :cond_25c

    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->routeSuppressed:J

    add-long/2addr v0, v9

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->routeSuppressed:J
    :try_end_25c
    .catchall {:try_start_9f .. :try_end_25c} :catchall_264

    :cond_25c
    monitor-exit v17

    return-void

    .line 118
    :cond_25e
    :try_start_25e
    const-string v1, "music_route"

    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->append(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_263
    .catchall {:try_start_25e .. :try_end_263} :catchall_264

    goto :goto_265

    .line 119
    :catchall_264
    move-exception v0

    :goto_265
    nop

    .line 120
    monitor-exit v17

    return-void

    .line 93
    :cond_268
    :goto_268
    monitor-exit v17

    return-void
.end method
