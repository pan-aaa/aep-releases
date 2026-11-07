.class public final Lcom/hozonauto/multiwindow/collection/NavCollector;
.super Ljava/lang/Object;
.source "NavCollector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;
    }
.end annotation


# static fields
.field private static final CURRENT:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Lcom/hozonauto/multiwindow/collection/NavSnapshot;",
            ">;"
        }
    .end annotation
.end field

.field private static final LOCK:Ljava/lang/Object;

.field private static final QUEUE:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;",
            ">;"
        }
    .end annotation
.end field

.field private static final SESSION:Ljava/lang/String;

.field private static final STORE:Lcom/hozonauto/multiwindow/collection/NavLogStore;

.field private static accepting:Z

.field private static activeCopies:I

.field private static activeWorkers:I

.field private static callbackCount:J

.field private static context:Landroid/content/Context;

.field private static detail:Ljava/lang/String;

.field private static disableSaveFailed:Z

.field private static dropped:J

.field private static entryReady:Z

.field private static error:Ljava/lang/String;

.field private static failures:J

.field private static gateEpoch:J

.field private static generation:J

.field private static health:Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;

.field private static intent:Z

.field private static lastCapture:J

.field private static lastHealth:J

.field private static lastReceiptSequence:J

.field private static lastReceiptStart:J

.field private static lastSource:Ljava/lang/Long;

.field private static lastValidSample:J

.field private static lastWrite:J

.field private static latestGate:Z

.field private static loaded:Z

.field private static outstandingCaptures:I

.field private static overlapEpoch:J

.field private static preferences:Landroid/content/SharedPreferences;

.field private static retryAt:J

.field private static savePending:Z

.field private static sequence:J

