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

.field private static final DIAG_ACTIVE:[[J

.field private static final DIAG_EVENTS:[[J

.field private static final DIAG_WRITE:[J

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

.field private static diagErrors:J

.field private static diagHead:I

.field private static diagOmittedRecords:J

.field private static diagOrdinal:J

.field private static diagOverwritten:J

.field private static diagSize:I

.field private static diagSlotOverflow:J

.field private static diagToken:J

.field private static diagWriteBefore:J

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

.field private static probePending:Z

.field private static probePendingGeneration:J

.field private static probeWake:Ljava/lang/Runnable;

.field private static retryAt:J

.field private static savePending:Z

.field private static sequence:J

.field private static final stateTimes:[J

.field private static final stateValues:[Ljava/lang/Integer;

.field private static workerCount:J

.field private static writer:Ljava/lang/Thread;


# direct methods
.method static constructor <clinit>()V
    .registers 5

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

    .line 29
    const-wide/16 v0, -0x1

    sput-wide v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->probePendingGeneration:J

    .line 36
    const/4 v0, 0x2

    new-array v1, v0, [I

    const/4 v2, 0x1

    const/16 v3, 0xf

    aput v3, v1, v2

    const/4 v3, 0x0

    const/16 v4, 0x100

    aput v4, v1, v3

    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[J

    sput-object v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_EVENTS:[[J

    .line 37
    new-array v0, v0, [I

    const/4 v1, 0x3

    aput v1, v0, v2

    const/16 v1, 0x40

    aput v1, v0, v3

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[J

    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_ACTIVE:[[J

    .line 38
    const/16 v0, 0x10

    new-array v0, v0, [J

    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_WRITE:[J

    .line 42
    const-string v0, "\u8bfb\u53d6\u8bbe\u7f6e"

    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->detail:Ljava/lang/String;

    .line 43
    const/4 v0, 0x4

    new-array v1, v0, [Ljava/lang/Integer;

    sput-object v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->stateValues:[Ljava/lang/Integer;

    .line 44
    new-array v0, v0, [J

    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->stateTimes:[J

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/Object;
    .registers 1

    .line 10
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$1000()J
    .registers 2

    .line 10
    sget-wide v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    return-wide v0
.end method

.method static synthetic access$102(Z)Z
    .registers 1

    .line 10
    sput-boolean p0, Lcom/hozonauto/multiwindow/collection/NavCollector;->probePending:Z

    return p0
.end method

.method static synthetic access$1100(Lcom/hozonauto/multiwindow/collection/NavSnapshot;)J
    .registers 3

    .line 10
    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagnosticEnter(Lcom/hozonauto/multiwindow/collection/NavSnapshot;)J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic access$1200(JIJJ)V
    .registers 7

    .line 10
    invoke-static/range {p0 .. p6}, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagnosticPhase(JIJJ)V

    return-void
.end method

.method static synthetic access$1300(Lcom/hozonauto/multiwindow/collection/NavSnapshot;Ljava/lang/Object;)V
    .registers 2

    .line 10
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/collection/NavCollector;->verifyInput(Lcom/hozonauto/multiwindow/collection/NavSnapshot;Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$1400()Ljava/lang/ThreadLocal;
    .registers 1

    .line 10
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->CURRENT:Ljava/lang/ThreadLocal;

    return-object v0
.end method

.method static synthetic access$1500(JZ)V
    .registers 3

    .line 10
    invoke-static {p0, p1, p2}, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagnosticExit(JZ)V

    return-void
.end method

.method static synthetic access$1600(Lcom/hozonauto/multiwindow/collection/NavSnapshot;)V
    .registers 1

    .line 10
    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/NavCollector;->complete(Lcom/hozonauto/multiwindow/collection/NavSnapshot;)V

    return-void
.end method

.method static synthetic access$1710()I
    .registers 2

    .line 10
    sget v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->outstandingCaptures:I

    add-int/lit8 v1, v0, -0x1

    sput v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->outstandingCaptures:I

    return v0
.end method

.method static synthetic access$200()V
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

.method static synthetic access$300(Ljava/lang/String;)V
    .registers 1

    .line 10
    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/NavCollector;->fail(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400()I
    .registers 1

    .line 10
    sget v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->activeWorkers:I

    return v0
.end method

.method static synthetic access$408()I
    .registers 2

    .line 10
    sget v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->activeWorkers:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->activeWorkers:I

    return v0
.end method

.method static synthetic access$410()I
    .registers 2

    .line 10
    sget v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->activeWorkers:I

    add-int/lit8 v1, v0, -0x1

    sput v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->activeWorkers:I

    return v0
.end method

.method static synthetic access$500()Z
    .registers 1

    .line 10
    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    return v0
.end method

.method static synthetic access$600()Z
    .registers 1

    .line 10
    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryReady:Z

    return v0
.end method

.method static synthetic access$700()Z
    .registers 1

    .line 10
    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    return v0
.end method

.method static synthetic access$808()J
    .registers 4

    .line 10
    sget-wide v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->workerCount:J

    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    sput-wide v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->workerCount:J

    return-wide v0
.end method

.method static synthetic access$900()J
    .registers 2

    .line 10
    sget-wide v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->overlapEpoch:J

    return-wide v0
.end method

.method static synthetic access$908()J
    .registers 4

    .line 10
    sget-wide v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->overlapEpoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    sput-wide v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->overlapEpoch:J

    return-wide v0
.end method

.method static appendDiagnostics(Ljava/lang/String;IJZ)Ljava/lang/String;
    .registers 27

    .line 611
    move-object/from16 v1, p0

    const-wide/16 v2, 0x1

    :try_start_4
    sget-object v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v4
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_2ac

    .line 612
    :try_start_7
    const-string v0, "}\n"

    invoke-virtual {v1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    const/4 v0, 0x2

    goto :goto_12

    :cond_11
    const/4 v0, -0x1

    .line 613
    :goto_12
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    sub-int v6, p1, v6

    const/16 v7, 0x1800

    invoke-static {v7, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 614
    if-gez v0, :cond_27

    sget-wide v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagOmittedRecords:J

    add-long/2addr v5, v2

    sput-wide v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagOmittedRecords:J

    monitor-exit v4

    return-object v1

    .line 615
    :cond_27
    const/4 v7, 0x0

    if-nez p4, :cond_a4

    .line 616
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, ",\"diagnostics\":{\"v\":1,\"last\":"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-wide v8, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagOrdinal:J

    invoke-virtual {v5, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, ",\"lost\":"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-wide v8, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagOverwritten:J

    invoke-virtual {v5, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, ",\"slots\":"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-wide v8, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagSlotOverflow:J

    invoke-virtual {v5, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, ",\"omit\":"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-wide v8, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagOmittedRecords:J

    invoke-virtual {v5, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, ",\"err\":"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-wide v8, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagErrors:J

    invoke-virtual {v5, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, "}"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 619
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v8

    if-le v8, v6, :cond_82

    sget-wide v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagOmittedRecords:J

    add-long/2addr v5, v2

    sput-wide v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagOmittedRecords:J

    monitor-exit v4

    return-object v1

    .line 620
    :cond_82
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v8

    sub-int/2addr v8, v0

    invoke-virtual {v1, v7, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "}\n"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    monitor-exit v4

    return-object v0

    .line 622
    :cond_a4
    const/16 v8, 0x4b0

    if-ge v6, v8, :cond_af

    sget-wide v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagOmittedRecords:J

    add-long/2addr v5, v2

    sput-wide v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagOmittedRecords:J

    monitor-exit v4

    return-object v1

    .line 623
    :cond_af
    nop

    .line 624
    sget-object v8, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_ACTIVE:[[J

    array-length v9, v8

    move v10, v7

    move v11, v10

    :goto_b5
    const-wide/16 v12, 0x0

    if-ge v10, v9, :cond_c6

    aget-object v14, v8, v10

    aget-wide v14, v14, v7

    cmp-long v12, v14, v12

    if-eqz v12, :cond_c3

    add-int/lit8 v11, v11, 0x1

    :cond_c3
    add-int/lit8 v10, v10, 0x1

    goto :goto_b5

    .line 625
    :cond_c6
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 626
    nop

    .line 627
    sget-object v9, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_ACTIVE:[[J

    array-length v10, v9
    :try_end_cf
    .catchall {:try_start_7 .. :try_end_cf} :catchall_2a2

    move v14, v7

    move v15, v14

    :goto_d1
    move-wide/from16 v16, v2

    const/16 v2, 0x400

    const/16 v3, 0x2c

    const/16 v18, 0x1

    if-ge v14, v10, :cond_139

    :try_start_db
    aget-object v19, v9, v14

    aget-wide v20, v19, v7

    cmp-long v20, v20, v12

    if-eqz v20, :cond_130

    .line 628
    const/16 v20, 0x2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "["

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget-wide v12, v19, v7

    invoke-virtual {v5, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v12, ","

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget-wide v12, v19, v18

    invoke-virtual {v5, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v12, ","

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget-wide v12, v19, v20

    invoke-virtual {v5, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v12, "]"

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 629
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->length()I

    move-result v12

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v13

    add-int/2addr v12, v13

    if-le v12, v2, :cond_124

    goto :goto_139

    .line 630
    :cond_124
    add-int/lit8 v2, v15, 0x1

    if-eqz v15, :cond_12b

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_12b
    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v15, v2

    goto :goto_132

    .line 627
    :cond_130
    const/16 v20, 0x2

    :goto_132
    add-int/lit8 v14, v14, 0x1

    move-wide/from16 v2, v16

    const-wide/16 v12, 0x0

    goto :goto_d1

    .line 632
    :cond_139
    :goto_139
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 633
    nop

    .line 634
    const/16 v9, 0x5d

    if-eqz p4, :cond_1a8

    move v10, v7

    move v12, v10

    :goto_145
    sget v13, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagSize:I

    if-ge v10, v13, :cond_1a6

    .line 635
    sget v13, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagHead:I

    add-int/lit8 v13, v13, -0x1

    sub-int/2addr v13, v10

    sget-object v14, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_EVENTS:[[J

    array-length v14, v14

    add-int/2addr v13, v14

    sget-object v14, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_EVENTS:[[J

    array-length v14, v14

    rem-int/2addr v13, v14

    .line 636
    sget-object v14, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_EVENTS:[[J

    aget-object v13, v14, v13

    .line 637
    new-instance v14, Ljava/lang/StringBuilder;

    const-string v7, "["

    invoke-direct {v14, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 638
    const/4 v7, 0x0

    :goto_162
    array-length v2, v13

    if-ge v7, v2, :cond_178

    if-eqz v7, :cond_16a

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_16a
    .catchall {:try_start_db .. :try_end_16a} :catchall_2a0

    :cond_16a
    move-object v2, v4

    :try_start_16b
    aget-wide v3, v13, v7

    invoke-virtual {v14, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    add-int/lit8 v7, v7, 0x1

    move-object v4, v2

    const/16 v2, 0x400

    const/16 v3, 0x2c

    goto :goto_162

    .line 639
    :cond_178
    move-object v2, v4

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 641
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    add-int/2addr v3, v4

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    add-int/2addr v3, v4

    const/16 v4, 0x400

    add-int/2addr v3, v4

    if-le v3, v6, :cond_190

    goto :goto_1aa

    .line 642
    :cond_190
    add-int/lit8 v3, v12, 0x1

    if-eqz v12, :cond_199

    const/16 v7, 0x2c

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_199
    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 634
    add-int/lit8 v10, v10, 0x1

    move v7, v4

    move-object v4, v2

    move v2, v7

    move v12, v3

    const/16 v3, 0x2c

    const/4 v7, 0x0

    goto :goto_145

    :cond_1a6
    move-object v2, v4

    goto :goto_1aa

    :cond_1a8
    move-object v2, v4

    const/4 v12, 0x0

    .line 644
    :goto_1aa
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, ",\"diagnostics\":{\"v\":1,\"worker\":"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-wide/from16 v13, p2

    invoke-virtual {v3, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",\"last\":"

    .line 645
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-wide v13, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagOrdinal:J

    invoke-virtual {v3, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",\"retained\":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagSize:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",\"overwritten\":"

    .line 646
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-wide v13, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagOverwritten:J

    invoke-virtual {v3, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",\"omitted\":"

    .line 647
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-eqz p4, :cond_1e7

    sget v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagSize:I

    sub-int/2addr v4, v12

    goto :goto_1e9

    :cond_1e7
    sget v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagSize:I

    :goto_1e9
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",\"slot_overflow\":"

    .line 648
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-wide v12, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagSlotOverflow:J

    invoke-virtual {v3, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",\"errors\":"

    .line 649
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-wide v12, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagErrors:J

    invoke-virtual {v3, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",\"records_omitted\":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-wide v12, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagOmittedRecords:J

    invoke-virtual {v3, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",\"unknown_active\":"

    .line 650
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->activeWorkers:I

    sub-int/2addr v4, v11

    const/4 v7, 0x0

    invoke-static {v7, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",\"active_omitted\":"

    .line 651
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sub-int/2addr v11, v15

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",\"active\":["

    .line 652
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 653
    if-eqz p4, :cond_26a

    .line 654
    const-string v4, ",\"order\":\"newest_first\",\"events\":["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "],\"write\":["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 655
    const/4 v7, 0x0

    :goto_24e
    sget-object v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_WRITE:[J

    array-length v4, v4

    if-ge v7, v4, :cond_267

    if-eqz v7, :cond_25b

    const/16 v4, 0x2c

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_25d

    :cond_25b
    const/16 v4, 0x2c

    :goto_25d
    sget-object v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_WRITE:[J

    aget-wide v10, v5, v7

    invoke-virtual {v3, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    add-int/lit8 v7, v7, 0x1

    goto :goto_24e

    .line 656
    :cond_267
    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 658
    :cond_26a
    const/16 v4, 0x7d

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 659
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-le v4, v6, :cond_27d

    sget-wide v3, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagOmittedRecords:J

    add-long v3, v3, v16

    sput-wide v3, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagOmittedRecords:J

    monitor-exit v2

    return-object v1

    .line 660
    :cond_27d
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    sub-int/2addr v5, v0

    const/4 v7, 0x0

    invoke-virtual {v1, v7, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "}\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    monitor-exit v2

    return-object v0

    .line 661
    :catchall_2a0
    move-exception v0

    goto :goto_2a5

    :catchall_2a2
    move-exception v0

    move-wide/from16 v16, v2

    :goto_2a5
    move-object v2, v4

    :goto_2a6
    monitor-exit v2
    :try_end_2a7
    .catchall {:try_start_16b .. :try_end_2a7} :catchall_2aa

    :try_start_2a7
    throw v0
    :try_end_2a8
    .catchall {:try_start_2a7 .. :try_end_2a8} :catchall_2a8

    .line 662
    :catchall_2a8
    move-exception v0

    goto :goto_2af

    .line 661
    :catchall_2aa
    move-exception v0

    goto :goto_2a6

    .line 662
    :catchall_2ac
    move-exception v0

    move-wide/from16 v16, v2

    :goto_2af
    sget-object v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v2

    :try_start_2b2
    sget-wide v3, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagErrors:J

    add-long v3, v3, v16

    sput-wide v3, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagErrors:J

    sget-wide v3, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagOmittedRecords:J

    add-long v3, v3, v16

    sput-wide v3, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagOmittedRecords:J

    monitor-exit v2

    return-object v1

    :catchall_2c0
    move-exception v0

    monitor-exit v2
    :try_end_2c2
    .catchall {:try_start_2b2 .. :try_end_2c2} :catchall_2c0

    throw v0
.end method

.method private static appendSteering(J)V
    .registers 12

    .line 248
    nop

    .line 249
    nop

    .line 251
    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_4
    sget-object v3, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v3
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_83

    .line 252
    :try_start_7
    sget-wide v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    cmp-long v0, p0, v4

    if-nez v0, :cond_7b

    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    if-eqz v0, :cond_7b

    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryReady:Z

    if-eqz v0, :cond_7b

    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    if-eqz v0, :cond_1a

    goto :goto_7b

    .line 253
    :cond_1a
    monitor-exit v3
    :try_end_1b
    .catchall {:try_start_7 .. :try_end_1b} :catchall_7f

    .line 254
    :try_start_1b
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->STORE:Lcom/hozonauto/multiwindow/collection/NavLogStore;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->sessionId()Ljava/lang/String;

    move-result-object v3

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    move-wide v4, p0

    invoke-static/range {v3 .. v9}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->record(Ljava/lang/String;JJJ)Lcom/hozonauto/multiwindow/collection/SteeringProbe$Emission;

    move-result-object v1
    :try_end_2a
    .catchall {:try_start_1b .. :try_end_2a} :catchall_83

    .line 255
    if-nez v1, :cond_35

    .line 265
    if-eqz v1, :cond_33

    :try_start_2e
    invoke-static {v1, v2, v2}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->written(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Emission;ZZ)V
    :try_end_31
    .catchall {:try_start_2e .. :try_end_31} :catchall_32

    goto :goto_33

    .line 266
    :catchall_32
    move-exception v0

    :cond_33
    :goto_33
    nop

    .line 255
    return-void

    .line 256
    :cond_35
    :try_start_35
    sget-object p0, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter p0
    :try_end_38
    .catchall {:try_start_35 .. :try_end_38} :catchall_83

    .line 257
    :try_start_38
    sget-wide v6, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    cmp-long p1, v4, v6

    if-nez p1, :cond_6d

    sget-boolean p1, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    if-eqz p1, :cond_6d

    sget-boolean p1, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryReady:Z

    if-eqz p1, :cond_6d

    sget-boolean p1, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    if-eqz p1, :cond_4b

    goto :goto_6d

    .line 258
    :cond_4b
    monitor-exit p0
    :try_end_4c
    .catchall {:try_start_38 .. :try_end_4c} :catchall_77

    .line 259
    :try_start_4c
    invoke-static {v1}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->currentEmission(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Emission;)Z

    move-result p0
    :try_end_50
    .catchall {:try_start_4c .. :try_end_50} :catchall_83

    if-nez p0, :cond_5b

    .line 265
    if-eqz v1, :cond_59

    :try_start_54
    invoke-static {v1, v2, v2}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->written(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Emission;ZZ)V
    :try_end_57
    .catchall {:try_start_54 .. :try_end_57} :catchall_58

    goto :goto_59

    .line 266
    :catchall_58
    move-exception v0

    :cond_59
    :goto_59
    nop

    .line 259
    return-void

    .line 260
    :cond_5b
    nop

    .line 261
    const/4 p0, 0x1

    :try_start_5d
    sget-object p1, Lcom/hozonauto/multiwindow/collection/NavCollector;->STORE:Lcom/hozonauto/multiwindow/collection/NavLogStore;

    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Emission;->text:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->append(Ljava/lang/String;)V
    :try_end_64
    .catchall {:try_start_5d .. :try_end_64} :catchall_6b

    .line 262
    nop

    .line 265
    if-eqz v1, :cond_8d

    :try_start_67
    invoke-static {v1, p0, p0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->written(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Emission;ZZ)V
    :try_end_6a
    .catchall {:try_start_67 .. :try_end_6a} :catchall_8b

    goto :goto_8d

    .line 263
    :catchall_6b
    move-exception v0

    goto :goto_85

    .line 257
    :cond_6d
    :goto_6d
    :try_start_6d
    monitor-exit p0
    :try_end_6e
    .catchall {:try_start_6d .. :try_end_6e} :catchall_77

    .line 265
    if-eqz v1, :cond_75

    :try_start_70
    invoke-static {v1, v2, v2}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->written(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Emission;ZZ)V
    :try_end_73
    .catchall {:try_start_70 .. :try_end_73} :catchall_74

    goto :goto_75

    .line 266
    :catchall_74
    move-exception v0

    :cond_75
    :goto_75
    nop

    .line 257
    return-void

    .line 258
    :catchall_77
    move-exception v0

    move-object p1, v0

    :try_start_79
    monitor-exit p0
    :try_end_7a
    .catchall {:try_start_79 .. :try_end_7a} :catchall_77

    :try_start_7a
    throw p1
    :try_end_7b
    .catchall {:try_start_7a .. :try_end_7b} :catchall_83

    .line 252
    :cond_7b
    :goto_7b
    :try_start_7b
    monitor-exit v3

    .line 265
    nop

    .line 266
    nop

    .line 252
    return-void

    .line 253
    :catchall_7f
    move-exception v0

    move-object p0, v0

    monitor-exit v3
    :try_end_82
    .catchall {:try_start_7b .. :try_end_82} :catchall_7f

    :try_start_82
    throw p0
    :try_end_83
    .catchall {:try_start_82 .. :try_end_83} :catchall_83

    .line 263
    :catchall_83
    move-exception v0

    move p0, v2

    .line 265
    :goto_85
    if-eqz v1, :cond_8d

    :try_start_87
    invoke-static {v1, p0, v2}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->written(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Emission;ZZ)V
    :try_end_8a
    .catchall {:try_start_87 .. :try_end_8a} :catchall_8b

    goto :goto_8d

    .line 266
    :catchall_8b
    move-exception v0

    .line 267
    goto :goto_8e

    .line 266
    :cond_8d
    :goto_8d
    nop

    .line 268
    :goto_8e
    return-void
.end method

.method private static beginCopy(Lcom/hozonauto/multiwindow/collection/NavSnapshot;)Z
    .registers 6

    .line 390
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 391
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

    .line 392
    :cond_1a
    sget p0, Lcom/hozonauto/multiwindow/collection/NavCollector;->activeCopies:I

    const/4 v1, 0x1

    add-int/2addr p0, v1

    sput p0, Lcom/hozonauto/multiwindow/collection/NavCollector;->activeCopies:I

    monitor-exit v0

    return v1

    .line 391
    :cond_22
    :goto_22
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 393
    :catchall_25
    move-exception p0

    monitor-exit v0
    :try_end_27
    .catchall {:try_start_5 .. :try_end_27} :catchall_25

    throw p0
.end method

.method private static captureFailure()V
    .registers 5

    .line 444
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

    .line 445
    return-void

    .line 444
    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw v1
.end method

.method public static captureOutput(Ljava/lang/Object;)V
    .registers 10

    .line 458
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->CURRENT:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    .line 459
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagnosticCurrent()J

    move-result-wide v2

    .line 460
    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x0

    const/16 v4, 0xa

    invoke-static/range {v2 .. v8}, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagnosticPhase(JIJJ)V

    .line 461
    invoke-static {v1}, Lcom/hozonauto/multiwindow/collection/NavCollector;->beginCopy(Lcom/hozonauto/multiwindow/collection/NavSnapshot;)Z

    move-result v0

    if-nez v0, :cond_26

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x0

    const/16 v4, 0xb

    invoke-static/range {v2 .. v8}, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagnosticPhase(JIJJ)V

    return-void

    .line 463
    :cond_26
    const/4 v4, 0x0

    const/4 v0, 0x1

    :try_start_28
    iput-boolean v0, v1, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionOutputObserved:Z

    .line 464
    iget v5, v1, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionCalls:I

    if-ne v5, v0, :cond_33

    iget-object v5, v1, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionEnvironment:Ljava/lang/Object;

    if-ne v5, p0, :cond_33

    goto :goto_34

    :cond_33
    move v0, v4

    :goto_34
    iput-boolean v0, v1, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionOutputMatches:Z

    .line 465
    invoke-virtual {v1, p0}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->output(Ljava/lang/Object;)V
    :try_end_39
    .catchall {:try_start_28 .. :try_end_39} :catchall_3a

    goto :goto_40

    .line 467
    :catchall_3a
    move-exception v0

    :try_start_3b
    iput-boolean v4, v1, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->outputValid:Z

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->captureFailure()V
    :try_end_40
    .catchall {:try_start_3b .. :try_end_40} :catchall_4d

    .line 468
    :goto_40
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->endCopy()V

    const-wide/16 v5, 0x1

    const-wide/16 v7, 0x0

    const/16 v4, 0xb

    invoke-static/range {v2 .. v8}, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagnosticPhase(JIJJ)V

    .line 469
    return-void

    .line 468
    :catchall_4d
    move-exception v0

    move-object p0, v0

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->endCopy()V

    const-wide/16 v5, 0x1

    const-wide/16 v7, 0x0

    const/16 v4, 0xb

    invoke-static/range {v2 .. v8}, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagnosticPhase(JIJJ)V

    throw p0
.end method

.method private static complete(Lcom/hozonauto/multiwindow/collection/NavSnapshot;)V
    .registers 16

    .line 430
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->finishMs:J

    .line 431
    sget-object v14, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v14
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_67

    .line 432
    :try_start_9
    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    if-eqz v1, :cond_62

    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryReady:Z

    if-eqz v1, :cond_62

    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    if-nez v1, :cond_62

    iget-wide v1, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->generation:J

    sget-wide v3, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    cmp-long v1, v1, v3

    if-eqz v1, :cond_1e

    goto :goto_62

    .line 433
    :cond_1e
    sget-object v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->STORE:Lcom/hozonauto/multiwindow/collection/NavLogStore;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->sessionId()Ljava/lang/String;

    move-result-object v1

    sget-wide v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->dropped:J

    sget-wide v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->failures:J

    sget-wide v6, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastReceiptSequence:J

    sget-wide v8, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastReceiptStart:J

    sget-wide v10, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastWrite:J

    iget-wide v12, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->finishMs:J

    move-object v0, p0

    invoke-virtual/range {v0 .. v13}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->encode(Ljava/lang/String;JJJJJJ)Ljava/lang/String;

    move-result-object v1

    .line 434
    sget-object v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->QUEUE:Ljava/util/ArrayDeque;

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->size()I

    move-result v2

    const/4 v3, 0x4

    if-ne v2, v3, :cond_4a

    sget-object v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->QUEUE:Ljava/util/ArrayDeque;

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    sget-wide v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->dropped:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    sput-wide v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->dropped:J

    .line 435
    :cond_4a
    sget-object v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->QUEUE:Ljava/util/ArrayDeque;

    new-instance v3, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;

    invoke-direct {v3, p0, v1}, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;-><init>(Lcom/hozonauto/multiwindow/collection/NavSnapshot;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 436
    sget-wide v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    sput-wide v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->probePendingGeneration:J

    .line 437
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 438
    monitor-exit v14
    :try_end_5e
    .catchall {:try_start_9 .. :try_end_5e} :catchall_64

    .line 439
    :try_start_5e
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->wakeProbe()V
    :try_end_61
    .catchall {:try_start_5e .. :try_end_61} :catchall_67

    .line 440
    goto :goto_6b

    .line 432
    :cond_62
    :goto_62
    :try_start_62
    monitor-exit v14

    return-void

    .line 438
    :catchall_64
    move-exception v0

    monitor-exit v14
    :try_end_66
    .catchall {:try_start_62 .. :try_end_66} :catchall_64

    :try_start_66
    throw v0
    :try_end_67
    .catchall {:try_start_66 .. :try_end_67} :catchall_67

    .line 440
    :catchall_67
    move-exception v0

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->captureFailure()V

    .line 441
    :goto_6b
    return-void
.end method

.method private static diagnosticBits()J
    .registers 3

    .line 513
    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->loaded:Z

    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->intent:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_9

    const/4 v1, 0x2

    goto :goto_a

    :cond_9
    move v1, v2

    :goto_a
    or-int/2addr v0, v1

    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    if-eqz v1, :cond_11

    const/4 v1, 0x4

    goto :goto_12

    :cond_11
    move v1, v2

    :goto_12
    or-int/2addr v0, v1

    .line 514
    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryReady:Z

    if-eqz v1, :cond_1a

    const/16 v1, 0x8

    goto :goto_1b

    :cond_1a
    move v1, v2

    :goto_1b
    or-int/2addr v0, v1

    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    if-eqz v1, :cond_23

    const/16 v1, 0x10

    goto :goto_24

    :cond_23
    move v1, v2

    :goto_24
    or-int/2addr v0, v1

    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->latestGate:Z

    if-eqz v1, :cond_2b

    const/16 v2, 0x20

    :cond_2b
    or-int/2addr v0, v2

    int-to-long v0, v0

    .line 513
    return-wide v0
.end method

.method private static diagnosticCurrent()J
    .registers 18

    .line 552
    const-wide/16 v1, 0x0

    :try_start_2
    sget-object v3, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v3
    :try_end_5
    .catchall {:try_start_2 .. :try_end_5} :catchall_41

    .line 553
    :try_start_5
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getId()J

    move-result-wide v4

    .line 554
    nop

    .line 555
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_ACTIVE:[[J

    array-length v6, v0

    const/4 v7, 0x0

    move-wide v10, v1

    move-wide v12, v10

    move v8, v7

    move v9, v8

    :goto_16
    if-ge v8, v6, :cond_37

    aget-object v14, v0, v8

    aget-wide v15, v14, v7

    cmp-long v15, v15, v1

    if-eqz v15, :cond_34

    .line 556
    add-int/lit8 v9, v9, 0x1

    .line 557
    const/4 v15, 0x1

    aget-wide v15, v14, v15

    cmp-long v15, v15, v4

    if-nez v15, :cond_34

    const/4 v15, 0x2

    aget-wide v16, v14, v15

    cmp-long v16, v16, v12

    if-lez v16, :cond_34

    aget-wide v10, v14, v7

    aget-wide v12, v14, v15

    .line 555
    :cond_34
    add-int/lit8 v8, v8, 0x1

    goto :goto_16

    .line 560
    :cond_37
    sget v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->activeWorkers:I

    if-le v0, v9, :cond_3c

    move-wide v10, v1

    :cond_3c
    monitor-exit v3

    return-wide v10

    .line 561
    :catchall_3e
    move-exception v0

    monitor-exit v3
    :try_end_40
    .catchall {:try_start_5 .. :try_end_40} :catchall_3e

    :try_start_40
    throw v0
    :try_end_41
    .catchall {:try_start_40 .. :try_end_41} :catchall_41

    .line 562
    :catchall_41
    move-exception v0

    sget-object v3, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v3

    :try_start_45
    sget-wide v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagErrors:J

    const-wide/16 v6, 0x1

    add-long/2addr v4, v6

    sput-wide v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagErrors:J

    monitor-exit v3

    return-wide v1

    :catchall_4e
    move-exception v0

    monitor-exit v3
    :try_end_50
    .catchall {:try_start_45 .. :try_end_50} :catchall_4e

    throw v0
.end method

.method private static diagnosticEnter(Lcom/hozonauto/multiwindow/collection/NavSnapshot;)J
    .registers 21

    .line 525
    move-object/from16 v0, p0

    const-wide/16 v1, 0x1

    const-wide/16 v3, 0x0

    :try_start_6
    sget-boolean v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    if-eqz v5, :cond_a9

    sget-boolean v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryReady:Z

    if-eqz v5, :cond_a9

    sget-boolean v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    if-eqz v5, :cond_14

    goto/16 :goto_a9

    .line 526
    :cond_14
    sget-wide v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagToken:J

    const-wide v7, 0x7fffffffffffffffL

    cmp-long v5, v5, v7

    if-nez v5, :cond_25

    sget-wide v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagErrors:J

    add-long/2addr v5, v1

    sput-wide v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagErrors:J

    return-wide v3

    .line 527
    :cond_25
    sget-wide v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagToken:J

    add-long v7, v5, v1

    sput-wide v7, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagToken:J

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Thread;->getId()J

    move-result-wide v5

    .line 528
    nop

    .line 529
    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v11, -0x1

    move v12, v9

    move v13, v10

    :goto_39
    sget-object v14, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_ACTIVE:[[J

    array-length v14, v14

    const/4 v15, 0x2

    if-ge v12, v14, :cond_66

    .line 530
    sget-object v14, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_ACTIVE:[[J

    aget-object v14, v14, v12

    aget-wide v16, v14, v9

    cmp-long v14, v16, v3

    if-nez v14, :cond_4d

    if-gez v11, :cond_63

    move v11, v12

    goto :goto_63

    .line 531
    :cond_4d
    sget-object v14, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_ACTIVE:[[J

    aget-object v14, v14, v12

    aget-wide v16, v14, v10

    cmp-long v14, v16, v5

    if-nez v14, :cond_63

    sget-object v14, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_ACTIVE:[[J

    aget-object v14, v14, v12

    aget-wide v14, v14, v15

    long-to-int v14, v14

    add-int/2addr v14, v10

    invoke-static {v13, v14}, Ljava/lang/Math;->max(II)I

    move-result v13

    .line 529
    :cond_63
    :goto_63
    add-int/lit8 v12, v12, 0x1

    goto :goto_39

    .line 533
    :cond_66
    if-gez v11, :cond_6e

    sget-wide v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagSlotOverflow:J

    add-long/2addr v5, v1

    sput-wide v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagSlotOverflow:J

    goto :goto_81

    .line 534
    :cond_6e
    sget-object v12, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_ACTIVE:[[J

    aget-object v12, v12, v11

    aput-wide v7, v12, v9

    sget-object v9, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_ACTIVE:[[J

    aget-object v9, v9, v11

    aput-wide v5, v9, v10

    sget-object v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_ACTIVE:[[J

    aget-object v5, v5, v11

    int-to-long v9, v13

    aput-wide v9, v5, v15

    .line 535
    :goto_81
    if-nez v0, :cond_85

    move-wide v5, v3

    goto :goto_87

    :cond_85
    iget-wide v5, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->sequence:J

    .line 536
    :goto_87
    const-wide/16 v9, -0x1

    if-nez v0, :cond_8d

    move-wide v14, v9

    goto :goto_8f

    :cond_8d
    iget-wide v14, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->generation:J
    :try_end_8f
    .catchall {:try_start_6 .. :try_end_8f} :catchall_aa

    :goto_8f
    if-nez v0, :cond_95

    move-wide/from16 v18, v1

    move-wide v1, v9

    goto :goto_99

    :cond_95
    move-wide/from16 v18, v1

    :try_start_97
    iget-wide v1, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->gateEpoch:J

    :goto_99
    if-gez v11, :cond_9c

    goto :goto_9d

    :cond_9c
    int-to-long v9, v13

    :goto_9d
    move-wide/from16 v16, v9

    .line 535
    const/4 v9, 0x1

    move-wide v10, v5

    move-wide v12, v14

    move-wide v14, v1

    invoke-static/range {v7 .. v17}, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagnosticEvent(JIJJJJ)V
    :try_end_a6
    .catchall {:try_start_97 .. :try_end_a6} :catchall_a7

    .line 537
    return-wide v7

    .line 538
    :catchall_a7
    move-exception v0

    goto :goto_ad

    .line 525
    :cond_a9
    :goto_a9
    return-wide v3

    .line 538
    :catchall_aa
    move-exception v0

    move-wide/from16 v18, v1

    :goto_ad
    sget-wide v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagErrors:J

    add-long v0, v0, v18

    sput-wide v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagErrors:J

    return-wide v3
.end method

.method private static diagnosticEvent(JIJJJJ)V
    .registers 18

    .line 573
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    const-wide/16 v1, 0x1

    if-nez v0, :cond_1d

    :try_start_8
    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    if-eqz v0, :cond_14

    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryReady:Z

    if-eqz v0, :cond_14

    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    if-eqz v0, :cond_1d

    :cond_14
    const/16 v0, 0x15

    if-eq p2, v0, :cond_1d

    const/16 v0, 0x16

    if-eq p2, v0, :cond_1d

    return-void

    .line 574
    :cond_1d
    sget-wide v3, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagOrdinal:J

    const-wide v5, 0x7fffffffffffffffL

    cmp-long v0, v3, v5

    if-nez v0, :cond_2e

    sget-wide p0, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagErrors:J

    add-long/2addr p0, v1

    sput-wide p0, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagErrors:J

    return-void

    .line 575
    :cond_2e
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_EVENTS:[[J

    sget v3, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagHead:I

    aget-object v0, v0, v3

    .line 576
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagnosticSlot(J)I

    move-result v3

    .line 577
    sget-wide v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagOrdinal:J

    add-long/2addr v4, v1

    sput-wide v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagOrdinal:J

    const/4 v6, 0x0

    aput-wide v4, v0, v6

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    const/4 v6, 0x1

    aput-wide v4, v0, v6

    const/4 v4, 0x2

    aput-wide p0, v0, v4

    .line 578
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->getId()J

    move-result-wide p0

    const/4 v5, 0x3

    aput-wide p0, v0, v5

    if-gez v3, :cond_5a

    const-wide/16 p0, -0x1

    goto :goto_60

    :cond_5a
    sget-object p0, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_ACTIVE:[[J

    aget-object p0, p0, v3

    aget-wide p0, p0, v4

    :goto_60
    const/4 v3, 0x4

    aput-wide p0, v0, v3

    .line 579
    const/4 p0, 0x5

    int-to-long p1, p2

    aput-wide p1, v0, p0

    sget p0, Lcom/hozonauto/multiwindow/collection/NavCollector;->activeWorkers:I

    int-to-long p0, p0

    const/4 p2, 0x6

    aput-wide p0, v0, p2

    sget-wide p0, Lcom/hozonauto/multiwindow/collection/NavCollector;->overlapEpoch:J

    const/4 p2, 0x7

    aput-wide p0, v0, p2

    .line 580
    sget-wide p0, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    const/16 p2, 0x8

    aput-wide p0, v0, p2

    sget-wide p0, Lcom/hozonauto/multiwindow/collection/NavCollector;->gateEpoch:J

    const/16 p2, 0x9

    aput-wide p0, v0, p2

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagnosticBits()J

    move-result-wide p0

    const/16 p2, 0xa

    aput-wide p0, v0, p2

    .line 581
    const/16 p0, 0xb

    aput-wide p3, v0, p0

    const/16 p0, 0xc

    aput-wide p5, v0, p0

    const/16 p0, 0xd

    aput-wide p7, v0, p0

    const/16 p0, 0xe

    aput-wide p9, v0, p0

    .line 582
    sget p0, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagHead:I

    add-int/2addr p0, v6

    sget-object p1, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_EVENTS:[[J

    array-length p1, p1

    rem-int/2addr p0, p1

    sput p0, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagHead:I

    .line 583
    sget p0, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagSize:I

    sget-object p1, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_EVENTS:[[J

    array-length p1, p1

    if-ge p0, p1, :cond_ac

    sget p0, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagSize:I

    add-int/2addr p0, v6

    sput p0, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagSize:I

    goto :goto_b1

    :cond_ac
    sget-wide p0, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagOverwritten:J

    add-long/2addr p0, v1

    sput-wide p0, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagOverwritten:J
    :try_end_b1
    .catchall {:try_start_8 .. :try_end_b1} :catchall_b2

    .line 584
    :goto_b1
    goto :goto_b8

    :catchall_b2
    move-exception v0

    sget-wide p0, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagErrors:J

    add-long/2addr p0, v1

    sput-wide p0, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagErrors:J

    .line 585
    :goto_b8
    return-void
.end method

.method private static diagnosticExit(JZ)V
    .registers 18

    .line 543
    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-nez v2, :cond_7

    return-void

    .line 544
    :cond_7
    const-wide/16 v2, 0x1

    if-eqz p2, :cond_d

    move-wide v7, v2

    goto :goto_e

    :cond_d
    move-wide v7, v0

    :goto_e
    const-wide/16 v11, 0x0

    const-wide/16 v13, 0x0

    const/16 v6, 0x8

    const-wide/16 v9, 0x0

    move-wide v4, p0

    :try_start_17
    invoke-static/range {v4 .. v14}, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagnosticEvent(JIJJJJ)V

    .line 545
    invoke-static/range {p0 .. p1}, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagnosticSlot(J)I

    move-result v4

    .line 546
    if-ltz v4, :cond_27

    sget-object v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_ACTIVE:[[J

    aget-object v4, v5, v4

    const/4 v5, 0x0

    aput-wide v0, v4, v5
    :try_end_27
    .catchall {:try_start_17 .. :try_end_27} :catchall_28

    .line 547
    :cond_27
    goto :goto_2e

    :catchall_28
    move-exception v0

    sget-wide v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagErrors:J

    add-long/2addr v0, v2

    sput-wide v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagErrors:J

    .line 548
    :goto_2e
    return-void
.end method

.method private static diagnosticPhase(JIJJ)V
    .registers 20

    .line 566
    :try_start_0
    sget-object v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v1
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_1c

    const-wide/16 v2, 0x0

    cmp-long v0, p0, v2

    if-eqz v0, :cond_16

    const-wide/16 v9, 0x0

    const-wide/16 v11, 0x0

    move-wide v2, p0

    move v4, p2

    move-wide/from16 v5, p3

    move-wide/from16 v7, p5

    :try_start_13
    invoke-static/range {v2 .. v12}, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagnosticEvent(JIJJJJ)V

    :cond_16
    monitor-exit v1

    .line 567
    :goto_17
    goto :goto_29

    .line 566
    :catchall_18
    move-exception v0

    move-object p0, v0

    monitor-exit v1
    :try_end_1b
    .catchall {:try_start_13 .. :try_end_1b} :catchall_18

    :try_start_1b
    throw p0
    :try_end_1c
    .catchall {:try_start_1b .. :try_end_1c} :catchall_1c

    .line 567
    :catchall_1c
    move-exception v0

    sget-object p0, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter p0

    :try_start_20
    sget-wide p1, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagErrors:J

    const-wide/16 v0, 0x1

    add-long/2addr p1, v0

    sput-wide p1, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagErrors:J

    monitor-exit p0

    goto :goto_17

    .line 568
    :goto_29
    return-void

    .line 567
    :catchall_2a
    move-exception v0

    move-object p1, v0

    monitor-exit p0
    :try_end_2d
    .catchall {:try_start_20 .. :try_end_2d} :catchall_2a

    throw p1
.end method

.method private static diagnosticSlot(J)I
    .registers 6

    .line 518
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    sget-object v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_ACTIVE:[[J

    array-length v2, v2

    if-ge v1, v2, :cond_1b

    sget-object v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_ACTIVE:[[J

    aget-object v2, v2, v1

    aget-wide v2, v2, v0

    cmp-long v2, v2, p0

    if-nez v2, :cond_18

    const-wide/16 v2, 0x0

    cmp-long v2, p0, v2

    if-eqz v2, :cond_18

    return v1

    :cond_18
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 519
    :cond_1b
    const/4 p0, -0x1

    return p0
.end method

.method private static diagnosticWrite(Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;JJI)V
    .registers 32

    .line 594
    move-object/from16 v0, p0

    move/from16 v1, p5

    :try_start_4
    iget-boolean v4, v0, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->valid:Z

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v4, :cond_c

    move v4, v6

    goto :goto_d

    :cond_c
    move v4, v5

    :goto_d
    sget-boolean v7, Lcom/hozonauto/multiwindow/collection/NavCollector;->latestGate:Z

    const/4 v8, 0x2

    if-eqz v7, :cond_14

    move v7, v6

    goto :goto_15

    :cond_14
    move v7, v8

    :goto_15
    or-int/2addr v4, v7

    .line 595
    iget-wide v9, v0, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->gateEpoch:J

    sget-wide v11, Lcom/hozonauto/multiwindow/collection/NavCollector;->gateEpoch:J

    cmp-long v7, v9, v11

    const/4 v9, 0x4

    if-nez v7, :cond_21

    move v7, v6

    goto :goto_22

    :cond_21
    move v7, v9

    :goto_22
    or-int/2addr v4, v7

    iget-wide v10, v0, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->callbackMs:J

    sub-long v10, p3, v10

    const-wide/16 v12, 0xbb8

    cmp-long v7, v10, v12

    const/16 v10, 0x8

    if-lez v7, :cond_31

    move v7, v10

    goto :goto_32

    :cond_31
    move v7, v6

    :goto_32
    or-int/2addr v4, v7

    int-to-long v11, v4

    .line 596
    iget-wide v13, v0, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->sequence:J
    :try_end_36
    .catchall {:try_start_4 .. :try_end_36} :catchall_c8

    const-wide/16 v24, 0x1

    int-to-long v2, v1

    :try_start_39
    sget-wide v20, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastValidSample:J

    sget-wide v22, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastWrite:J

    move-wide/from16 v16, v13

    const-wide/16 v13, 0x0

    const/16 v15, 0x1e

    move-wide/from16 v18, v2

    invoke-static/range {v13 .. v23}, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagnosticEvent(JIJJJJ)V

    .line 597
    iget-boolean v2, v0, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->healthOnly:Z

    if-eqz v2, :cond_4d

    return-void

    .line 598
    :cond_4d
    sget-object v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_WRITE:[J

    iget-wide v3, v0, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->sequence:J

    aput-wide v3, v2, v6

    sget-object v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_WRITE:[J

    iget-wide v3, v0, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->generation:J

    aput-wide v3, v2, v5

    sget-object v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_WRITE:[J

    iget-wide v3, v0, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->gateEpoch:J

    aput-wide v3, v2, v8

    .line 599
    sget-object v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_WRITE:[J

    iget-boolean v3, v0, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->valid:Z

    if-eqz v3, :cond_68

    move-wide/from16 v3, v24

    goto :goto_6a

    :cond_68
    const-wide/16 v3, 0x0

    :goto_6a
    const/4 v5, 0x3

    aput-wide v3, v2, v5

    sget-object v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_WRITE:[J

    aput-wide p1, v2, v9

    sget-object v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_WRITE:[J

    const/4 v3, 0x5

    aput-wide p3, v2, v3

    .line 600
    sget-object v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_WRITE:[J

    const/4 v3, 0x6

    aput-wide v18, v2, v3

    sget-object v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_WRITE:[J

    sget-wide v3, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    const/4 v6, 0x7

    aput-wide v3, v2, v6

    sget-object v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_WRITE:[J

    sget-wide v3, Lcom/hozonauto/multiwindow/collection/NavCollector;->gateEpoch:J

    aput-wide v3, v2, v10

    .line 601
    sget-object v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_WRITE:[J

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagnosticBits()J

    move-result-wide v3

    const/16 v6, 0x9

    aput-wide v3, v2, v6

    .line 602
    sget-object v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_WRITE:[J

    if-gt v1, v5, :cond_99

    sget-wide v3, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastValidSample:J

    goto :goto_9b

    :cond_99
    sget-wide v3, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagWriteBefore:J

    :goto_9b
    const/16 v1, 0xa

    aput-wide v3, v2, v1

    .line 603
    sget-object v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_WRITE:[J

    sget-wide v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastValidSample:J

    const/16 v4, 0xb

    aput-wide v2, v1, v4

    sget-object v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_WRITE:[J

    sget-wide v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastWrite:J

    const/16 v4, 0xc

    aput-wide v2, v1, v4

    .line 604
    sget-object v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_WRITE:[J

    iget-wide v2, v0, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->callbackMs:J

    const/16 v0, 0xd

    aput-wide v2, v1, v0

    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_WRITE:[J

    const/16 v1, 0xe

    aput-wide v11, v0, v1

    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->DIAG_WRITE:[J

    sget-wide v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagOrdinal:J

    const/16 v3, 0xf

    aput-wide v1, v0, v3
    :try_end_c5
    .catchall {:try_start_39 .. :try_end_c5} :catchall_c6

    .line 605
    goto :goto_d1

    :catchall_c6
    move-exception v0

    goto :goto_cb

    :catchall_c8
    move-exception v0

    const-wide/16 v24, 0x1

    :goto_cb
    sget-wide v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagErrors:J

    add-long v0, v0, v24

    sput-wide v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagErrors:J

    .line 606
    :goto_d1
    return-void
.end method

.method private static diagnosticWriteBefore()V
    .registers 4

    .line 588
    :try_start_0
    sget-wide v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastValidSample:J

    sput-wide v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagWriteBefore:J
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_5

    .line 589
    goto :goto_d

    :catchall_5
    move-exception v0

    sget-wide v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagErrors:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    sput-wide v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagErrors:J

    .line 590
    :goto_d
    return-void
.end method

.method private static endCopy()V
    .registers 2

    .line 397
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    sget v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->activeCopies:I

    add-int/lit8 v1, v1, -0x1

    sput v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->activeCopies:I

    monitor-exit v0

    .line 398
    return-void

    .line 397
    :catchall_b
    move-exception v1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw v1
.end method

.method private static ensureWriter()V
    .registers 3

    .line 81
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->writer:Ljava/lang/Thread;

    if-eqz v0, :cond_d

    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->writer:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    .line 82
    :cond_d
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/hozonauto/multiwindow/collection/NavCollector$2;

    invoke-direct {v1}, Lcom/hozonauto/multiwindow/collection/NavCollector$2;-><init>()V

    const-string v2, "NavCollectionWriter"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->writer:Ljava/lang/Thread;

    .line 88
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->writer:Ljava/lang/Thread;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 89
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->writer:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 90
    return-void
.end method

.method static entryAvailable(Z)V
    .registers 14

    .line 121
    sget-object v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 122
    :try_start_3
    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryReady:Z

    const-wide/16 v2, 0x1

    if-eqz v0, :cond_10

    if-nez p0, :cond_10

    sget-wide v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->gateEpoch:J

    add-long/2addr v4, v2

    sput-wide v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->gateEpoch:J

    .line 123
    :cond_10
    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryReady:Z

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eq v0, p0, :cond_18

    move v0, v4

    goto :goto_19

    :cond_18
    move v0, v5

    .line 124
    :goto_19
    sput-boolean p0, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryReady:Z

    .line 125
    sget-object v6, Lcom/hozonauto/multiwindow/collection/NavCollector;->context:Landroid/content/Context;

    sget-boolean v7, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    if-eqz v7, :cond_28

    if-eqz p0, :cond_28

    sget-boolean v7, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    if-nez v7, :cond_28

    goto :goto_29

    :cond_28
    move v4, v5

    :goto_29
    sget-wide v7, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    invoke-static {v6, v4, v7, v8}, Lcom/hozonauto/multiwindow/collection/NavCollector;->steeringControl(Landroid/content/Context;ZJ)V

    .line 126
    const-wide/16 v4, 0x0

    if-nez p0, :cond_3c

    sget-object v6, Lcom/hozonauto/multiwindow/collection/NavCollector;->QUEUE:Ljava/util/ArrayDeque;

    invoke-virtual {v6}, Ljava/util/ArrayDeque;->clear()V

    const/4 v6, 0x0

    sput-object v6, Lcom/hozonauto/multiwindow/collection/NavCollector;->health:Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;

    sput-wide v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastValidSample:J

    .line 127
    :cond_3c
    if-eqz v0, :cond_50

    if-eqz p0, :cond_42

    move-wide v5, v2

    goto :goto_43

    :cond_42
    move-wide v5, v4

    :goto_43
    const-wide/16 v9, 0x0

    const-wide/16 v11, 0x0

    const-wide/16 v2, 0x0

    const/16 v4, 0x16

    const-wide/16 v7, 0x0

    invoke-static/range {v2 .. v12}, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagnosticEvent(JIJJJJ)V

    .line 128
    :cond_50
    monitor-exit v1

    .line 129
    return-void

    .line 128
    :catchall_52
    move-exception v0

    move-object p0, v0

    monitor-exit v1
    :try_end_55
    .catchall {:try_start_3 .. :try_end_55} :catchall_52

    throw p0
.end method

.method private static fail(Ljava/lang/String;)V
    .registers 7

    .line 93
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_4
    sput-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    sput-object p0, Lcom/hozonauto/multiwindow/collection/NavCollector;->error:Ljava/lang/String;

    sget-wide v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->failures:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    sput-wide v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->failures:J

    sget-object p0, Lcom/hozonauto/multiwindow/collection/NavCollector;->QUEUE:Ljava/util/ArrayDeque;

    invoke-virtual {p0}, Ljava/util/ArrayDeque;->clear()V

    const/4 p0, 0x0

    sput-object p0, Lcom/hozonauto/multiwindow/collection/NavCollector;->health:Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;

    sget-object p0, Lcom/hozonauto/multiwindow/collection/NavCollector;->context:Landroid/content/Context;

    sget-wide v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    invoke-static {p0, v1, v2, v3}, Lcom/hozonauto/multiwindow/collection/NavCollector;->steeringControl(Landroid/content/Context;ZJ)V

    monitor-exit v0

    .line 94
    return-void

    .line 93
    :catchall_20
    move-exception p0

    monitor-exit v0
    :try_end_22
    .catchall {:try_start_4 .. :try_end_22} :catchall_20

    throw p0
.end method

.method private static helperBoolean(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 667
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 668
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 669
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p0
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_14} :catch_15

    return-object p0

    .line 670
    :catch_15
    move-exception p0

    const-string p0, "null"

    return-object p0
.end method

.method public static initialize(Landroid/content/Context;)V
    .registers 3

    .line 72
    :try_start_0
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v0
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_1f

    .line 73
    :try_start_3
    sget-object v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->context:Landroid/content/Context;

    if-nez v1, :cond_d

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/hozonauto/multiwindow/collection/NavCollector;->context:Landroid/content/Context;
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_1c

    .line 74
    :cond_d
    :try_start_d
    new-instance p0, Lcom/hozonauto/multiwindow/collection/NavCollector$1;

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/collection/NavCollector$1;-><init>()V

    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->setWake(Ljava/lang/Runnable;)V
    :try_end_15
    .catchall {:try_start_d .. :try_end_15} :catchall_16

    goto :goto_17

    :catchall_16
    move-exception p0

    .line 75
    :goto_17
    :try_start_17
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->ensureWriter()V

    .line 76
    monitor-exit v0

    .line 77
    goto :goto_25

    .line 76
    :catchall_1c
    move-exception p0

    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_17 .. :try_end_1e} :catchall_1c

    :try_start_1e
    throw p0
    :try_end_1f
    .catchall {:try_start_1e .. :try_end_1f} :catchall_1f

    .line 77
    :catchall_1f
    move-exception p0

    const-string p0, "\u91c7\u96c6\u521d\u59cb\u5316\u5931\u8d25"

    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/NavCollector;->fail(Ljava/lang/String;)V

    .line 78
    :goto_25
    return-void
.end method

.method private static monitored(Ljava/lang/Runnable;Ljava/lang/Object;Lcom/hozonauto/multiwindow/collection/NavSnapshot;J)Ljava/lang/Runnable;
    .registers 15

    .line 317
    const-wide/16 v0, 0x0

    cmp-long v2, p3, v0

    if-nez v2, :cond_7

    goto :goto_b

    :cond_7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v0

    :goto_b
    move-wide v5, v0

    .line 318
    new-instance v2, Lcom/hozonauto/multiwindow/collection/NavCollector$3;

    move-object v9, p0

    move-object v8, p1

    move-object v7, p2

    move-wide v3, p3

    invoke-direct/range {v2 .. v9}, Lcom/hozonauto/multiwindow/collection/NavCollector$3;-><init>(JJLcom/hozonauto/multiwindow/collection/NavSnapshot;Ljava/lang/Object;Ljava/lang/Runnable;)V

    return-object v2
.end method

.method public static observeGate(Ljava/lang/Object;Z)J
    .registers 26

    .line 477
    move-object/from16 v0, p0

    move/from16 v1, p1

    :try_start_4
    sget-object v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v4
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_15a

    .line 478
    :try_start_7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    .line 479
    sget-boolean v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    if-eqz v5, :cond_14d

    sget-boolean v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryReady:Z

    if-eqz v5, :cond_14d

    sget-boolean v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    if-eqz v5, :cond_1b

    const-wide/16 v16, -0x1

    goto/16 :goto_14f

    .line 480
    :cond_1b
    sget-wide v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->callbackCount:J

    const-wide/16 v7, 0x1

    add-long/2addr v5, v7

    sput-wide v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->callbackCount:J

    .line 481
    if-nez v1, :cond_2d

    sget-boolean v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->latestGate:Z

    if-eqz v5, :cond_2d

    sget-wide v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->gateEpoch:J

    add-long/2addr v5, v7

    sput-wide v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->gateEpoch:J

    .line 482
    :cond_2d
    sget-boolean v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->latestGate:Z

    const/4 v6, 0x0

    if-eq v5, v1, :cond_34

    const/4 v5, 0x1

    goto :goto_35

    :cond_34
    move v5, v6

    .line 483
    :goto_35
    sput-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->latestGate:Z

    .line 484
    const-wide/16 v11, 0x0

    if-eqz v5, :cond_4f

    if-eqz v1, :cond_40

    move-wide/from16 v16, v7

    goto :goto_42

    :cond_40
    move-wide/from16 v16, v11

    :goto_42
    sget-wide v18, Lcom/hozonauto/multiwindow/collection/NavCollector;->callbackCount:J

    const-wide/16 v20, 0x0

    const-wide/16 v22, 0x0

    const-wide/16 v13, 0x0

    const/16 v15, 0x14

    invoke-static/range {v13 .. v23}, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagnosticEvent(JIJJJJ)V

    .line 485
    :cond_4f
    if-nez v1, :cond_57

    sput-wide v11, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastValidSample:J

    const-string v5, "SR\u6682\u672a\u53d1\u9001\uff0c\u7b49\u5019\u6062\u590d"

    sput-object v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->detail:Ljava/lang/String;

    .line 486
    :cond_57
    if-eqz v1, :cond_5c

    sget-wide v13, Lcom/hozonauto/multiwindow/collection/NavCollector;->gateEpoch:J

    goto :goto_5e

    :cond_5c
    const-wide/16 v13, -0x1

    .line 487
    :goto_5e
    sget-wide v15, Lcom/hozonauto/multiwindow/collection/NavCollector;->retryAt:J

    cmp-long v5, v9, v15

    if-ltz v5, :cond_149

    sget-wide v15, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastHealth:J

    cmp-long v5, v15, v11

    if-eqz v5, :cond_78

    sget-wide v15, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastHealth:J

    sub-long v15, v9, v15

    const-wide/16 v17, 0x3e8

    cmp-long v5, v15, v17

    if-gez v5, :cond_78

    const-wide/16 v16, -0x1

    goto/16 :goto_14b

    .line 488
    :cond_78
    sput-wide v9, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastHealth:J

    .line 489
    const-string v5, "isUnityInitFinished"

    invoke-static {v0, v5}, Lcom/hozonauto/multiwindow/collection/NavCollector;->helperBoolean(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 490
    const-string v15, "mIsUnityPaused"

    invoke-static {v0, v15}, Lcom/hozonauto/multiwindow/collection/NavCollector;->helperBoolean(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15
    :try_end_86
    .catchall {:try_start_7 .. :try_end_86} :catchall_151

    .line 491
    const-wide/16 v16, -0x1

    :try_start_88
    const-string v2, "mCurrSrStatus"

    invoke-static {v0, v2}, Lcom/hozonauto/multiwindow/collection/NavCollector;->helperBoolean(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 492
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "{\"schema_version\":1,\"kind\":\"health\",\"session\":\""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lcom/hozonauto/multiwindow/collection/NavCollector;->STORE:Lcom/hozonauto/multiwindow/collection/NavLogStore;

    invoke-virtual {v3}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->sessionId()Ljava/lang/String;

    move-result-object v3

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

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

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

    move-result-object v0

    .line 497
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x200

    if-le v2, v3, :cond_12d

    sget-wide v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->failures:J

    add-long v0, v0, v18

    sput-wide v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->failures:J

    monitor-exit v4

    return-wide v16

    .line 498
    :cond_12d
    invoke-static {v0, v3, v11, v12, v6}, Lcom/hozonauto/multiwindow/collection/NavCollector;->appendDiagnostics(Ljava/lang/String;IJZ)Ljava/lang/String;

    move-result-object v6

    .line 499
    new-instance v5, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;

    sget-wide v7, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    invoke-direct/range {v5 .. v10}, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;-><init>(Ljava/lang/String;JJ)V

    sput-object v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->health:Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;

    .line 500
    if-nez v1, :cond_142

    sput-wide v11, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastValidSample:J

    const-string v0, "SR\u6682\u672a\u53d1\u9001\uff0c\u7b49\u5019\u6062\u590d"

    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->detail:Ljava/lang/String;

    .line 501
    :cond_142
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 502
    monitor-exit v4

    return-wide v13

    .line 487
    :cond_149
    const-wide/16 v16, -0x1

    :goto_14b
    monitor-exit v4

    return-wide v13

    .line 479
    :cond_14d
    const-wide/16 v16, -0x1

    :goto_14f
    monitor-exit v4

    return-wide v16

    .line 503
    :catchall_151
    move-exception v0

    const-wide/16 v16, -0x1

    :goto_154
    monitor-exit v4
    :try_end_155
    .catchall {:try_start_88 .. :try_end_155} :catchall_158

    :try_start_155
    throw v0
    :try_end_156
    .catchall {:try_start_155 .. :try_end_156} :catchall_156

    .line 504
    :catchall_156
    move-exception v0

    goto :goto_15d

    .line 503
    :catchall_158
    move-exception v0

    goto :goto_154

    .line 504
    :catchall_15a
    move-exception v0

    const-wide/16 v16, -0x1

    :goto_15d
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->captureFailure()V

    .line 505
    return-wide v16
.end method

.method public static observeState(Ljava/lang/String;I)V
    .registers 5

    .line 451
    :try_start_0
    const-string v0, "DrivingStatusHelper.updatePilotState.raw"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p0, 0x0

    goto :goto_27

    .line 452
    :cond_a
    const-string v0, "DrivingStatusHelper.updatePilotState.normalized"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 p0, 0x1

    goto :goto_27

    .line 453
    :cond_14
    const-string v0, "DrivingStatusHelper.updateNnpState.raw"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    const/4 p0, 0x2

    goto :goto_27

    .line 454
    :cond_1e
    const-string v0, "DrivingStatusHelper.updateNnpState.normalized"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4e

    const/4 p0, 0x3

    .line 456
    :goto_27
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v0
    :try_end_2a
    .catchall {:try_start_0 .. :try_end_2a} :catchall_4f

    .line 457
    :try_start_2a
    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    if-eqz v1, :cond_49

    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryReady:Z

    if-eqz v1, :cond_49

    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    if-eqz v1, :cond_37

    goto :goto_49

    .line 458
    :cond_37
    sget-object v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->stateValues:[Ljava/lang/Integer;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v1, p0

    sget-object p1, Lcom/hozonauto/multiwindow/collection/NavCollector;->stateTimes:[J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    aput-wide v1, p1, p0

    .line 459
    monitor-exit v0

    .line 460
    goto :goto_53

    .line 457
    :cond_49
    :goto_49
    monitor-exit v0

    return-void

    .line 459
    :catchall_4b
    move-exception p0

    monitor-exit v0
    :try_end_4d
    .catchall {:try_start_2a .. :try_end_4d} :catchall_4b

    :try_start_4d
    throw p0
    :try_end_4e
    .catchall {:try_start_4d .. :try_end_4e} :catchall_4f

    .line 455
    :cond_4e
    return-void

    .line 460
    :catchall_4f
    move-exception p0

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->captureFailure()V

    .line 461
    :goto_53
    return-void
.end method

.method public static overrideReturned(Ljava/lang/String;)V
    .registers 7

    .line 420
    :try_start_0
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->CURRENT:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    .line 421
    sget-object v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v1
    :try_end_b
    .catchall {:try_start_0 .. :try_end_b} :catchall_4d

    .line 422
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

    .line 423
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

    .line 424
    :cond_48
    monitor-exit v1

    .line 425
    goto :goto_51

    .line 424
    :catchall_4a
    move-exception p0

    monitor-exit v1
    :try_end_4c
    .catchall {:try_start_d .. :try_end_4c} :catchall_4a

    :try_start_4c
    throw p0
    :try_end_4d
    .catchall {:try_start_4c .. :try_end_4d} :catchall_4d

    .line 425
    :catchall_4d
    move-exception p0

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->captureFailure()V

    .line 426
    :goto_51
    return-void
.end method

.method static pending(J)Z
    .registers 5

    .line 67
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    if-eqz v1, :cond_19

    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    if-nez v1, :cond_19

    sget-wide v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    cmp-long v1, v1, p0

    if-nez v1, :cond_19

    sget-wide v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->probePendingGeneration:J

    cmp-long p0, v1, p0

    if-nez p0, :cond_19

    const/4 p0, 0x1

    goto :goto_1a

    :cond_19
    const/4 p0, 0x0

    :goto_1a
    monitor-exit v0

    return p0

    :catchall_1c
    move-exception p0

    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_1c

    throw p0
.end method

.method public static sendReturned()V
    .registers 6

    .line 409
    :try_start_0
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->CURRENT:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    .line 410
    sget-object v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v1
    :try_end_b
    .catchall {:try_start_0 .. :try_end_b} :catchall_2b

    .line 411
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

    .line 412
    const/4 v2, 0x1

    iput-boolean v2, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->sendReturned:Z

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->sendMs:J

    .line 414
    :cond_26
    monitor-exit v1

    .line 415
    goto :goto_2f

    .line 414
    :catchall_28
    move-exception v0

    monitor-exit v1
    :try_end_2a
    .catchall {:try_start_d .. :try_end_2a} :catchall_28

    :try_start_2a
    throw v0
    :try_end_2b
    .catchall {:try_start_2a .. :try_end_2b} :catchall_2b

    .line 415
    :catchall_2b
    move-exception v0

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->captureFailure()V

    .line 416
    :goto_2f
    return-void
.end method

.method static setWake(Ljava/lang/Runnable;)V
    .registers 2

    .line 66
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    sput-object p0, Lcom/hozonauto/multiwindow/collection/NavCollector;->probeWake:Ljava/lang/Runnable;

    monitor-exit v0

    return-void

    :catchall_7
    move-exception p0

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method static stateSnapshot()Ljava/lang/String;
    .registers 7

    .line 464
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 465
    :try_start_3
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 466
    const/4 v2, 0x0

    :goto_b
    const/4 v3, 0x4

    const/16 v4, 0x5d

    if-ge v2, v3, :cond_37

    .line 467
    const/16 v3, 0x2c

    if-eqz v2, :cond_17

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 468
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

    .line 466
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 470
    :cond_37
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 471
    :catchall_41
    move-exception v1

    monitor-exit v0
    :try_end_43
    .catchall {:try_start_3 .. :try_end_43} :catchall_41

    throw v1
.end method

.method static status()[Ljava/lang/String;
    .registers 16

    .line 132
    sget-object v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 134
    :try_start_3
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->error:Ljava/lang/String;

    const-wide/16 v2, 0x0

    if-eqz v0, :cond_c

    const-string v0, "\u5f02\u5e38"

    goto :goto_52

    .line 135
    :cond_c
    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->loaded:Z

    if-eqz v0, :cond_50

    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    if-nez v0, :cond_50

    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->intent:Z

    if-nez v0, :cond_1d

    sget v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->activeCopies:I

    if-eqz v0, :cond_1d

    goto :goto_50

    .line 136
    :cond_1d
    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->intent:Z

    if-nez v0, :cond_24

    const-string v0, "\u5173\u95ed"

    goto :goto_52

    .line 137
    :cond_24
    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryReady:Z

    if-eqz v0, :cond_4d

    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->latestGate:Z

    if-eqz v0, :cond_4d

    sget-wide v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastValidSample:J

    cmp-long v0, v4, v2

    if-eqz v0, :cond_4d

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sget-wide v6, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastValidSample:J

    sub-long/2addr v4, v6

    const-wide/16 v6, 0xbb8

    cmp-long v0, v4, v6

    if-gtz v0, :cond_4d

    .line 138
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sget-wide v8, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastWrite:J

    sub-long/2addr v4, v8

    cmp-long v0, v4, v6

    if-gtz v0, :cond_4d

    const-string v0, "\u8fdb\u884c\u4e2d"

    goto :goto_52

    .line 139
    :cond_4d
    const-string v0, "\u7b49\u5f85"

    goto :goto_52

    .line 135
    :cond_50
    :goto_50
    const-string v0, "\u7b49\u5f85"

    .line 140
    :goto_52
    sget-object v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->error:Ljava/lang/String;

    if-eqz v4, :cond_59

    sget-object v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->error:Ljava/lang/String;

    goto :goto_5b

    :cond_59
    sget-object v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->detail:Ljava/lang/String;

    .line 141
    :goto_5b
    sget-boolean v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->intent:Z

    if-nez v5, :cond_65

    sget v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->activeCopies:I

    if-eqz v5, :cond_65

    const-string v4, "\u6b63\u5728\u505c\u6b62"

    .line 142
    :cond_65
    const-string v5, "\u7b49\u5f85"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_79

    sget-boolean v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    if-eqz v5, :cond_79

    sget-wide v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastValidSample:J

    cmp-long v2, v5, v2

    if-eqz v2, :cond_79

    const-string v4, "\u6570\u636e\u672a\u66f4\u65b0"

    .line 143
    :cond_79
    const-string v2, "\u7b49\u5f85"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8b

    sget-boolean v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    if-eqz v2, :cond_8b

    sget-boolean v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryReady:Z

    if-nez v2, :cond_8b

    const-string v4, "\u7b49\u5f85\u91c7\u96c6\u5165\u53e3\u6062\u590d"

    .line 144
    :cond_8b
    sget-wide v8, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastValidSample:J

    sget-wide v10, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastWrite:J

    sget v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->activeCopies:I

    int-to-long v12, v2

    sget v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->outstandingCaptures:I

    int-to-long v14, v2

    const-wide/16 v5, 0x0

    const/16 v7, 0x17

    invoke-static/range {v5 .. v15}, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagnosticEvent(JIJJJJ)V

    .line 145
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u6700\u8fd1\u7cfb\u7edf\u65e5\u5fd7\u63d0\u4ea4\u65f6\u95f4(ms): "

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

    const-string v3, "\u7cfb\u7edf\u65e5\u5fd7 MWEnhance\uff08module=nav\uff1b\u5faa\u73af\u7f13\u51b2\uff0c\u4e0d\u4fdd\u8bc1\u957f\u671f\u4fdd\u5b58\uff09"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n\u4ec5\u9a7b\u8f66\u65f6\u64cd\u4f5c"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v4, v2}, [Ljava/lang/String;

    move-result-object v0

    monitor-exit v1

    return-object v0

    .line 147
    :catchall_e1
    move-exception v0

    monitor-exit v1
    :try_end_e3
    .catchall {:try_start_3 .. :try_end_e3} :catchall_e1

    throw v0
.end method

.method private static steeringControl(Landroid/content/Context;ZJ)V
    .registers 4

    .line 241
    :try_start_0
    invoke-static {p0, p1, p2, p3}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->collection(Landroid/content/Context;ZJ)V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 242
    :goto_3
    goto :goto_6

    :catchall_4
    move-exception p0

    goto :goto_3

    .line 243
    :goto_6
    return-void
.end method

.method public static toggle()V
    .registers 13

    .line 98
    sget-object v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 99
    :try_start_3
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->context:Landroid/content/Context;

    if-eqz v0, :cond_6c

    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->loaded:Z

    if-nez v0, :cond_c

    goto :goto_6c

    .line 101
    :cond_c
    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->intent:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v0, :cond_16

    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->disableSaveFailed:Z

    if-nez v0, :cond_1f

    :cond_16
    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->intent:Z

    if-nez v0, :cond_1c

    move v0, v2

    goto :goto_1d

    :cond_1c
    move v0, v3

    :goto_1d
    sput-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->intent:Z

    .line 102
    :cond_1f
    sget-wide v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    const-wide/16 v6, 0x1

    add-long/2addr v4, v6

    sput-wide v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    .line 103
    sget-wide v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->gateEpoch:J

    add-long/2addr v4, v6

    sput-wide v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->gateEpoch:J

    .line 104
    sput-boolean v3, Lcom/hozonauto/multiwindow/collection/NavCollector;->latestGate:Z

    .line 105
    sput-boolean v3, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    .line 106
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->context:Landroid/content/Context;

    sget-wide v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    invoke-static {v0, v3, v4, v5}, Lcom/hozonauto/multiwindow/collection/NavCollector;->steeringControl(Landroid/content/Context;ZJ)V

    .line 107
    sput-boolean v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    .line 108
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->QUEUE:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    .line 109
    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->health:Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;

    .line 110
    const-wide/16 v2, 0x0

    sput-wide v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastValidSample:J

    .line 111
    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastSource:Ljava/lang/Long;

    .line 112
    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->error:Ljava/lang/String;

    .line 113
    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->intent:Z

    if-eqz v0, :cond_4f

    const-string v0, "\u6b63\u5728\u4fdd\u5b58\u9009\u62e9"

    goto :goto_51

    :cond_4f
    const-string v0, "\u6b63\u5728\u505c\u6b62"

    :goto_51
    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->detail:Ljava/lang/String;

    .line 114
    const-wide/16 v9, 0x0

    const-wide/16 v11, 0x0

    const-wide/16 v2, 0x0

    const/16 v4, 0x15

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x0

    invoke-static/range {v2 .. v12}, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagnosticEvent(JIJJJJ)V

    .line 115
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->ensureWriter()V

    .line 116
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 117
    monitor-exit v1

    .line 118
    return-void

    .line 99
    :cond_6c
    :goto_6c
    monitor-exit v1

    return-void

    .line 117
    :catchall_6e
    move-exception v0

    monitor-exit v1
    :try_end_70
    .catchall {:try_start_3 .. :try_end_70} :catchall_6e

    throw v0
.end method

.method private static verifyInput(Lcom/hozonauto/multiwindow/collection/NavSnapshot;Ljava/lang/Object;)V
    .registers 4

    .line 401
    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/NavCollector;->beginCopy(Lcom/hozonauto/multiwindow/collection/NavSnapshot;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->inputValid:Z

    return-void

    .line 402
    :cond_a
    :try_start_a
    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->verifyWorkerInput(Ljava/lang/Object;)V
    :try_end_d
    .catchall {:try_start_a .. :try_end_d} :catchall_11

    .line 404
    :goto_d
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->endCopy()V

    goto :goto_18

    .line 403
    :catchall_11
    move-exception p1

    :try_start_12
    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->inputValid:Z

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->captureFailure()V
    :try_end_17
    .catchall {:try_start_12 .. :try_end_17} :catchall_19

    goto :goto_d

    .line 405
    :goto_18
    return-void

    .line 404
    :catchall_19
    move-exception p0

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->endCopy()V

    throw p0
.end method

.method private static wakeProbe()V
    .registers 2

    .line 68
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->probeWake:Ljava/lang/Runnable;

    monitor-exit v0
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_e

    if-eqz v1, :cond_d

    :try_start_8
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_b
    .catchall {:try_start_8 .. :try_end_b} :catchall_c

    goto :goto_d

    :catchall_c
    move-exception v0

    :cond_d
    :goto_d
    return-void

    :catchall_e
    move-exception v1

    :try_start_f
    monitor-exit v0
    :try_end_10
    .catchall {:try_start_f .. :try_end_10} :catchall_e

    throw v1
.end method

.method public static wrap(Ljava/lang/Runnable;Ljava/lang/Object;J)Ljava/lang/Runnable;
    .registers 10

    .line 272
    const-wide/16 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/multiwindow/collection/NavCollector;->wrap(Ljava/lang/Runnable;Ljava/lang/Object;JJ)Ljava/lang/Runnable;

    move-result-object p0

    return-object p0
.end method

.method public static wrap(Ljava/lang/Runnable;Ljava/lang/Object;JJ)Ljava/lang/Runnable;
    .registers 38

    .line 277
    move-object/from16 v1, p0

    move-wide/from16 v13, p4

    .line 278
    nop

    .line 279
    nop

    .line 283
    const/4 v15, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    :try_start_b
    sget-object v16, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v16
    :try_end_e
    .catchall {:try_start_b .. :try_end_e} :catchall_128

    .line 284
    :try_start_e
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    .line 285
    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z
    :try_end_14
    .catchall {:try_start_e .. :try_end_14} :catchall_11e

    if-eqz v0, :cond_110

    :try_start_16
    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryReady:Z

    if-eqz v0, :cond_110

    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    if-nez v0, :cond_110

    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->latestGate:Z

    if-eqz v0, :cond_110

    cmp-long v0, p2, v4

    if-ltz v0, :cond_110

    sget-wide v8, Lcom/hozonauto/multiwindow/collection/NavCollector;->gateEpoch:J

    cmp-long v0, p2, v8

    if-nez v0, :cond_110

    sget-wide v8, Lcom/hozonauto/multiwindow/collection/NavCollector;->retryAt:J

    cmp-long v0, v6, v8

    if-ltz v0, :cond_110

    sget-wide v8, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastCapture:J
    :try_end_34
    .catchall {:try_start_16 .. :try_end_34} :catchall_10a

    cmp-long v0, v8, v4

    if-eqz v0, :cond_47

    :try_start_38
    sget-wide v8, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastCapture:J
    :try_end_3a
    .catchall {:try_start_38 .. :try_end_3a} :catchall_11e

    sub-long v8, v6, v8

    const-wide/16 v10, 0x3e8

    cmp-long v0, v8, v10

    if-gez v0, :cond_47

    move/from16 v24, v15

    move v15, v3

    goto/16 :goto_113

    .line 288
    :cond_47
    :try_start_47
    sget v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->outstandingCaptures:I
    :try_end_49
    .catchall {:try_start_47 .. :try_end_49} :catchall_10a

    const/4 v8, 0x4

    const-wide/16 v9, 0x1

    if-lt v0, v8, :cond_5a

    :try_start_4e
    sget-wide v6, Lcom/hozonauto/multiwindow/collection/NavCollector;->dropped:J

    add-long/2addr v6, v9

    sput-wide v6, Lcom/hozonauto/multiwindow/collection/NavCollector;->dropped:J

    invoke-static {v1, v2, v2, v13, v14}, Lcom/hozonauto/multiwindow/collection/NavCollector;->monitored(Ljava/lang/Runnable;Ljava/lang/Object;Lcom/hozonauto/multiwindow/collection/NavSnapshot;J)Ljava/lang/Runnable;

    move-result-object v0

    monitor-exit v16
    :try_end_58
    .catchall {:try_start_4e .. :try_end_58} :catchall_11e

    .line 308
    nop

    .line 288
    return-object v0

    .line 289
    :cond_5a
    :try_start_5a
    sget v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->outstandingCaptures:I

    add-int/2addr v0, v15

    sput v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->outstandingCaptures:I
    :try_end_5f
    .catchall {:try_start_5a .. :try_end_5f} :catchall_10a

    .line 290
    :try_start_5f
    sget v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->activeCopies:I

    add-int/2addr v0, v15

    sput v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->activeCopies:I
    :try_end_64
    .catchall {:try_start_5f .. :try_end_64} :catchall_103

    .line 291
    :try_start_64
    sput-wide v6, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastCapture:J

    sget-wide v19, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    sget-wide v6, Lcom/hozonauto/multiwindow/collection/NavCollector;->sequence:J

    add-long v21, v6, v9

    sput-wide v21, Lcom/hozonauto/multiwindow/collection/NavCollector;->sequence:J
    :try_end_6e
    .catchall {:try_start_64 .. :try_end_6e} :catchall_fd

    .line 292
    nop

    .line 293
    const/16 v4, 0xc

    const-wide/16 v11, 0x0

    move-object v5, v2

    move v6, v3

    const-wide/16 v2, 0x0

    move-wide/from16 v9, p2

    move/from16 v24, v15

    move-wide/from16 v7, v19

    move v15, v6

    move-wide/from16 v5, v21

    :try_start_80
    invoke-static/range {v2 .. v12}, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagnosticEvent(JIJJJJ)V

    .line 294
    monitor-exit v16
    :try_end_84
    .catchall {:try_start_80 .. :try_end_84} :catchall_fa

    .line 295
    :try_start_84
    invoke-static/range {p1 .. p1}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->sourceTime(Ljava/lang/Object;)Ljava/lang/Long;

    move-result-object v0

    .line 296
    sget-object v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v2
    :try_end_8b
    .catchall {:try_start_84 .. :try_end_8b} :catchall_f3

    .line 297
    if-eqz v0, :cond_a4

    :try_start_8d
    sget-object v3, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastSource:Ljava/lang/Long;

    if-eqz v3, :cond_9f

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    sget-object v7, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastSource:Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    cmp-long v3, v3, v7

    if-lez v3, :cond_a4

    :cond_9f
    move/from16 v23, v24

    goto :goto_a6

    .line 299
    :catchall_a2
    move-exception v0

    goto :goto_f1

    .line 297
    :cond_a4
    move/from16 v23, v15

    .line 298
    :goto_a6
    sget-wide v3, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    cmp-long v3, v3, v19

    if-nez v3, :cond_b2

    sget-boolean v3, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    if-eqz v3, :cond_b2

    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastSource:Ljava/lang/Long;

    .line 299
    :cond_b2
    monitor-exit v2
    :try_end_b3
    .catchall {:try_start_8d .. :try_end_b3} :catchall_a2

    .line 300
    :try_start_b3
    new-instance v17, Lcom/hozonauto/multiwindow/collection/NavSnapshot;
    :try_end_b5
    .catchall {:try_start_b3 .. :try_end_b5} :catchall_f3

    move-object/from16 v18, p1

    move-wide/from16 v21, v5

    :try_start_b9
    invoke-direct/range {v17 .. v23}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;-><init>(Ljava/lang/Object;JJZ)V
    :try_end_bc
    .catchall {:try_start_b9 .. :try_end_bc} :catchall_ed

    move-object/from16 v2, v17

    .line 301
    :try_start_be
    iput-wide v9, v2, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->gateEpoch:J

    .line 302
    if-eqz v0, :cond_ca

    iget-object v3, v2, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->sourceTime:Ljava/lang/Long;

    invoke-virtual {v0, v3}, Ljava/lang/Long;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_cc

    :cond_ca
    iput-boolean v15, v2, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->inputValid:Z

    .line 303
    :cond_cc
    move-object/from16 v0, p1

    invoke-static {v1, v0, v2, v13, v14}, Lcom/hozonauto/multiwindow/collection/NavCollector;->monitored(Ljava/lang/Runnable;Ljava/lang/Object;Lcom/hozonauto/multiwindow/collection/NavSnapshot;J)Ljava/lang/Runnable;

    move-result-object v0
    :try_end_d2
    .catchall {:try_start_be .. :try_end_d2} :catchall_f3

    .line 308
    nop

    .line 309
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->endCopy()V

    .line 310
    sget-object v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v2

    const-wide/16 v28, 0x0

    const-wide/16 v30, 0x0

    const-wide/16 v21, 0x0

    const/16 v23, 0xd

    const-wide/16 v26, 0x0

    move-wide/from16 v24, v5

    :try_start_e5
    invoke-static/range {v21 .. v31}, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagnosticEvent(JIJJJJ)V

    monitor-exit v2

    .line 303
    return-object v0

    .line 310
    :catchall_ea
    move-exception v0

    monitor-exit v2
    :try_end_ec
    .catchall {:try_start_e5 .. :try_end_ec} :catchall_ea

    throw v0

    .line 304
    :catchall_ed
    move-exception v0

    move-wide/from16 v5, v21

    goto :goto_f4

    .line 299
    :goto_f1
    :try_start_f1
    monitor-exit v2
    :try_end_f2
    .catchall {:try_start_f1 .. :try_end_f2} :catchall_a2

    :try_start_f2
    throw v0
    :try_end_f3
    .catchall {:try_start_f2 .. :try_end_f3} :catchall_f3

    .line 304
    :catchall_f3
    move-exception v0

    :goto_f4
    move-wide v7, v5

    move/from16 v3, v24

    move v15, v3

    const/4 v2, 0x0

    goto :goto_12d

    .line 294
    :catchall_fa
    move-exception v0

    move-wide v4, v5

    goto :goto_100

    :catchall_fd
    move-exception v0

    move/from16 v24, v15

    :goto_100
    move/from16 v3, v24

    goto :goto_10d

    :catchall_103
    move-exception v0

    move/from16 v24, v15

    move v15, v3

    move/from16 v3, v24

    goto :goto_10e

    :catchall_10a
    move-exception v0

    move/from16 v24, v15

    :goto_10d
    move v15, v3

    :goto_10e
    const/4 v2, 0x0

    goto :goto_122

    .line 285
    :cond_110
    move/from16 v24, v15

    move v15, v3

    .line 287
    :goto_113
    const/4 v2, 0x0

    :try_start_114
    invoke-static {v1, v2, v2, v13, v14}, Lcom/hozonauto/multiwindow/collection/NavCollector;->monitored(Ljava/lang/Runnable;Ljava/lang/Object;Lcom/hozonauto/multiwindow/collection/NavSnapshot;J)Ljava/lang/Runnable;

    move-result-object v0

    monitor-exit v16
    :try_end_119
    .catchall {:try_start_114 .. :try_end_119} :catchall_11b

    .line 308
    nop

    .line 287
    return-object v0

    .line 294
    :catchall_11b
    move-exception v0

    move v3, v15

    goto :goto_122

    :catchall_11e
    move-exception v0

    move/from16 v24, v15

    move v15, v3

    :goto_122
    :try_start_122
    monitor-exit v16
    :try_end_123
    .catchall {:try_start_122 .. :try_end_123} :catchall_126

    :try_start_123
    throw v0
    :try_end_124
    .catchall {:try_start_123 .. :try_end_124} :catchall_124

    .line 304
    :catchall_124
    move-exception v0

    goto :goto_12c

    .line 294
    :catchall_126
    move-exception v0

    goto :goto_122

    .line 304
    :catchall_128
    move-exception v0

    move/from16 v24, v15

    move v15, v3

    :goto_12c
    move-wide v7, v4

    .line 305
    :goto_12d
    if-eqz v3, :cond_13d

    :try_start_12f
    sget-object v3, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v3
    :try_end_132
    .catchall {:try_start_12f .. :try_end_132} :catchall_15f

    :try_start_132
    sget v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->outstandingCaptures:I

    add-int/lit8 v0, v0, -0x1

    sput v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->outstandingCaptures:I

    monitor-exit v3

    goto :goto_13d

    :catchall_13a
    move-exception v0

    monitor-exit v3
    :try_end_13c
    .catchall {:try_start_132 .. :try_end_13c} :catchall_13a

    :try_start_13c
    throw v0

    .line 306
    :cond_13d
    :goto_13d
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->captureFailure()V

    invoke-static {v1, v2, v2, v13, v14}, Lcom/hozonauto/multiwindow/collection/NavCollector;->monitored(Ljava/lang/Runnable;Ljava/lang/Object;Lcom/hozonauto/multiwindow/collection/NavSnapshot;J)Ljava/lang/Runnable;

    move-result-object v0
    :try_end_144
    .catchall {:try_start_13c .. :try_end_144} :catchall_15f

    .line 308
    if-eqz v15, :cond_15e

    .line 309
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->endCopy()V

    .line 310
    sget-object v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    const-wide/16 v11, 0x0

    const-wide/16 v13, 0x0

    const-wide/16 v4, 0x0

    const/16 v6, 0xd

    const-wide/16 v9, 0x0

    :try_start_156
    invoke-static/range {v4 .. v14}, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagnosticEvent(JIJJJJ)V

    monitor-exit v1

    goto :goto_15e

    :catchall_15b
    move-exception v0

    monitor-exit v1
    :try_end_15d
    .catchall {:try_start_156 .. :try_end_15d} :catchall_15b

    throw v0

    .line 306
    :cond_15e
    :goto_15e
    return-object v0

    .line 308
    :catchall_15f
    move-exception v0

    if-eqz v15, :cond_17a

    .line 309
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->endCopy()V

    .line 310
    sget-object v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    const-wide/16 v11, 0x0

    const-wide/16 v13, 0x0

    const-wide/16 v4, 0x0

    const/16 v6, 0xd

    const-wide/16 v9, 0x0

    :try_start_172
    invoke-static/range {v4 .. v14}, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagnosticEvent(JIJJJJ)V

    monitor-exit v1

    goto :goto_17a

    :catchall_177
    move-exception v0

    monitor-exit v1
    :try_end_179
    .catchall {:try_start_172 .. :try_end_179} :catchall_177

    throw v0

    .line 312
    :cond_17a
    :goto_17a
    throw v0
.end method

.method private static writerLoop()V
    .registers 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 151
    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->loaded:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-nez v0, :cond_54

    .line 152
    nop

    .line 153
    nop

    .line 155
    :try_start_9
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->context:Landroid/content/Context;

    const-string v4, "nav_collection_v1"

    invoke-virtual {v0, v4, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->preferences:Landroid/content/SharedPreferences;

    .line 156
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->preferences:Landroid/content/SharedPreferences;

    const-string v4, "enabled_intent"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_1b
    .catchall {:try_start_9 .. :try_end_1b} :catchall_1d

    .line 157
    move-object v4, v2

    goto :goto_22

    :catchall_1d
    move-exception v0

    const-string v0, "\u8bbe\u7f6e\u8bfb\u53d6\u5931\u8d25\uff0c\u91c7\u96c6\u5df2\u505c\u6b62"

    move-object v4, v0

    move v0, v3

    .line 158
    :goto_22
    sget-object v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v5

    .line 159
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

    .line 160
    sput-object v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->error:Ljava/lang/String;

    if-eqz v0, :cond_39

    const-string v0, "\u7b49\u5019SR\u6570\u636e"

    goto :goto_3b

    :cond_39
    const-string v0, "\u91c7\u96c6\u5df2\u5173\u95ed"

    :goto_3b
    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->detail:Ljava/lang/String;

    .line 161
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->context:Landroid/content/Context;

    sget-boolean v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    if-eqz v4, :cond_49

    sget-boolean v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryReady:Z

    if-eqz v4, :cond_49

    move v4, v1

    goto :goto_4a

    :cond_49
    move v4, v3

    :goto_4a
    sget-wide v6, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    invoke-static {v0, v4, v6, v7}, Lcom/hozonauto/multiwindow/collection/NavCollector;->steeringControl(Landroid/content/Context;ZJ)V

    .line 162
    monitor-exit v5

    goto :goto_54

    :catchall_51
    move-exception v0

    monitor-exit v5
    :try_end_53
    .catchall {:try_start_25 .. :try_end_53} :catchall_51

    throw v0

    .line 165
    :cond_54
    :goto_54
    nop

    .line 166
    nop

    .line 167
    nop

    .line 168
    nop

    .line 169
    sget-object v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v4

    .line 170
    :goto_5b
    :try_start_5b
    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    if-nez v0, :cond_75

    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->QUEUE:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_75

    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->health:Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;

    if-nez v0, :cond_75

    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->probePending:Z

    if-nez v0, :cond_75

    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V

    goto :goto_5b

    .line 172
    :cond_75
    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->probePending:Z

    const-wide/16 v5, -0x1

    if-eqz v0, :cond_8a

    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    if-eqz v0, :cond_8a

    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryReady:Z

    if-eqz v0, :cond_8a

    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    if-nez v0, :cond_8a

    sget-wide v7, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    goto :goto_8b

    .line 173
    :cond_8a
    move-wide v7, v5

    :goto_8b
    sput-boolean v3, Lcom/hozonauto/multiwindow/collection/NavCollector;->probePending:Z

    .line 174
    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    if-eqz v0, :cond_99

    sget-wide v9, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->intent:Z

    move-wide v11, v9

    move v10, v0

    move-object v9, v2

    goto :goto_b4

    .line 175
    :cond_99
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->QUEUE:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_ad

    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->QUEUE:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;

    move-object v9, v0

    move v10, v3

    move-wide v11, v5

    goto :goto_b4

    .line 176
    :cond_ad
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->health:Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;

    sput-object v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->health:Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;

    move-object v9, v0

    move v10, v3

    move-wide v11, v5

    .line 177
    :goto_b4
    monitor-exit v4
    :try_end_b5
    .catchall {:try_start_5b .. :try_end_b5} :catchall_234

    .line 178
    const-wide/16 v13, 0x0

    cmp-long v0, v11, v13

    const-wide/16 v15, 0x1

    if-ltz v0, :cond_135

    .line 179
    nop

    .line 181
    :try_start_be
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->preferences:Landroid/content/SharedPreferences;

    if-nez v0, :cond_cc

    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->context:Landroid/content/Context;

    const-string v4, "nav_collection_v1"

    invoke-virtual {v0, v4, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->preferences:Landroid/content/SharedPreferences;

    .line 182
    :cond_cc
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v4, "enabled_intent"

    invoke-interface {v0, v4, v10}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v0
    :try_end_dc
    .catchall {:try_start_be .. :try_end_dc} :catchall_dd

    .line 183
    goto :goto_df

    :catchall_dd
    move-exception v0

    move v0, v3

    .line 184
    :goto_df
    sget-object v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v4

    .line 185
    :try_start_e2
    sget-wide v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    cmp-long v5, v5, v11

    if-eqz v5, :cond_eb

    monitor-exit v4

    goto/16 :goto_54

    .line 186
    :cond_eb
    sput-boolean v3, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    .line 187
    if-eqz v10, :cond_f3

    if-eqz v0, :cond_f3

    move v5, v1

    goto :goto_f4

    :cond_f3
    move v5, v3

    :goto_f4
    sput-boolean v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    .line 188
    if-nez v10, :cond_fc

    if-nez v0, :cond_fc

    move v5, v1

    goto :goto_fd

    :cond_fc
    move v5, v3

    :goto_fd
    sput-boolean v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->disableSaveFailed:Z

    .line 189
    sget-object v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->context:Landroid/content/Context;

    sget-boolean v6, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    if-eqz v6, :cond_10b

    sget-boolean v6, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryReady:Z

    if-eqz v6, :cond_10b

    move v6, v1

    goto :goto_10c

    :cond_10b
    move v6, v3

    :goto_10c
    sget-wide v7, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    invoke-static {v5, v6, v7, v8}, Lcom/hozonauto/multiwindow/collection/NavCollector;->steeringControl(Landroid/content/Context;ZJ)V

    .line 190
    sput-wide v13, Lcom/hozonauto/multiwindow/collection/NavCollector;->retryAt:J

    .line 191
    if-nez v0, :cond_124

    .line 192
    sget-wide v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->failures:J

    add-long/2addr v5, v15

    sput-wide v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->failures:J

    .line 193
    if-eqz v10, :cond_11f

    const-string v0, "\u9009\u62e9\u672a\u4fdd\u5b58\uff0c\u91c7\u96c6\u5df2\u505c\u6b62"

    goto :goto_121

    :cond_11f
    const-string v0, "\u5df2\u505c\u6b62\uff0c\u672c\u6b21\u5173\u95ed\u672a\u4fdd\u5b58"

    :goto_121
    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->error:Ljava/lang/String;

    goto :goto_12f

    .line 195
    :cond_124
    sput-object v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->error:Ljava/lang/String;

    if-eqz v10, :cond_12b

    const-string v0, "\u7b49\u5019SR\u6570\u636e"

    goto :goto_12d

    :cond_12b
    const-string v0, "\u91c7\u96c6\u5df2\u5173\u95ed"

    :goto_12d
    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->detail:Ljava/lang/String;

    .line 197
    :goto_12f
    monitor-exit v4

    .line 198
    goto/16 :goto_54

    .line 197
    :catchall_132
    move-exception v0

    monitor-exit v4
    :try_end_134
    .catchall {:try_start_e2 .. :try_end_134} :catchall_132

    throw v0

    .line 200
    :cond_135
    cmp-long v0, v7, v13

    if-ltz v0, :cond_13c

    invoke-static {v7, v8}, Lcom/hozonauto/multiwindow/collection/NavCollector;->appendSteering(J)V

    .line 201
    :cond_13c
    sget-object v7, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v7

    .line 202
    if-nez v9, :cond_14d

    :try_start_141
    sget-object v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v4
    :try_end_144
    .catchall {:try_start_141 .. :try_end_144} :catchall_231

    :try_start_144
    sput-wide v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->probePendingGeneration:J

    monitor-exit v4
    :try_end_147
    .catchall {:try_start_144 .. :try_end_147} :catchall_14a

    :try_start_147
    monitor-exit v7
    :try_end_148
    .catchall {:try_start_147 .. :try_end_148} :catchall_231

    goto/16 :goto_54

    :catchall_14a
    move-exception v0

    :try_start_14b
    monitor-exit v4
    :try_end_14c
    .catchall {:try_start_14b .. :try_end_14c} :catchall_14a

    :try_start_14c
    throw v0

    .line 203
    :cond_14d
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->QUEUE:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_157

    sput-wide v5, Lcom/hozonauto/multiwindow/collection/NavCollector;->probePendingGeneration:J

    .line 204
    :cond_157
    iget-wide v4, v9, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->generation:J

    sget-wide v10, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    cmp-long v0, v4, v10

    if-nez v0, :cond_226

    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    if-eqz v0, :cond_226

    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryReady:Z

    if-eqz v0, :cond_226

    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    if-eqz v0, :cond_16d

    goto/16 :goto_226

    .line 207
    :cond_16d
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sget-wide v10, Lcom/hozonauto/multiwindow/collection/NavCollector;->retryAt:J

    cmp-long v0, v4, v10

    if-gez v0, :cond_187

    sget-wide v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->dropped:J

    add-long/2addr v4, v15

    sput-wide v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->dropped:J

    const-wide/16 v12, 0x0

    const/4 v14, 0x2

    const-wide/16 v10, 0x0

    invoke-static/range {v9 .. v14}, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagnosticWrite(Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;JJI)V

    monitor-exit v7

    goto/16 :goto_54

    .line 208
    :cond_187
    monitor-exit v7
    :try_end_188
    .catchall {:try_start_14c .. :try_end_188} :catchall_231

    .line 210
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    .line 211
    nop

    .line 212
    :try_start_18d
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->STORE:Lcom/hozonauto/multiwindow/collection/NavLogStore;

    iget-object v4, v9, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->record:Ljava/lang/String;

    invoke-virtual {v0, v4}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->append(Ljava/lang/String;)V
    :try_end_194
    .catchall {:try_start_18d .. :try_end_194} :catchall_196

    .line 215
    move-object v0, v2

    goto :goto_199

    .line 213
    :catchall_196
    move-exception v0

    .line 214
    const-string v0, "\u7cfb\u7edf\u65e5\u5fd7\u672a\u63a5\u6536\uff0c\u7b49\u5f85\u91cd\u8bd5"

    .line 216
    :goto_199
    move-wide v4, v13

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    .line 217
    sget-object v6, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v6

    .line 219
    :try_start_1a1
    iget-wide v7, v9, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->generation:J

    sget-wide v17, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    cmp-long v7, v7, v17

    if-nez v7, :cond_21c

    sget-boolean v7, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    if-eqz v7, :cond_21c

    sget-boolean v7, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryReady:Z

    if-eqz v7, :cond_21c

    sget-boolean v7, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    if-eqz v7, :cond_1b6

    goto :goto_21c

    .line 222
    :cond_1b6
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagnosticWriteBefore()V

    .line 223
    if-eqz v0, :cond_1d5

    .line 224
    sget-wide v7, Lcom/hozonauto/multiwindow/collection/NavCollector;->failures:J

    add-long/2addr v7, v15

    sput-wide v7, Lcom/hozonauto/multiwindow/collection/NavCollector;->failures:J

    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->error:Ljava/lang/String;

    sput-wide v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastValidSample:J

    .line 225
    const-wide/16 v4, 0x7530

    add-long/2addr v4, v12

    sput-wide v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->retryAt:J

    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->QUEUE:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    sput-object v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->health:Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;

    .line 226
    const/4 v14, 0x4

    invoke-static/range {v9 .. v14}, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagnosticWrite(Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;JJI)V

    goto :goto_219

    .line 228
    :cond_1d5
    sput-object v2, Lcom/hozonauto/multiwindow/collection/NavCollector;->error:Ljava/lang/String;

    sput-wide v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->retryAt:J

    .line 229
    iget-boolean v0, v9, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->healthOnly:Z

    if-eqz v0, :cond_1e4

    const/4 v14, 0x5

    invoke-static/range {v9 .. v14}, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagnosticWrite(Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;JJI)V

    monitor-exit v6

    goto/16 :goto_54

    .line 230
    :cond_1e4
    sput-wide v12, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastWrite:J

    iget-wide v7, v9, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->sequence:J

    sput-wide v7, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastReceiptSequence:J

    sput-wide v10, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastReceiptStart:J

    .line 231
    iget-boolean v0, v9, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->valid:Z

    if-eqz v0, :cond_20f

    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->latestGate:Z

    if-eqz v0, :cond_20f

    iget-wide v7, v9, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->gateEpoch:J

    sget-wide v14, Lcom/hozonauto/multiwindow/collection/NavCollector;->gateEpoch:J

    cmp-long v0, v7, v14

    if-nez v0, :cond_20f

    iget-wide v7, v9, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->callbackMs:J

    sub-long v7, v12, v7

    const-wide/16 v14, 0xbb8

    cmp-long v0, v7, v14

    if-gtz v0, :cond_20f

    .line 232
    iget-wide v4, v9, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->callbackMs:J

    sput-wide v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastValidSample:J

    const-string v0, "\u91c7\u96c6\u4e2d"

    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->detail:Ljava/lang/String;

    goto :goto_215

    .line 233
    :cond_20f
    sput-wide v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->lastValidSample:J

    const-string v0, "\u6570\u636e\u8d28\u91cf\u4e0d\u8db3\u6216\u5df2\u8fc7\u671f"

    sput-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->detail:Ljava/lang/String;

    .line 234
    :goto_215
    const/4 v14, 0x6

    invoke-static/range {v9 .. v14}, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagnosticWrite(Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;JJI)V

    .line 236
    :goto_219
    monitor-exit v6

    .line 237
    goto/16 :goto_54

    .line 220
    :cond_21c
    :goto_21c
    const/4 v14, 0x3

    invoke-static/range {v9 .. v14}, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagnosticWrite(Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;JJI)V

    monitor-exit v6

    goto/16 :goto_54

    .line 236
    :catchall_223
    move-exception v0

    monitor-exit v6
    :try_end_225
    .catchall {:try_start_1a1 .. :try_end_225} :catchall_223

    throw v0

    .line 205
    :cond_226
    :goto_226
    const-wide/16 v12, 0x0

    const/4 v14, 0x1

    const-wide/16 v10, 0x0

    :try_start_22b
    invoke-static/range {v9 .. v14}, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagnosticWrite(Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;JJI)V

    monitor-exit v7

    goto/16 :goto_54

    .line 208
    :catchall_231
    move-exception v0

    monitor-exit v7
    :try_end_233
    .catchall {:try_start_22b .. :try_end_233} :catchall_231

    throw v0

    .line 177
    :catchall_234
    move-exception v0

    :try_start_235
    monitor-exit v4
    :try_end_236
    .catchall {:try_start_235 .. :try_end_236} :catchall_234

    throw v0
.end method

.method public static appendDecisionSummary(Ljava/lang/StringBuilder;Ljava/lang/Object;)V
    .registers 10

    .line 441
    :try_start_0
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->CURRENT:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    .line 442
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagnosticCurrent()J

    move-result-wide v1

    .line 443
    sget-object v3, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v3
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_8b

    .line 444
    if-eqz v0, :cond_86

    const-wide/16 v4, 0x0

    cmp-long v4, v1, v4

    if-eqz v4, :cond_86

    :try_start_17
    iget-wide v4, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->diagnosticWorkerToken:J

    cmp-long v4, v1, v4

    if-nez v4, :cond_86

    sget-boolean v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    if-eqz v4, :cond_86

    sget-boolean v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryReady:Z

    if-eqz v4, :cond_86

    sget-boolean v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    if-nez v4, :cond_86

    iget-wide v4, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->generation:J

    sget-wide v6, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    cmp-long v4, v4, v6

    if-nez v4, :cond_86

    iget v4, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionCalls:I

    const/4 v5, 0x1

    if-ne v4, v5, :cond_86

    iget-object v4, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionEnvironment:Ljava/lang/Object;

    if-eq v4, p1, :cond_3b

    goto :goto_86

    .line 447
    :cond_3b
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionJson()Ljava/lang/String;

    move-result-object p1

    .line 448
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0x300

    if-le v4, v5, :cond_49

    monitor-exit v3

    return-void

    .line 449
    :cond_49
    const-string v4, " collection_session="

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->STORE:Lcom/hozonauto/multiwindow/collection/NavLogStore;

    invoke-virtual {v4}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->sessionId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v4, " collection_generation="

    .line 450
    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-wide v4, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->generation:J

    invoke-virtual {p0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v4, " collection_seq="

    .line 451
    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-wide v4, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->sequence:J

    invoke-virtual {p0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " worker="

    .line 452
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " selection="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 453
    monitor-exit v3

    goto :goto_8c

    .line 446
    :cond_86
    :goto_86
    monitor-exit v3

    return-void

    .line 453
    :catchall_88
    move-exception p0

    monitor-exit v3
    :try_end_8a
    .catchall {:try_start_17 .. :try_end_8a} :catchall_88

    :try_start_8a
    throw p0
    :try_end_8b
    .catchall {:try_start_8a .. :try_end_8b} :catchall_8b

    .line 454
    :catchall_8b
    move-exception p0

    :goto_8c
    nop

    .line 455
    return-void
.end method

.method public static observeDecisionBegin(Ljava/lang/Object;)V
    .registers 7

    .line 382
    :try_start_0
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->CURRENT:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    .line 383
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagnosticCurrent()J

    move-result-wide v1

    .line 384
    sget-object v3, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v3
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_4c

    .line 385
    if-eqz v0, :cond_47

    const-wide/16 v4, 0x0

    cmp-long v4, v1, v4

    if-eqz v4, :cond_47

    :try_start_17
    iget-wide v4, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->diagnosticWorkerToken:J

    cmp-long v1, v1, v4

    if-nez v1, :cond_47

    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    if-eqz v1, :cond_47

    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryReady:Z

    if-eqz v1, :cond_47

    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    if-nez v1, :cond_47

    iget-wide v1, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->generation:J

    sget-wide v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    cmp-long v1, v1, v4

    if-eqz v1, :cond_32

    goto :goto_47

    .line 387
    :cond_32
    iget v1, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionCalls:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    const/4 v4, 0x2

    invoke-static {v4, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionCalls:I

    .line 388
    iget v1, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionCalls:I

    if-ne v1, v2, :cond_42

    goto :goto_43

    :cond_42
    const/4 p0, 0x0

    :goto_43
    iput-object p0, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionEnvironment:Ljava/lang/Object;

    .line 389
    monitor-exit v3

    goto :goto_4d

    .line 386
    :cond_47
    :goto_47
    monitor-exit v3

    return-void

    .line 389
    :catchall_49
    move-exception p0

    monitor-exit v3
    :try_end_4b
    .catchall {:try_start_17 .. :try_end_4b} :catchall_49

    :try_start_4b
    throw p0
    :try_end_4c
    .catchall {:try_start_4b .. :try_end_4c} :catchall_4c

    .line 390
    :catchall_4c
    move-exception p0

    :goto_4d
    nop

    .line 391
    return-void
.end method

.method public static observeDecisionCoefficients(I)V
    .registers 7

    .line 411
    :try_start_0
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->CURRENT:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    .line 412
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagnosticCurrent()J

    move-result-wide v1

    .line 413
    sget-object v3, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v3
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_4b

    .line 414
    if-eqz v0, :cond_46

    const-wide/16 v4, 0x0

    cmp-long v4, v1, v4

    if-eqz v4, :cond_46

    :try_start_17
    iget-wide v4, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->diagnosticWorkerToken:J

    cmp-long v1, v1, v4

    if-nez v1, :cond_46

    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    if-eqz v1, :cond_46

    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryReady:Z

    if-eqz v1, :cond_46

    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    if-nez v1, :cond_46

    iget-wide v1, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->generation:J

    sget-wide v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    cmp-long v1, v1, v4

    if-nez v1, :cond_46

    iget v1, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionCalls:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_46

    iget-object v1, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionEnvironment:Ljava/lang/Object;

    if-nez v1, :cond_3b

    goto :goto_46

    .line 417
    :cond_3b
    if-ne p0, v2, :cond_40

    const-string p0, "selected_lane"

    goto :goto_42

    :cond_40
    const-string p0, "fallback_zero"

    :goto_42
    iput-object p0, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionCoefficientPath:Ljava/lang/String;

    .line 418
    monitor-exit v3

    goto :goto_4c

    .line 416
    :cond_46
    :goto_46
    monitor-exit v3

    return-void

    .line 418
    :catchall_48
    move-exception p0

    monitor-exit v3
    :try_end_4a
    .catchall {:try_start_17 .. :try_end_4a} :catchall_48

    :try_start_4a
    throw p0
    :try_end_4b
    .catchall {:try_start_4a .. :try_end_4b} :catchall_4b

    .line 419
    :catchall_4b
    move-exception p0

    :goto_4c
    nop

    .line 420
    return-void
.end method

.method public static observeDecisionResult(Ljava/lang/Object;Ljava/lang/String;)V
    .registers 8

    .line 424
    :try_start_0
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->CURRENT:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    .line 425
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagnosticCurrent()J

    move-result-wide v1

    .line 426
    sget-object v3, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v3
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_72

    .line 427
    if-eqz v0, :cond_6d

    const-wide/16 v4, 0x0

    cmp-long v4, v1, v4

    if-eqz v4, :cond_6d

    :try_start_17
    iget-wide v4, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->diagnosticWorkerToken:J

    cmp-long v1, v1, v4

    if-nez v1, :cond_6d

    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    if-eqz v1, :cond_6d

    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryReady:Z

    if-eqz v1, :cond_6d

    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    if-nez v1, :cond_6d

    iget-wide v1, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->generation:J

    sget-wide v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    cmp-long v1, v1, v4

    if-nez v1, :cond_6d

    iget v1, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionCalls:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_6d

    iget-object v1, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionEnvironment:Ljava/lang/Object;

    if-eq v1, p0, :cond_3b

    goto :goto_6d

    .line 430
    :cond_3b
    const-string p0, "generated"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_69

    const-string p0, "gate_off"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_69

    const-string p0, "laneEquationC0_null"

    .line 431
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_69

    const-string p0, "laneState_null"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_69

    const-string p0, "laneEquationC0_empty"

    .line 432
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_64

    goto :goto_69

    .line 433
    :cond_64
    const-string p0, "other"

    iput-object p0, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionResult:Ljava/lang/String;

    goto :goto_6b

    .line 432
    :cond_69
    :goto_69
    iput-object p1, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionResult:Ljava/lang/String;

    .line 434
    :goto_6b
    monitor-exit v3

    goto :goto_73

    .line 429
    :cond_6d
    :goto_6d
    monitor-exit v3

    return-void

    .line 434
    :catchall_6f
    move-exception p0

    monitor-exit v3
    :try_end_71
    .catchall {:try_start_17 .. :try_end_71} :catchall_6f

    :try_start_71
    throw p0
    :try_end_72
    .catchall {:try_start_71 .. :try_end_72} :catchall_72

    .line 435
    :catchall_72
    move-exception p0

    :goto_73
    nop

    .line 436
    return-void
.end method

.method public static observeDecisionSelection(Ljava/lang/Object;IIFII)V
    .registers 12

    .line 396
    :try_start_0
    sget-object v0, Lcom/hozonauto/multiwindow/collection/NavCollector;->CURRENT:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;

    .line 397
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->diagnosticCurrent()J

    move-result-wide v1

    .line 398
    sget-object v3, Lcom/hozonauto/multiwindow/collection/NavCollector;->LOCK:Ljava/lang/Object;

    monitor-enter v3
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_4e

    .line 399
    if-eqz v0, :cond_49

    const-wide/16 v4, 0x0

    cmp-long v4, v1, v4

    if-eqz v4, :cond_49

    :try_start_17
    iget-wide v4, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->diagnosticWorkerToken:J

    cmp-long v1, v1, v4

    if-nez v1, :cond_49

    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->accepting:Z

    if-eqz v1, :cond_49

    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->entryReady:Z

    if-eqz v1, :cond_49

    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/NavCollector;->savePending:Z

    if-nez v1, :cond_49

    iget-wide v1, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->generation:J

    sget-wide v4, Lcom/hozonauto/multiwindow/collection/NavCollector;->generation:J

    cmp-long v1, v1, v4

    if-nez v1, :cond_49

    iget v1, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionCalls:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_49

    iget-object v1, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionEnvironment:Ljava/lang/Object;

    if-eq v1, p0, :cond_3b

    goto :goto_49

    .line 402
    :cond_3b
    iput-boolean v2, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionSelectionObserved:Z

    .line 403
    iput p1, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionSlot:I

    iput p2, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionState:I

    iput p3, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionC0:F

    .line 404
    iput p4, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionId:I

    iput p5, v0, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->decisionIdStatus:I

    .line 405
    monitor-exit v3

    goto :goto_4f

    .line 401
    :cond_49
    :goto_49
    monitor-exit v3

    return-void

    .line 405
    :catchall_4b
    move-exception p0

    monitor-exit v3
    :try_end_4d
    .catchall {:try_start_17 .. :try_end_4d} :catchall_4b

    :try_start_4d
    throw p0
    :try_end_4e
    .catchall {:try_start_4d .. :try_end_4e} :catchall_4e

    .line 406
    :catchall_4e
    move-exception p0

    :goto_4f
    nop

    .line 407
    return-void
.end method
