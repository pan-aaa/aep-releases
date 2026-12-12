.class final Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlDiagnostics;
.super Ljava/lang/Object;
.source "NetaControlDiagnostics.java"


# static fields
.field static final ACK_ONLY:I = 0xe

.field static final BUDGET:I = 0x14

.field static final BUSY:I = 0x9

.field static final CAPABILITY:I = 0x0

.field static final CLOSED:I = 0x11

.field static final CONFIRMED:I = 0xf

.field static final DISPATCHED:I = 0xd

.field private static final DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

.field static final ENDPOINT:I = 0x5

.field static final ERROR:I = 0xc

.field static final EXPIRED:I = 0x10

.field static final IDENTITY:I = 0x2

.field static final INVALIDATE:I = 0x5

.field static final IO:I = 0x12

.field private static final LAST:[J

.field static final MALFORMED:I = 0xb

.field static final METADATA:I = 0x3

.field static final OBSERVED:I = 0x0

.field static final OK:I = 0x1

.field static final PROTOCOL:I = 0x6

.field private static final QUEUE:Ljava/util/concurrent/ThreadPoolExecutor;

.field static final REGISTER:I = 0x13

.field static final REPLY:I = 0x2

.field static final REQUEST:I = 0x1

.field static final SELECTION:I = 0x3

.field static final SESSION:I = 0x4

.field static final STALE:I = 0xa

.field private static final START:J

.field static final TIMEOUT:I = 0x4

.field static final TRACK:I = 0x7

.field static final UNKNOWN:I = 0x8

.field private static emitted:I


# direct methods
.method static constructor <clinit>()V
    .registers 10

    .line 18
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlDiagnostics;->START:J

    .line 19
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 20
    const/16 v0, 0x7e

    new-array v0, v0, [J

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlDiagnostics;->LAST:[J

    .line 22
    new-instance v1, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/ArrayBlockingQueue;

    const/16 v0, 0x10

    invoke-direct {v7, v0}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    new-instance v8, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlDiagnostics$1;

    invoke-direct {v8}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlDiagnostics$1;-><init>()V

    new-instance v9, Ljava/util/concurrent/ThreadPoolExecutor$AbortPolicy;

    invoke-direct {v9}, Ljava/util/concurrent/ThreadPoolExecutor$AbortPolicy;-><init>()V

    const/4 v2, 0x1

    const/4 v3, 0x1

    const-wide/16 v4, 0x1e

    invoke-direct/range {v1 .. v9}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;Ljava/util/concurrent/RejectedExecutionHandler;)V

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlDiagnostics;->QUEUE:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 26
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlDiagnostics;->QUEUE:Ljava/util/concurrent/ThreadPoolExecutor;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/util/concurrent/atomic/AtomicLong;
    .registers 1

    .line 12
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    return-object v0
.end method

.method static declared-synchronized record(IILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JJJILcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;)V
    .registers 25

    move-object/from16 v1, p2

    move-object/from16 v2, p10

    const-class v3, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlDiagnostics;

    monitor-enter v3

    .line 30
    if-ltz p0, :cond_197

    const/4 v4, 0x5

    if-gt p0, v4, :cond_197

    if-ltz p1, :cond_197

    const/16 v5, 0x14

    if-gt p1, v5, :cond_197

    if-nez v1, :cond_16

    goto/16 :goto_197

    .line 31
    :cond_16
    :try_start_16
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    mul-int/lit8 v8, p0, 0x15

    add-int/2addr v8, p1

    .line 32
    const/4 v9, 0x3

    if-eqz p0, :cond_2b

    if-ne p0, v9, :cond_27

    if-eqz p1, :cond_2b

    const/4 v10, 0x6

    if-eq p1, v10, :cond_2b

    :cond_27
    const/16 v10, 0xa

    if-ne p1, v10, :cond_43

    :cond_2b
    sget-object v10, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlDiagnostics;->LAST:[J

    aget-wide v10, v10, v8

    const-wide/16 v12, 0x0

    cmp-long v10, v10, v12

    if-eqz v10, :cond_43

    sget-object v10, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlDiagnostics;->LAST:[J

    aget-wide v10, v10, v8
    :try_end_39
    .catchall {:try_start_16 .. :try_end_39} :catchall_193

    sub-long v10, v6, v10

    const-wide/16 v12, 0x7d0

    cmp-long v10, v10, v12

    if-gez v10, :cond_43

    .line 33
    monitor-exit v3

    return-void

    .line 34
    :cond_43
    :try_start_43
    sget-object v10, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlDiagnostics;->LAST:[J

    aput-wide v6, v10, v8

    .line 35
    sget v8, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlDiagnostics;->emitted:I

    const/16 v10, 0x200

    if-lt v8, v10, :cond_54

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_52
    .catchall {:try_start_43 .. :try_end_52} :catchall_193

    monitor-exit v3

    return-void

    .line 36
    :cond_54
    :try_start_54
    sget v8, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlDiagnostics;->emitted:I

    const/4 v11, 0x1

    add-int/2addr v8, v11

    sput v8, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlDiagnostics;->emitted:I

    .line 37
    sget v8, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlDiagnostics;->emitted:I

    if-ne v8, v10, :cond_60

    move p0, v4

    goto :goto_61

    :cond_60
    move v5, p1

    .line 38
    :goto_61
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "v=1 pid="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " process_mono="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v12, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlDiagnostics;->START:J

    invoke-virtual {v0, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " mono_ms="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " stage="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " reason="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " selection="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-wide v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    invoke-virtual {p0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " connection="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-wide v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " binding="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    move-wide/from16 v0, p3

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " track="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    move-wide/from16 v0, p5

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " request="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    move-wide/from16 v0, p7

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " command="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    move/from16 v0, p9

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " protocol="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 41
    iget-boolean v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->protocol:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_f3

    move v0, v11

    goto :goto_f4

    :cond_f3
    move v0, v1

    :goto_f4
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " favorite="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->favorite:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " repeat="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->repeat:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " shuffle="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->shuffle:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " mode="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 42
    iget-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->mode:Ljava/lang/String;

    if-nez v0, :cond_128

    const/4 v9, -0x1

    goto :goto_14b

    :cond_128
    const-string v0, "off"

    iget-object v4, v2, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->mode:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_134

    move v9, v1

    goto :goto_14b

    :cond_134
    const-string v0, "all"

    iget-object v4, v2, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->mode:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_140

    move v9, v11

    goto :goto_14b

    :cond_140
    const-string v0, "one"

    iget-object v4, v2, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->mode:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14b

    const/4 v9, 0x2

    :cond_14b
    :goto_14b
    invoke-virtual {p0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " busy="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 43
    iget-boolean v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->busy:Z

    if-eqz v0, :cond_15a

    goto :goto_15b

    :cond_15a
    move v11, v1

    :goto_15b
    invoke-virtual {p0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " count="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget v0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlDiagnostics;->emitted:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " dropped="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_17f
    .catchall {:try_start_54 .. :try_end_17f} :catchall_193

    .line 44
    :try_start_17f
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlDiagnostics;->QUEUE:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlDiagnostics$2;

    invoke-direct {v1, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlDiagnostics$2;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_189
    .catch Ljava/lang/RuntimeException; {:try_start_17f .. :try_end_189} :catch_18a
    .catchall {:try_start_17f .. :try_end_189} :catchall_193

    goto :goto_190

    .line 46
    :catch_18a
    move-exception v0

    :try_start_18b
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_190
    .catchall {:try_start_18b .. :try_end_190} :catchall_193

    :goto_190
    nop

    .line 47
    monitor-exit v3

    return-void

    .line 29
    :catchall_193
    move-exception v0

    move-object p0, v0

    :try_start_195
    monitor-exit v3
    :try_end_196
    .catchall {:try_start_195 .. :try_end_196} :catchall_193

    throw p0

    .line 30
    :cond_197
    :goto_197
    monitor-exit v3

    return-void
.end method