.field private static final stateTimes:[J

.field private static final stateValues:[Ljava/lang/Integer;

.field private static workerCount:J

.field private static writer:Ljava/lang/Thread;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 11
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    .line 12
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->CURRENT:Ljava/lang/ThreadLocal;

    .line 13
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->QUEUE:Ljava/util/ArrayDeque;

    .line 14
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "-"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->SESSION:Ljava/lang/String;

    .line 15
    new-instance v0, Lcom/hozonauto/multiwindow/collection/NavLogStore;

    sget-object v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->SESSION:Ljava/lang/String;

    invoke-direct {v0, v1}, Lcom/hozonauto/multiwindow/collection/NavLogStore;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->STORE:Lcom/hozonauto/multiwindow/collection/NavLogStore;

    .line 32
    const-string v0, "\u8bfb\u53d6\u8bbe\u7f6e"

    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->detail:Ljava/lang/String;

    .line 33
    const/4 v0, 0x4

    new-array v1, v0, [Ljava/lang/Integer;

    sput-object v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->stateValues:[Ljava/lang/Integer;

    .line 34
    new-array v0, v0, [J

    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->stateTimes:[J

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()V
    .registers 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 10
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->writerLoop()V

    return-void
.end method

.method static synthetic access$100(Ljava/lang/String;)V
    .registers 1

    .line 10
    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/NavCollector;->fail(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1000(Lcom/hozonauto/multiwindow/collection/NavSnapshot;Ljava/lang/Object;)V
    .registers 2

    .line 10
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/collection/NavCollector;->verifyInput(Lcom/hozonauto/multiwindow/collection/NavSnapshot;Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$1100()Ljava/lang/ThreadLocal;
    .registers 1

    .line 10
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->CURRENT:Ljava/lang/ThreadLocal;

    return-object v0
.end method

.method static synthetic access$1200(Lcom/hozonauto/multiwindow/collection/NavSnapshot;)V
    .registers 1

    .line 10
    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/NavCollector;->complete(Lcom/hozonauto/multiwindow/collection/NavSnapshot;)V

    return-void
.end method

.method static synthetic access$1310()I
    .registers 2

    .line 10
    sget v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->outstandingCaptures:I

    add-int/lit8 v1, v0, -0x1

    sput v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->outstandingCaptures:I

    return v0
.end method

.method static synthetic access$200()Ljava/lang/Object;
    .registers 1

    .line 10
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$300()I
    .registers 1

    .line 10
    sget v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->activeWorkers:I

    return v0
.end method

.method static synthetic access$308()I
    .registers 2

    .line 10
    sget v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->activeWorkers:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->activeWorkers:I

    return v0
.end method

.method static synthetic access$310()I
    .registers 2

    .line 10
    sget v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->activeWorkers:I

    add-int/lit8 v1, v0, -0x1

    sput v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->activeWorkers:I

    return v0
.end method

.method static synthetic access$400()Z
    .registers 1

    .line 10
    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    return v0
.end method

.method static synthetic access$500()Z
    .registers 1

    .line 10
    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryReady:Z

    return v0
.end method

.method static synthetic access$600()Z
    .registers 1

    .line 10
    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    return v0
.end method

.method static synthetic access$708()J
    .registers 4

    .line 10
    sget-wide v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->workerCount:J

    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    sput-wide v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->workerCount:J

    return-wide v0
.end method

.method static synthetic access$800()J
    .registers 2

    .line 10
    sget-wide v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->overlapEpoch:J

    return-wide v0
.end method

.method static synthetic access$808()J
    .registers 4

    .line 10
    sget-wide v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->overlapEpoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    sput-wide v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->overlapEpoch:J

    return-wide v0
.end method

.method static synthetic access$900()J
    .registers 2

    .line 10
    sget-wide v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    return-wide v0
.end method

.method private static beginCopy(Lcom/hozonauto/multiwindow/collection/NavSnapshot;)Z
    .registers 6

    .line 287
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 288
    if-eqz p0, :cond_22

    :try_start_5
    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    if-eqz v1, :cond_22

    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryReady:Z

    if-eqz v1, :cond_22

    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    if-nez v1, :cond_22

    iget-wide v1, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->generation:J

    sget-wide v3, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    cmp-long p0, v1, v3

    if-eqz p0, :cond_1a

    goto :goto_22

    .line 289
    :cond_1a
    sget p0, Lcom/hozonauto/multiwindow/collection/NavCollector;->activeCopies:I

    const/4 v1, 0x1

    add-int/2addr p0, v1

    sput p0, Lcom/hozonauto/multiwindow/collection/NavCollector;->activeCopies:I

    monitor-exit v0

    return v1

    .line 288
    :cond_22
    :goto_22
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 290
    :catchall_25
    move-exception p0

    monitor-exit v0
    :try_end_27
    .catchall {:try_start_5 .. :try_end_27} :catchall_25

    throw p0
.end method

.method private static captureFailure()V
    .registers 5

    .line 339
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    sget-wide v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->failures:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    sput-wide v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->failures:J

    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastValidSample:J

    const-string v1, "\u6570\u636e\u5feb\u7167\u5931\u8d25"

    sput-object v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->detail:Ljava/lang/String;

    monitor-exit v0

    .line 340
    return-void

    .line 339
    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw v1
.end method

.method public static captureOutput(Ljava/lang/Object;)V
    .registers 3

    .line 279
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->CURRENT:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    .line 280
    invoke-static {v0}, Lcom/hozonauto/multiwindow/collection/NavCollector;->beginCopy(Lcom/hozonauto/multiwindow/collection/NavSnapshot;)Z

    move-result v1

    if-nez v1, :cond_f

    return-void

    .line 281
    :cond_f
    :try_start_f
    invoke-virtual {v0, p0}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->output(Ljava/lang/Object;)V
    :try_end_12
    .catchall {:try_start_f .. :try_end_12} :catchall_16

    .line 283
    :goto_12
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->endCopy()V

    goto :goto_1e

    .line 282
    :catchall_16
    move-exception p0

    const/4 p0, 0x0

    :try_start_18
    iput-boolean p0, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->outputValid:Z

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->captureFailure()V
    :try_end_1d
    .catchall {:try_start_18 .. :try_end_1d} :catchall_1f

    goto :goto_12

    .line 284
    :goto_1e
    return-void

    .line 283
    :catchall_1f
    move-exception p0

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->endCopy()V

    throw p0
.end method

.method private static complete(Lcom/hozonauto/multiwindow/collection/NavSnapshot;)V
    .registers 16

    .line 327
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->finishMs:J

    .line 328
    sget-object v14, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v14
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_5c

    .line 329
    :try_start_9
    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    if-eqz v1, :cond_57

    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryReady:Z

    if-eqz v1, :cond_57

    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    if-nez v1, :cond_57

    iget-wide v1, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->generation:J

    sget-wide v3, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    cmp-long v1, v1, v3

    if-eqz v1, :cond_1e

    goto :goto_57

    .line 330
    :cond_1e
    sget-object v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->SESSION:Ljava/lang/String;

    sget-wide v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->dropped:J

    sget-wide v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->failures:J

    sget-wide v6, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastReceiptSequence:J

    sget-wide v8, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastReceiptStart:J

    sget-wide v10, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastWrite:J

    iget-wide v12, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->finishMs:J

    move-object v0, p0

    invoke-virtual/range {v0 .. v13}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->encode(Ljava/lang/String;JJJJJJ)Ljava/lang/String;

    move-result-object v1

    .line 331
    sget-object v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->QUEUE:Ljava/util/ArrayDeque;

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->size()I

    move-result v2

    const/4 v3, 0x4

    if-ne v2, v3, :cond_46

    sget-object v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->QUEUE:Ljava/util/ArrayDeque;

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    sget-wide v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->dropped:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    sput-wide v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->dropped:J

    .line 332
    :cond_46
    sget-object v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->QUEUE:Ljava/util/ArrayDeque;

    new-instance v3, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;

    invoke-direct {v3, p0, v1}, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;-><init>(Lcom/hozonauto/multiwindow/collection/NavSnapshot;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 333
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 334
    monitor-exit v14

    .line 335
    goto :goto_60

    .line 329
    :cond_57
    :goto_57
    monitor-exit v14

    return-void

    .line 334
    :catchall_59
    move-exception v0

    monitor-exit v14
    :try_end_5b
    .catchall {:try_start_9 .. :try_end_5b} :catchall_59

    :try_start_5b
    throw v0
    :try_end_5c
    .catchall {:try_start_5b .. :try_end_5c} :catchall_5c

    .line 335
    :catchall_5c
    move-exception v0

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->captureFailure()V

    .line 336
    :goto_60
    return-void
.end method

.method private static endCopy()V
    .registers 2

    .line 294
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    sget v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->activeCopies:I

    add-int/lit8 v1, v1, -0x1

    sput v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->activeCopies:I

    monitor-exit v0

    .line 295
    return-void

    .line 294
    :catchall_b
    move-exception v1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw v1
.end method

.method private static ensureWriter()V
    .registers 3

    .line 65
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->writer:Ljava/lang/Thread;

    if-eqz v0, :cond_d

    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->writer:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    .line 66
    :cond_d
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/hozonauto/multiwindow/collection/NavCollector$1;

    invoke-direct {v1}, Lcom/hozonauto/multiwindow/collection/NavCollector$1;-><init>()V

    const-string v2, "NavCollectionWriter"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->writer:Ljava/lang/Thread;

    .line 72
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->writer:Ljava/lang/Thread;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 73
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->writer:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 74
    return-void
.end method

.method static entryAvailable(Z)V
    .registers 6

    .line 103
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 104
    :try_start_3
    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryReady:Z

    if-eqz v1, :cond_10

    if-nez p0, :cond_10

    sget-wide v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->gateEpoch:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    sput-wide v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->gateEpoch:J

    .line 105
    :cond_10
    sput-boolean p0, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryReady:Z

    .line 106
    if-nez p0, :cond_20

    sget-object p0, Lcom/hozonauto/multiwindow/collection/NavCollector;->QUEUE:Ljava/util/ArrayDeque;

    invoke-virtual {p0}, Ljava/util/ArrayDeque;->clear()V

    const/4 p0, 0x0

    sput-object p0, Lcom/hozonauto/multiwindow/collection/NavCollector;->health:Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;

    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastValidSample:J

    .line 107
    :cond_20
    monitor-exit v0

    .line 108
    return-void

    .line 107
    :catchall_22
    move-exception p0

    monitor-exit v0
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_22

    throw p0
.end method

.method private static fail(Ljava/lang/String;)V
    .registers 6

    .line 77
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_4
    sput-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    sput-object p0, Lcom/hozonauto/multiwindow/collection/NavCollector;->error:Ljava/lang/String;

    sget-wide v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->failures:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    sput-wide v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->failures:J

    sget-object p0, Lcom/hozonauto/multiwindow/collection/NavCollector;->QUEUE:Ljava/util/ArrayDeque;

    invoke-virtual {p0}, Ljava/util/ArrayDeque;->clear()V

    const/4 p0, 0x0

    sput-object p0, Lcom/hozonauto/multiwindow/collection/NavCollector;->health:Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;

    monitor-exit v0

    .line 78
    return-void

    .line 77
    :catchall_19
    move-exception p0

    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_4 .. :try_end_1b} :catchall_19

    throw p0
.end method

.method private static helperBoolean(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 402
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 403
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 404
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p0
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_14} :catch_15

    return-object p0

    .line 405
    :catch_15
    move-exception p0

    const-string p0, "null"

    return-object p0
.end method

.method public static initialize(Landroid/content/Context;)V
    .registers 3

    .line 57
    :try_start_0
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v0
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_15

    .line 58
    :try_start_3
    sget-object v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->context:Landroid/content/Context;

    if-nez v1, :cond_d

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/hozonauto/multiwindow/collection/NavCollector;->context:Landroid/content/Context;

    .line 59
    :cond_d
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->ensureWriter()V

    .line 60
    monitor-exit v0

    .line 61
    goto :goto_1b

    .line 60
    :catchall_12
    move-exception p0

    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_12

    :try_start_14
    throw p0
    :try_end_15
    .catchall {:try_start_14 .. :try_end_15} :catchall_15

    .line 61
    :catchall_15
    move-exception p0

    const-string p0, "\u91c7\u96c6\u521d\u59cb\u5316\u5931\u8d25"

    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/NavCollector;->fail(Ljava/lang/String;)V

    .line 62
    :goto_1b
    return-void
.end method

.method private static monitored(Ljava/lang/Runnable;Ljava/lang/Object;Lcom/hozonauto/multiwindow/collection/NavSnapshot;)Ljava/lang/Runnable;
    .registers 4

    .line 237
    new-instance v0, Lcom/hozonauto/multiwindow/collection/NavCollector$2;

    invoke-direct {v0, p2, p1, p0}, Lcom/hozonauto/multiwindow/collection/NavCollector$2;-><init>(Lcom/hozonauto/multiwindow/collection/NavSnapshot;Ljava/lang/Object;Ljava/lang/Runnable;)V

    return-object v0
.end method

.method public static observeGate(Ljava/lang/Object;Z)J
    .registers 22

    .line 372
    move-object/from16 v0, p0

    move/from16 v1, p1

    :try_start_4
    sget-object v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v4
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_135

    .line 373
    :try_start_7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    .line 374
    sget-boolean v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    if-eqz v5, :cond_128

    sget-boolean v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryReady:Z

    if-eqz v5, :cond_128

    sget-boolean v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    if-eqz v5, :cond_1b

    const-wide/16 v16, -0x1

    goto/16 :goto_12a

    .line 375
    :cond_1b
    sget-wide v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->callbackCount:J

    const-wide/16 v7, 0x1

    add-long/2addr v5, v7

    sput-wide v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->callbackCount:J

    .line 376
    if-nez v1, :cond_2d

    sget-boolean v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->latestGate:Z

    if-eqz v5, :cond_2d

    sget-wide v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->gateEpoch:J

    add-long/2addr v5, v7

    sput-wide v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->gateEpoch:J

    .line 377
    :cond_2d
    sput-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->latestGate:Z

    .line 378
    const-wide/16 v11, 0x0

    if-nez v1, :cond_39

    sput-wide v11, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastValidSample:J

    const-string v5, "SR\u6682\u672a\u53d1\u9001\uff0c\u7b49\u5019\u6062\u590d"

    sput-object v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->detail:Ljava/lang/String;

    .line 379
    :cond_39
    if-eqz v1, :cond_3f

    sget-wide v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->gateEpoch:J

    move-wide v13, v5

    goto :goto_41

    :cond_3f
    const-wide/16 v13, -0x1

    .line 380
    :goto_41
    sget-wide v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->retryAt:J

    cmp-long v5, v9, v5

    if-ltz v5, :cond_124

    sget-wide v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastHealth:J

    cmp-long v5, v5, v11

    if-eqz v5, :cond_5b

    sget-wide v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastHealth:J

    sub-long v5, v9, v5

    const-wide/16 v15, 0x3e8

    cmp-long v5, v5, v15

    if-gez v5, :cond_5b

    const-wide/16 v16, -0x1

    goto/16 :goto_126

    .line 381
    :cond_5b
    sput-wide v9, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastHealth:J

    .line 382
    const-string v5, "isUnityInitFinished"

    invoke-static {v0, v5}, Lcom/hozonauto/multiwindow/collection/NavCollector;->helperBoolean(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 383
    const-string v6, "mIsUnityPaused"

    invoke-static {v0, v6}, Lcom/hozonauto/multiwindow/collection/NavCollector;->helperBoolean(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 384
    const-string v15, "mCurrSrStatus"

    invoke-static {v0, v15}, Lcom/hozonauto/multiwindow/collection/NavCollector;->helperBoolean(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 385
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_74
    .catchall {:try_start_7 .. :try_end_74} :catchall_12c

    const-wide/16 v16, -0x1

    :try_start_76
    const-string v2, "{\"schema_version\":1,\"kind\":\"health\",\"session\":\""

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lcom/hozonauto/multiwindow/collection/NavCollector;->SESSION:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\",\"generation\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-wide/from16 v18, v7

    sget-wide v7, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    invoke-virtual {v2, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ",\"elapsed_ms\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ",\"callback_count\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-wide v7, Lcom/hozonauto/multiwindow/collection/NavCollector;->callbackCount:J

    invoke-virtual {v2, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ",\"worker_count\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-wide v7, Lcom/hozonauto/multiwindow/collection/NavCollector;->workerCount:J

    invoke-virtual {v2, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ",\"gate\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ",\"initialized\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ",\"paused\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ",\"current_sr\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ",\"failures\":"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->failures:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ",\"dropped\":"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->dropped:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "}\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 390
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0x200

    if-le v0, v2, :cond_10c

    sget-wide v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->failures:J

    add-long v0, v0, v18

    sput-wide v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->failures:J

    monitor-exit v4

    return-wide v16

    .line 391
    :cond_10c
    new-instance v5, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;

    sget-wide v7, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    invoke-direct/range {v5 .. v10}, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;-><init>(Ljava/lang/String;JJ)V

    sput-object v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->health:Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;

    .line 392
    if-nez v1, :cond_11d

    sput-wide v11, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastValidSample:J

    const-string v0, "SR\u6682\u672a\u53d1\u9001\uff0c\u7b49\u5019\u6062\u590d"

    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->detail:Ljava/lang/String;

    .line 393
    :cond_11d
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 394
    monitor-exit v4

    return-wide v13

    .line 380
    :cond_124
    const-wide/16 v16, -0x1

    :goto_126
    monitor-exit v4

    return-wide v13

    .line 374
    :cond_128
    const-wide/16 v16, -0x1

    :goto_12a
    monitor-exit v4

    return-wide v16

    .line 395
    :catchall_12c
    move-exception v0

    const-wide/16 v16, -0x1

    :goto_12f
    monitor-exit v4
    :try_end_130
    .catchall {:try_start_76 .. :try_end_130} :catchall_133

    :try_start_130
    throw v0
    :try_end_131
    .catchall {:try_start_130 .. :try_end_131} :catchall_131

    .line 396
    :catchall_131
    move-exception v0

    goto :goto_138

    .line 395
    :catchall_133
    move-exception v0

    goto :goto_12f

    .line 396
    :catchall_135
    move-exception v0

    const-wide/16 v16, -0x1

    :goto_138
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->captureFailure()V

    .line 397
    return-wide v16
.end method

.method public static observeState(Ljava/lang/String;I)V
    .registers 5

    .line 346
    :try_start_0
    const-string v0, "DrivingStatusHelper.updatePilotState.raw"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p0, 0x0

    goto :goto_27

    .line 347
    :cond_a
    const-string v0, "DrivingStatusHelper.updatePilotState.normalized"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 p0, 0x1

    goto :goto_27

    .line 348
    :cond_14
    const-string v0, "DrivingStatusHelper.updateNnpState.raw"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    const/4 p0, 0x2

    goto :goto_27

    .line 349
    :cond_1e
    const-string v0, "DrivingStatusHelper.updateNnpState.normalized"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4e

    const/4 p0, 0x3

    .line 351
    :goto_27
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v0
    :try_end_2a
    .catchall {:try_start_0 .. :try_end_2a} :catchall_4f

    .line 352
    :try_start_2a
    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    if-eqz v1, :cond_49

    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryReady:Z

    if-eqz v1, :cond_49

    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    if-eqz v1, :cond_37

    goto :goto_49

    .line 353
    :cond_37
    sget-object v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->stateValues:[Ljava/lang/Integer;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v1, p0

    sget-object p1, Lcom/hozonauto/multiwindow/collection/NavCollector;->stateTimes:[J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    aput-wide v1, p1, p0

    .line 354
    monitor-exit v0

    .line 355
    goto :goto_53

    .line 352
    :cond_49
    :goto_49
    monitor-exit v0

    return-void

    .line 354
    :catchall_4b
    move-exception p0

    monitor-exit v0
    :try_end_4d
    .catchall {:try_start_2a .. :try_end_4d} :catchall_4b

    :try_start_4d
    throw p0
    :try_end_4e
    .catchall {:try_start_4d .. :try_end_4e} :catchall_4f

    .line 350
    :cond_4e
    return-void

    .line 355
    :catchall_4f
    move-exception p0

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->captureFailure()V

    .line 356
    :goto_53
    return-void
.end method

.method public static overrideReturned(Ljava/lang/String;)V
    .registers 7

    .line 317
    :try_start_0
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->CURRENT:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    .line 318
    sget-object v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v1
    :try_end_b
    .catchall {:try_start_0 .. :try_end_b} :catchall_4d

    .line 319
    if-eqz v0, :cond_48

    :try_start_d
    sget-boolean v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    if-eqz v2, :cond_48

    sget-boolean v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    if-nez v2, :cond_48

    iget-wide v2, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->generation:J

    sget-wide v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_48

    const-string v2, "0"

    .line 320
    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2d

    const-string v2, "2"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_48

    :cond_2d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "\""

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->override:Ljava/lang/String;

    .line 321
    :cond_48
    monitor-exit v1

    .line 322
    goto :goto_51

    .line 321
    :catchall_4a
    move-exception p0

    monitor-exit v1
    :try_end_4c
    .catchall {:try_start_d .. :try_end_4c} :catchall_4a

    :try_start_4c
    throw p0
    :try_end_4d
    .catchall {:try_start_4c .. :try_end_4d} :catchall_4d

    .line 322
    :catchall_4d
    move-exception p0

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->captureFailure()V

    .line 323
    :goto_51
    return-void
.end method

.method public static sendReturned()V
    .registers 6

    .line 306
    :try_start_0
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->CURRENT:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    .line 307
    sget-object v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v1
    :try_end_b
    .catchall {:try_start_0 .. :try_end_b} :catchall_2b

    .line 308
    if-eqz v0, :cond_26

    :try_start_d
    sget-boolean v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    if-eqz v2, :cond_26

    sget-boolean v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    if-nez v2, :cond_26

    iget-wide v2, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->generation:J

    sget-wide v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_26

    .line 309
    const/4 v2, 0x1

    iput-boolean v2, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->sendReturned:Z

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->sendMs:J

    .line 311
    :cond_26
    monitor-exit v1

    .line 312
    goto :goto_2f

    .line 311
    :catchall_28
    move-exception v0

    monitor-exit v1
    :try_end_2a
    .catchall {:try_start_d .. :try_end_2a} :catchall_28

    :try_start_2a
    throw v0
    :try_end_2b
    .catchall {:try_start_2a .. :try_end_2b} :catchall_2b

    .line 312
    :catchall_2b
    move-exception v0

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->captureFailure()V

    .line 313
    :goto_2f
    return-void
.end method

.method static stateSnapshot()Ljava/lang/String;
    .registers 7

    .line 359
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 360
    :try_start_3
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 361
    const/4 v2, 0x0

    :goto_b
    const/4 v3, 0x4

    const/16 v4, 0x5d

    if-ge v2, v3, :cond_37

    .line 362
    const/16 v3, 0x2c

    if-eqz v2, :cond_17

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 363
    :cond_17
    const/16 v5, 0x5b

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v6, Lcom/hozonauto/multiwindow/collection/NavCollector;->stateValues:[Ljava/lang/Integer;

    aget-object v6, v6, v2

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->stateTimes:[J

    aget-wide v5, v5, v2

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 361
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 365
    :cond_37
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 366
    :catchall_41
    move-exception v1

    monitor-exit v0
    :try_end_43
    .catchall {:try_start_3 .. :try_end_43} :catchall_41

    throw v1
.end method

.method static status()[Ljava/lang/String;
    .registers 10

    .line 111
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 113
    :try_start_3
    sget-object v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->error:Ljava/lang/String;

    const-wide/16 v2, 0x0

    if-eqz v1, :cond_c

    const-string v1, "\u5f02\u5e38"

    goto :goto_52

    .line 114
    :cond_c
    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->loaded:Z

    if-eqz v1, :cond_50

    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    if-nez v1, :cond_50

    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->intent:Z

    if-nez v1, :cond_1d

    sget v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->activeCopies:I

    if-eqz v1, :cond_1d

    goto :goto_50

    .line 115
    :cond_1d
    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->intent:Z

    if-nez v1, :cond_24

    const-string v1, "\u5173\u95ed"

    goto :goto_52

    .line 116
    :cond_24
    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryReady:Z

    if-eqz v1, :cond_4d

    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->latestGate:Z

    if-eqz v1, :cond_4d

    sget-wide v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastValidSample:J

    cmp-long v1, v4, v2

    if-eqz v1, :cond_4d

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sget-wide v6, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastValidSample:J

    sub-long/2addr v4, v6

    const-wide/16 v6, 0xbb8

    cmp-long v1, v4, v6

    if-gtz v1, :cond_4d

    .line 117
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sget-wide v8, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastWrite:J

    sub-long/2addr v4, v8

    cmp-long v1, v4, v6

    if-gtz v1, :cond_4d

    const-string v1, "\u8fdb\u884c\u4e2d"

    goto :goto_52

    .line 118
    :cond_4d
    const-string v1, "\u7b49\u5f85"

    goto :goto_52

    .line 114
    :cond_50
    :goto_50
    const-string v1, "\u7b49\u5f85"

    .line 119
    :goto_52
    sget-object v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->error:Ljava/lang/String;

    if-eqz v4, :cond_59

    sget-object v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->error:Ljava/lang/String;

    goto :goto_5b

    :cond_59
    sget-object v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->detail:Ljava/lang/String;

    .line 120
    :goto_5b
    sget-boolean v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->intent:Z

    if-nez v5, :cond_65

    sget v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->activeCopies:I

    if-eqz v5, :cond_65

    const-string v4, "\u6b63\u5728\u505c\u6b62"

    .line 121
    :cond_65
    const-string v5, "\u7b49\u5f85"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_79

    sget-boolean v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    if-eqz v5, :cond_79

    sget-wide v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastValidSample:J

    cmp-long v2, v5, v2

    if-eqz v2, :cond_79

    const-string v4, "\u6570\u636e\u672a\u66f4\u65b0"

    .line 122
    :cond_79
    const-string v2, "\u7b49\u5f85"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8b

    sget-boolean v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    if-eqz v2, :cond_8b

    sget-boolean v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryReady:Z

    if-nez v2, :cond_8b

    const-string v4, "\u7b49\u5f85\u91c7\u96c6\u5165\u53e3\u6062\u590d"

    .line 123
    :cond_8b
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5df2\u5199\u5165\u65f6\u95f4(ms): "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-wide v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastWrite:J

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n\u4e22\u5f03: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-wide v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->dropped:J

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\uff0c\u5931\u8d25: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-wide v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->failures:J

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/storage/emulated/0/Download/zq-log/Mutwindown/nav-collection"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n\u4ec5\u9a7b\u8f66\u65f6\u64cd\u4f5c"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v4, v2}, [Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 125
    :catchall_d0
    move-exception v1

    monitor-exit v0
    :try_end_d2
    .catchall {:try_start_3 .. :try_end_d2} :catchall_d0

    throw v1
.end method

.method public static toggle()V
    .registers 8

    .line 82
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 83
    :try_start_3
    sget-object v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->context:Landroid/content/Context;

    if-eqz v1, :cond_56

    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->loaded:Z

    if-nez v1, :cond_c

    goto :goto_56

    .line 85
    :cond_c
    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->intent:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_16

    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->disableSaveFailed:Z

    if-nez v1, :cond_1f

    :cond_16
    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->intent:Z

    if-nez v1, :cond_1c

    move v1, v2

    goto :goto_1d

    :cond_1c
    move v1, v3

    :goto_1d
    sput-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->intent:Z

    .line 86
    :cond_1f
    sget-wide v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    const-wide/16 v6, 0x1

    add-long/2addr v4, v6

    sput-wide v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    .line 87
    sget-wide v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->gateEpoch:J

    add-long/2addr v4, v6

    sput-wide v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->gateEpoch:J

    .line 88
    sput-boolean v3, Lcom/hozonauto/multiwindow/collection/NavCollector;->latestGate:Z

    .line 89
    sput-boolean v3, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    .line 90
    sput-boolean v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    .line 91
    sget-object v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->QUEUE:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->clear()V

    .line 92
    const/4 v1, 0x0

    sput-object v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->health:Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;

    .line 93
    const-wide/16 v2, 0x0

    sput-wide v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastValidSample:J

    .line 94
    sput-object v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastSource:Ljava/lang/Long;

    .line 95
    sput-object v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->error:Ljava/lang/String;

    .line 96
    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->intent:Z

    if-eqz v1, :cond_48

    const-string v1, "\u6b63\u5728\u4fdd\u5b58\u9009\u62e9"

    goto :goto_4a

    :cond_48
    const-string v1, "\u6b63\u5728\u505c\u6b62"

    :goto_4a
    sput-object v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->detail:Ljava/lang/String;

    .line 97
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->ensureWriter()V

    .line 98
    sget-object v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 99
    monitor-exit v0

    .line 100
    return-void

    .line 83
    :cond_56
    :goto_56
    monitor-exit v0

    return-void

    .line 99
    :catchall_58
    move-exception v1

    monitor-exit v0
    :try_end_5a
    .catchall {:try_start_3 .. :try_end_5a} :catchall_58

    throw v1
.end method

.method private static verifyInput(Lcom/hozonauto/multiwindow/collection/NavSnapshot;Ljava/lang/Object;)V
    .registers 4

    .line 298
    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/NavCollector;->beginCopy(Lcom/hozonauto/multiwindow/collection/NavSnapshot;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->inputValid:Z

    return-void

    .line 299
    :cond_a
    :try_start_a
    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->verifyWorkerInput(Ljava/lang/Object;)V
    :try_end_d
    .catchall {:try_start_a .. :try_end_d} :catchall_11

    .line 301
    :goto_d
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->endCopy()V

    goto :goto_18

    .line 300
    :catchall_11
    move-exception p1

    :try_start_12
    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->inputValid:Z

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->captureFailure()V
    :try_end_17
    .catchall {:try_start_12 .. :try_end_17} :catchall_19

    goto :goto_d

    .line 302
    :goto_18
    return-void

    .line 301
    :catchall_19
    move-exception p0

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->endCopy()V

    throw p0
.end method

.method public static wrap(Ljava/lang/Runnable;Ljava/lang/Object;J)Ljava/lang/Runnable;
    .registers 24

    .line 204
    move-object/from16 v1, p0

    move-wide/from16 v2, p2

    .line 205
    nop

    .line 209
    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    :try_start_8
    sget-object v7, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v7
    :try_end_b
    .catchall {:try_start_8 .. :try_end_b} :catchall_d6

    .line 210
    :try_start_b
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    .line 211
    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    if-eqz v0, :cond_c7

    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryReady:Z

    if-eqz v0, :cond_c7

    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    if-nez v0, :cond_c7

    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->latestGate:Z

    if-eqz v0, :cond_c7

    const-wide/16 v10, 0x0

    cmp-long v0, v2, v10

    if-ltz v0, :cond_c7

    sget-wide v12, Lcom/hozonauto/multiwindow/collection/NavCollector;->gateEpoch:J

    cmp-long v0, v2, v12

    if-nez v0, :cond_c7

    sget-wide v12, Lcom/hozonauto/multiwindow/collection/NavCollector;->retryAt:J

    cmp-long v0, v8, v12

    if-ltz v0, :cond_c7

    sget-wide v12, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastCapture:J

    cmp-long v0, v12, v10

    if-eqz v0, :cond_43

    sget-wide v10, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastCapture:J

    sub-long v10, v8, v10

    const-wide/16 v12, 0x3e8

    cmp-long v0, v10, v12

    if-gez v0, :cond_43

    goto/16 :goto_c7

    .line 214
    :cond_43
    sget v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->outstandingCaptures:I

    const/4 v10, 0x4

    const-wide/16 v11, 0x1

    if-lt v0, v10, :cond_56

    sget-wide v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->dropped:J

    add-long/2addr v2, v11

    sput-wide v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->dropped:J

    invoke-static {v1, v5, v5}, Lcom/hozonauto/multiwindow/collection/NavCollector;->monitored(Ljava/lang/Runnable;Ljava/lang/Object;Lcom/hozonauto/multiwindow/collection/NavSnapshot;)Ljava/lang/Runnable;

    move-result-object v0

    monitor-exit v7

    .line 232
    nop

    .line 214
    return-object v0

    .line 215
    :cond_56
    sget v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->outstandingCaptures:I

    add-int/2addr v0, v4

    sput v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->outstandingCaptures:I
    :try_end_5b
    .catchall {:try_start_b .. :try_end_5b} :catchall_ce

    .line 216
    :try_start_5b
    sget v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->activeCopies:I

    add-int/2addr v0, v4

    sput v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->activeCopies:I
    :try_end_60
    .catchall {:try_start_5b .. :try_end_60} :catchall_c3

    .line 217
    :try_start_60
    sput-wide v8, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastCapture:J

    sget-wide v15, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    sget-wide v8, Lcom/hozonauto/multiwindow/collection/NavCollector;->sequence:J

    add-long v17, v8, v11

    sput-wide v17, Lcom/hozonauto/multiwindow/collection/NavCollector;->sequence:J

    .line 218
    monitor-exit v7
    :try_end_6b
    .catchall {:try_start_60 .. :try_end_6b} :catchall_bf

    .line 219
    :try_start_6b
    invoke-static/range {p1 .. p1}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->sourceTime(Ljava/lang/Object;)Ljava/lang/Long;

    move-result-object v0

    .line 220
    sget-object v7, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v7
    :try_end_72
    .catchall {:try_start_6b .. :try_end_72} :catchall_bb

    .line 221
    if-eqz v0, :cond_8b

    :try_start_74
    sget-object v8, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastSource:Ljava/lang/Long;

    if-eqz v8, :cond_86

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    sget-object v10, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastSource:Ljava/lang/Long;

    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    move-result-wide v10

    cmp-long v8, v8, v10

    if-lez v8, :cond_8b

    :cond_86
    move/from16 v19, v4

    goto :goto_8d

    .line 223
    :catchall_89
    move-exception v0

    goto :goto_b9

    .line 221
    :cond_8b
    move/from16 v19, v6

    .line 222
    :goto_8d
    sget-wide v8, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    cmp-long v8, v8, v15

    if-nez v8, :cond_99

    sget-boolean v8, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    if-eqz v8, :cond_99

    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastSource:Ljava/lang/Long;

    .line 223
    :cond_99
    monitor-exit v7
    :try_end_9a
    .catchall {:try_start_74 .. :try_end_9a} :catchall_89

    .line 224
    :try_start_9a
    new-instance v13, Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    move-object/from16 v14, p1

    invoke-direct/range {v13 .. v19}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;-><init>(Ljava/lang/Object;JJZ)V

    .line 225
    iput-wide v2, v13, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->gateEpoch:J

    .line 226
    if-eqz v0, :cond_ad

    iget-object v2, v13, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->sourceTime:Ljava/lang/Long;

    invoke-virtual {v0, v2}, Ljava/lang/Long;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_af

    :cond_ad
    iput-boolean v6, v13, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->inputValid:Z

    .line 227
    :cond_af
    move-object/from16 v14, p1

    invoke-static {v1, v14, v13}, Lcom/hozonauto/multiwindow/collection/NavCollector;->monitored(Ljava/lang/Runnable;Ljava/lang/Object;Lcom/hozonauto/multiwindow/collection/NavSnapshot;)Ljava/lang/Runnable;

    move-result-object v0
    :try_end_b5
    .catchall {:try_start_9a .. :try_end_b5} :catchall_bb

    .line 232
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->endCopy()V

    .line 227
    return-object v0

    .line 223
    :goto_b9
    :try_start_b9
    monitor-exit v7
    :try_end_ba
    .catchall {:try_start_b9 .. :try_end_ba} :catchall_89

    :try_start_ba
    throw v0
    :try_end_bb
    .catchall {:try_start_ba .. :try_end_bb} :catchall_bb

    .line 228
    :catchall_bb
    move-exception v0

    move v2, v4

    move v6, v2

    goto :goto_d8

    .line 218
    :catchall_bf
    move-exception v0

    move v2, v4

    move v6, v2

    goto :goto_d0

    :catchall_c3
    move-exception v0

    move v2, v6

    move v6, v4

    goto :goto_d0

    .line 213
    :cond_c7
    :goto_c7
    :try_start_c7
    invoke-static {v1, v5, v5}, Lcom/hozonauto/multiwindow/collection/NavCollector;->monitored(Ljava/lang/Runnable;Ljava/lang/Object;Lcom/hozonauto/multiwindow/collection/NavSnapshot;)Ljava/lang/Runnable;

    move-result-object v0

    monitor-exit v7
    :try_end_cc
    .catchall {:try_start_c7 .. :try_end_cc} :catchall_ce

    .line 232
    nop

    .line 213
    return-object v0

    .line 218
    :catchall_ce
    move-exception v0

    move v2, v6

    :goto_d0
    :try_start_d0
    monitor-exit v7
    :try_end_d1
    .catchall {:try_start_d0 .. :try_end_d1} :catchall_d4

    :try_start_d1
    throw v0
    :try_end_d2
    .catchall {:try_start_d1 .. :try_end_d2} :catchall_d2

    .line 228
    :catchall_d2
    move-exception v0

    goto :goto_d8

    .line 218
    :catchall_d4
    move-exception v0

    goto :goto_d0

    .line 228
    :catchall_d6
    move-exception v0

    move v2, v6

    .line 229
    :goto_d8
    if-eqz v6, :cond_e7

    :try_start_da
    sget-object v3, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v3
    :try_end_dd
    .catchall {:try_start_da .. :try_end_dd} :catchall_f4

    :try_start_dd
    sget v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->outstandingCaptures:I

    sub-int/2addr v0, v4

    sput v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->outstandingCaptures:I

    monitor-exit v3

    goto :goto_e7

    :catchall_e4
    move-exception v0

    monitor-exit v3
    :try_end_e6
    .catchall {:try_start_dd .. :try_end_e6} :catchall_e4

    :try_start_e6
    throw v0

    .line 230
    :cond_e7
    :goto_e7
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->captureFailure()V

    invoke-static {v1, v5, v5}, Lcom/hozonauto/multiwindow/collection/NavCollector;->monitored(Ljava/lang/Runnable;Ljava/lang/Object;Lcom/hozonauto/multiwindow/collection/NavSnapshot;)Ljava/lang/Runnable;

    move-result-object v0
    :try_end_ee
    .catchall {:try_start_e6 .. :try_end_ee} :catchall_f4

    .line 232
    if-eqz v2, :cond_f3

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->endCopy()V

    .line 230
    :cond_f3
    return-object v0

    .line 232
    :catchall_f4
    move-exception v0

    if-eqz v2, :cond_fa

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->endCopy()V

    .line 233
    :cond_fa
    throw v0
.end method

.method private static writerLoop()V
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 129
    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->loaded:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-nez v0, :cond_42

    .line 130
    nop

    .line 131
    nop

    .line 133
    :try_start_9
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->context:Landroid/content/Context;

    const-string v4, "nav_collection_v1"

    invoke-virtual {v0, v4, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->preferences:Landroid/content/SharedPreferences;

    .line 134
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->preferences:Landroid/content/SharedPreferences;

    const-string v4, "enabled_intent"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_1b
    .catchall {:try_start_9 .. :try_end_1b} :catchall_1d

    .line 135
    move-object v4, v2

    goto :goto_22

    :catchall_1d
    move-exception v0

    const-string v0, "\u8bbe\u7f6e\u8bfb\u53d6\u5931\u8d25\uff0c\u91c7\u96c6\u5df2\u505c\u6b62"

    move-object v4, v0

    move v0, v3

    .line 136
    :goto_22
    sget-object v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v5

    .line 137
    :try_start_25
    sput-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->loaded:Z

    sput-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->intent:Z

    if-eqz v0, :cond_2f

    if-nez v4, :cond_2f

    move v6, v1

    goto :goto_30

    :cond_2f
    move v6, v3

    :goto_30
    sput-boolean v6, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    .line 138
    sput-object v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->error:Ljava/lang/String;

    if-eqz v0, :cond_39

    const-string v0, "\u7b49\u5019SR\u6570\u636e"

    goto :goto_3b

    :cond_39
    const-string v0, "\u91c7\u96c6\u5df2\u5173\u95ed"

    :goto_3b
    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->detail:Ljava/lang/String;

    .line 139
    monitor-exit v5

    goto :goto_42

    :catchall_3f
    move-exception v0

    monitor-exit v5
    :try_end_41
    .catchall {:try_start_25 .. :try_end_41} :catchall_3f

    throw v0

    .line 142
    :cond_42
    :goto_42
    nop

    .line 143
    nop

    .line 144
    nop

    .line 145
    sget-object v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v4

    .line 146
    :goto_48
    :try_start_48
    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    if-nez v0, :cond_5e

    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->QUEUE:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5e

    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->health:Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;

    if-nez v0, :cond_5e

    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V

    goto :goto_48

    .line 147
    :cond_5e
    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    if-eqz v0, :cond_6a

    sget-wide v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->intent:Z

    move-wide v7, v5

    move v6, v0

    move-object v5, v2

    goto :goto_87

    .line 148
    :cond_6a
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->QUEUE:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    const-wide/16 v5, -0x1

    if-nez v0, :cond_80

    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->QUEUE:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;

    move-wide v7, v5

    move-object v5, v0

    move v6, v3

    goto :goto_87

    .line 149
    :cond_80
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->health:Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;

    sput-object v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->health:Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;

    move-wide v7, v5

    move-object v5, v0

    move v6, v3

    .line 150
    :goto_87
    monitor-exit v4
    :try_end_88
    .catchall {:try_start_48 .. :try_end_88} :catchall_1ca

    .line 151
    const-wide/16 v9, 0x0

    cmp-long v0, v7, v9

    const-wide/16 v11, 0x1

    if-ltz v0, :cond_f5

    .line 152
    nop

    .line 154
    :try_start_91
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->preferences:Landroid/content/SharedPreferences;

    if-nez v0, :cond_9f

    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->context:Landroid/content/Context;

    const-string v4, "nav_collection_v1"

    invoke-virtual {v0, v4, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->preferences:Landroid/content/SharedPreferences;

    .line 155
    :cond_9f
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v4, "enabled_intent"

    invoke-interface {v0, v4, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v0
    :try_end_af
    .catchall {:try_start_91 .. :try_end_af} :catchall_b0

    .line 156
    goto :goto_b2

    :catchall_b0
    move-exception v0

    move v0, v3

    .line 157
    :goto_b2
    sget-object v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v4

    .line 158
    :try_start_b5
    sget-wide v13, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    cmp-long v5, v13, v7

    if-eqz v5, :cond_bd

    monitor-exit v4

    goto :goto_42

    .line 159
    :cond_bd
    sput-boolean v3, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    .line 160
    if-eqz v6, :cond_c5

    if-eqz v0, :cond_c5

    move v5, v1

    goto :goto_c6

    :cond_c5
    move v5, v3

    :goto_c6
    sput-boolean v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    .line 161
    if-nez v6, :cond_ce

    if-nez v0, :cond_ce

    move v5, v1

    goto :goto_cf

    :cond_ce
    move v5, v3

    :goto_cf
    sput-boolean v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->disableSaveFailed:Z

    .line 162
    sput-wide v9, Lcom/hozonauto/multiwindow/collection/NavCollector;->retryAt:J

    .line 163
    if-nez v0, :cond_e4

    .line 164
    sget-wide v7, Lcom/hozonauto/multiwindow/collection/NavCollector;->failures:J

    add-long/2addr v7, v11

    sput-wide v7, Lcom/hozonauto/multiwindow/collection/NavCollector;->failures:J

    .line 165
    if-eqz v6, :cond_df

    const-string v0, "\u9009\u62e9\u672a\u4fdd\u5b58\uff0c\u91c7\u96c6\u5df2\u505c\u6b62"

    goto :goto_e1

    :cond_df
    const-string v0, "\u5df2\u505c\u6b62\uff0c\u672c\u6b21\u5173\u95ed\u672a\u4fdd\u5b58"

    :goto_e1
    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->error:Ljava/lang/String;

    goto :goto_ef

    .line 167
    :cond_e4
    sput-object v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->error:Ljava/lang/String;

    if-eqz v6, :cond_eb

    const-string v0, "\u7b49\u5019SR\u6570\u636e"

    goto :goto_ed

    :cond_eb
    const-string v0, "\u91c7\u96c6\u5df2\u5173\u95ed"

    :goto_ed
    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->detail:Ljava/lang/String;

    .line 169
    :goto_ef
    monitor-exit v4

    .line 170
    goto/16 :goto_42

    .line 169
    :catchall_f2
    move-exception v0

    monitor-exit v4
    :try_end_f4
    .catchall {:try_start_b5 .. :try_end_f4} :catchall_f2

    throw v0

    .line 172
    :cond_f5
    sget-object v6, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v6

    .line 173
    :try_start_f8
    iget-wide v7, v5, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->generation:J

    sget-wide v13, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    cmp-long v0, v7, v13

    if-nez v0, :cond_1c1

    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    if-eqz v0, :cond_1c1

    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryReady:Z

    if-eqz v0, :cond_1c1

    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    if-eqz v0, :cond_10f

    move-object v15, v2

    goto/16 :goto_1c2

    .line 174
    :cond_10f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    sget-wide v13, Lcom/hozonauto/multiwindow/collection/NavCollector;->retryAt:J

    cmp-long v0, v7, v13

    if-gez v0, :cond_121

    sget-wide v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->dropped:J

    add-long/2addr v4, v11

    sput-wide v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->dropped:J

    monitor-exit v6

    goto/16 :goto_42

    .line 175
    :cond_121
    monitor-exit v6
    :try_end_122
    .catchall {:try_start_f8 .. :try_end_122} :catchall_1c7

    .line 177
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    .line 178
    nop

    .line 179
    :try_start_127
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->STORE:Lcom/hozonauto/multiwindow/collection/NavLogStore;

    iget-object v4, v5, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->record:Ljava/lang/String;

    invoke-virtual {v0, v4}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->append(Ljava/lang/String;)V
    :try_end_12e
    .catchall {:try_start_127 .. :try_end_12e} :catchall_130

    .line 182
    move-object v0, v2

    goto :goto_142

    .line 180
    :catchall_130
    move-exception v0

    .line 181
    const-string v4, "low_space"

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_140

    const-string v0, "\u7a7a\u95f4\u4e0d\u8db3\uff0c\u91c7\u96c6\u6682\u505c"

    goto :goto_142

    :cond_140
    const-string v0, "\u65e0\u6cd5\u5199\u5165\uff0c\u7b49\u5f85\u91cd\u8bd5"

    .line 183
    :goto_142
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v13

    .line 184
    sget-object v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v4

    .line 186
    move-object v15, v2

    :try_start_14a
    iget-wide v1, v5, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->generation:J

    sget-wide v16, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    cmp-long v1, v1, v16

    if-nez v1, :cond_1b9

    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    if-eqz v1, :cond_1b9

    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryReady:Z

    if-eqz v1, :cond_1b9

    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    if-eqz v1, :cond_15f

    goto :goto_1b9

    .line 187
    :cond_15f
    if-eqz v0, :cond_177

    .line 188
    sget-wide v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->failures:J

    add-long/2addr v1, v11

    sput-wide v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->failures:J

    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->error:Ljava/lang/String;

    sput-wide v9, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastValidSample:J

    .line 189
    const-wide/16 v0, 0x7530

    add-long/2addr v13, v0

    sput-wide v13, Lcom/hozonauto/multiwindow/collection/NavCollector;->retryAt:J

    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->QUEUE:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    sput-object v15, Lcom/hozonauto/multiwindow/collection/NavCollector;->health:Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;

    goto :goto_1b4

    .line 191
    :cond_177
    sput-object v15, Lcom/hozonauto/multiwindow/collection/NavCollector;->error:Ljava/lang/String;

    sput-wide v9, Lcom/hozonauto/multiwindow/collection/NavCollector;->retryAt:J

    .line 192
    iget-boolean v0, v5, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->healthOnly:Z

    if-eqz v0, :cond_184

    monitor-exit v4

    move-object v2, v15

    const/4 v1, 0x1

    goto/16 :goto_42

    .line 193
    :cond_184
    sput-wide v13, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastWrite:J

    iget-wide v0, v5, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->sequence:J

    sput-wide v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastReceiptSequence:J

    sput-wide v6, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastReceiptStart:J

    .line 194
    iget-boolean v0, v5, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->valid:Z

    if-eqz v0, :cond_1ae

    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->latestGate:Z

    if-eqz v0, :cond_1ae

    iget-wide v0, v5, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->gateEpoch:J

    sget-wide v6, Lcom/hozonauto/multiwindow/collection/NavCollector;->gateEpoch:J

    cmp-long v0, v0, v6

    if-nez v0, :cond_1ae

    iget-wide v0, v5, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->callbackMs:J

    sub-long/2addr v13, v0

    const-wide/16 v0, 0xbb8

    cmp-long v0, v13, v0

    if-gtz v0, :cond_1ae

    .line 195
    iget-wide v0, v5, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->callbackMs:J

    sput-wide v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastValidSample:J

    const-string v0, "\u91c7\u96c6\u4e2d"

    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->detail:Ljava/lang/String;

    goto :goto_1b4

    .line 196
    :cond_1ae
    sput-wide v9, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastValidSample:J

    const-string v0, "\u6570\u636e\u8d28\u91cf\u4e0d\u8db3\u6216\u5df2\u8fc7\u671f"

    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->detail:Ljava/lang/String;

    .line 198
    :goto_1b4
    monitor-exit v4

    .line 199
    move-object v2, v15

    const/4 v1, 0x1

    goto/16 :goto_42

    .line 186
    :cond_1b9
    :goto_1b9
    monitor-exit v4

    move-object v2, v15

    const/4 v1, 0x1

    goto/16 :goto_42

    .line 198
    :catchall_1be
    move-exception v0

    monitor-exit v4
    :try_end_1c0
    .catchall {:try_start_14a .. :try_end_1c0} :catchall_1be

    throw v0

    .line 173
    :cond_1c1
    move-object v15, v2

    :goto_1c2
    :try_start_1c2
    monitor-exit v6

    move-object v2, v15

    const/4 v1, 0x1

    goto/16 :goto_42

    .line 175
    :catchall_1c7
    move-exception v0

    monitor-exit v6
    :try_end_1c9
    .catchall {:try_start_1c2 .. :try_end_1c9} :catchall_1c7

    throw v0

    .line 150
    :catchall_1ca
    move-exception v0

    :try_start_1cb
    monitor-exit v4
    :try_end_1cc
    .catchall {:try_start_1cb .. :try_end_1cc} :catchall_1ca

    throw v0
.end method
