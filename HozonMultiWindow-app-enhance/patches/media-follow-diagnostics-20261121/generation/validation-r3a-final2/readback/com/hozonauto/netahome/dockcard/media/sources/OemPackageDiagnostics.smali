.class final Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;
.super Ljava/lang/Object;
.source "OemPackageDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;,
        Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;,
        Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;
    }
.end annotation


# static fields
.field private static final COALESCED:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final DRAIN:Ljava/lang/Runnable;

.field private static final DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final LAST:[J

.field private static final MAIN:Landroid/os/Handler;

.field private static final PENDING:[Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;

.field private static final SIGNERS:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final SUPPRESSED:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final WORK:Ljava/util/concurrent/ThreadPoolExecutor;

.field private static volatile access:Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;

.field private static volatile application:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile candidate:Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;

.field private static posted:Z

.field private static warming:Z

.field private static window:J

.field private static windowRows:I


# direct methods
.method static constructor <clinit>()V
    .registers 10

    .line 29
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->MAIN:Landroid/os/Handler;

    .line 30
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->SUPPRESSED:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->COALESCED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 31
    new-instance v1, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/ArrayBlockingQueue;

    const/4 v0, 0x2

    invoke-direct {v7, v0}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    new-instance v8, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$1;

    invoke-direct {v8}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$1;-><init>()V

    new-instance v9, Ljava/util/concurrent/ThreadPoolExecutor$AbortPolicy;

    invoke-direct {v9}, Ljava/util/concurrent/ThreadPoolExecutor$AbortPolicy;-><init>()V

    const/4 v2, 0x1

    const/4 v3, 0x1

    const-wide/16 v4, 0x1e

    invoke-direct/range {v1 .. v9}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;Ljava/util/concurrent/RejectedExecutionHandler;)V

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->WORK:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 35
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->WORK:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    .line 36
    const/16 v1, 0x16

    new-array v1, v1, [J

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->LAST:[J

    .line 39
    new-array v0, v0, [Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->PENDING:[Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;

    .line 42
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->application:Ljava/lang/ref/WeakReference;

    .line 44
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->SIGNERS:Ljava/util/LinkedHashMap;

    .line 144
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$3;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$3;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->DRAIN:Ljava/lang/Runnable;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;)Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;
    .registers 1

    .line 28
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->access:Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;

    return-object p0
.end method

.method static synthetic access$100()Ljava/util/concurrent/atomic/AtomicLong;
    .registers 1

    .line 28
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    return-object v0
.end method

.method static synthetic access$200()[Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;
    .registers 1

    .line 28
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->PENDING:[Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;

    return-object v0
.end method

.method static synthetic access$302(Z)Z
    .registers 1

    .line 28
    sput-boolean p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->posted:Z

    return p0
.end method

.method static synthetic access$400(Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;)V
    .registers 1

    .line 28
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->snapshot(Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;)V

    return-void
.end method

.method static synthetic access$500(Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;)V
    .registers 5

    .line 28
    invoke-static {p0, p1, p2, p3, p4}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->write(Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;)V

    return-void
.end method

.method private static declared-synchronized budget(II)Z
    .registers 13

    const-class v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;

    monitor-enter v0

    .line 87
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-lt p1, v1, :cond_5e

    const/16 v3, 0xa

    if-le p1, v3, :cond_c

    goto :goto_5e

    .line 88
    :cond_c
    :try_start_c
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    mul-int/lit8 p0, p0, 0xb

    add-int/2addr p0, p1

    .line 89
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->LAST:[J

    aget-wide v5, p1, p0

    const-wide/16 v7, 0x0

    cmp-long p1, v5, v7

    if-eqz p1, :cond_30

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->LAST:[J

    aget-wide v5, p1, p0

    sub-long v5, v3, v5

    const-wide/16 v9, 0x1388

    cmp-long p1, v5, v9

    if-gez p1, :cond_30

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->SUPPRESSED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_2e
    .catchall {:try_start_c .. :try_end_2e} :catchall_5b

    monitor-exit v0

    return v2

    .line 90
    :cond_30
    :try_start_30
    sget-wide v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->window:J

    cmp-long p1, v5, v7

    if-eqz p1, :cond_40

    sget-wide v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->window:J

    sub-long v5, v3, v5

    const-wide/16 v7, 0x2710

    cmp-long p1, v5, v7

    if-ltz p1, :cond_44

    :cond_40
    sput-wide v3, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->window:J

    sput v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->windowRows:I

    .line 91
    :cond_44
    sget p1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->windowRows:I

    const/4 v5, 0x4

    if-lt p1, v5, :cond_50

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->SUPPRESSED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_4e
    .catchall {:try_start_30 .. :try_end_4e} :catchall_5b

    monitor-exit v0

    return v2

    .line 92
    :cond_50
    :try_start_50
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->LAST:[J

    aput-wide v3, p1, p0

    sget p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->windowRows:I

    add-int/2addr p0, v1

    sput p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->windowRows:I
    :try_end_59
    .catchall {:try_start_50 .. :try_end_59} :catchall_5b

    monitor-exit v0

    return v1

    .line 86
    :catchall_5b
    move-exception p0

    :try_start_5c
    monitor-exit v0
    :try_end_5d
    .catchall {:try_start_5c .. :try_end_5d} :catchall_5b

    throw p0

    .line 87
    :cond_5e
    :goto_5e
    monitor-exit v0

    return v2
.end method

.method static candidate(IIIIILjava/lang/String;IJJJJLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V
    .registers 33

    .line 129
    :try_start_0
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;

    invoke-static/range {p5 .. p5}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->packageString(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b

    move-object/from16 v6, p5

    goto :goto_e

    :cond_b
    const-string v1, "unknown"

    move-object v6, v1

    :goto_e
    move/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v7, p6

    move-wide/from16 v8, p7

    move-wide/from16 v10, p9

    move-wide/from16 v12, p11

    move-wide/from16 v14, p13

    move-object/from16 v16, p15

    invoke-direct/range {v0 .. v16}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;-><init>(IIIIILjava/lang/String;IJJJJLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->candidate:Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;
    :try_end_29
    .catchall {:try_start_0 .. :try_end_29} :catchall_2a

    .line 130
    goto :goto_30

    :catchall_2a
    move-exception v0

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 131
    :goto_30
    return-void
.end method

.method private static capture(IILjava/lang/Object;J)V
    .registers 24

    .line 98
    move/from16 v1, p0

    move-object/from16 v2, p2

    :try_start_4
    invoke-static/range {p0 .. p1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->budget(II)Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    .line 99
    :cond_b
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v3

    .line 100
    const-string v7, "unknown"

    const/16 v16, 0x0

    const/4 v8, 0x1

    if-nez v1, :cond_1d

    move/from16 v0, v16

    goto :goto_1e

    :cond_1d
    move v0, v8

    .line 101
    :goto_1e
    sget-object v9, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->access:Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;

    .line 102
    const/4 v10, -0x1

    if-ne v1, v8, :cond_97

    if-eqz v9, :cond_97

    .line 103
    iget v0, v9, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->packageLookup:I

    .line 104
    iget-object v11, v9, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->metadata:Ljava/lang/Class;

    if-eqz v11, :cond_94

    if-eqz v2, :cond_94

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v11

    iget-object v12, v9, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->metadata:Ljava/lang/Class;

    if-eq v11, v12, :cond_37

    goto/16 :goto_94

    .line 106
    :cond_37
    iget-boolean v11, v9, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->packageReadFailed:Z

    const/16 v12, 0x8

    if-eqz v11, :cond_3e

    goto :goto_74

    .line 107
    :cond_3e
    iget-object v11, v9, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->pkg:Ljava/lang/reflect/Field;
    :try_end_40
    .catchall {:try_start_4 .. :try_end_40} :catchall_fa

    if-eqz v11, :cond_73

    .line 108
    :try_start_42
    iget-object v0, v9, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->pkg:Ljava/lang/reflect/Field;

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 109
    if-eqz v0, :cond_6c

    const-string v11, ""

    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_53

    goto :goto_6c

    .line 110
    :cond_53
    instance-of v11, v0, Ljava/lang/String;

    if-eqz v11, :cond_6a

    move-object v11, v0

    check-cast v11, Ljava/lang/String;

    invoke-static {v11}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->packageString(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_6a

    check-cast v0, Ljava/lang/String;
    :try_end_62
    .catchall {:try_start_42 .. :try_end_62} :catchall_6f

    const/16 v7, 0x9

    move/from16 v18, v7

    move-object v7, v0

    move/from16 v0, v18

    goto :goto_6d

    .line 111
    :cond_6a
    const/4 v0, 0x6

    goto :goto_6d

    .line 109
    :cond_6c
    :goto_6c
    const/4 v0, 0x5

    .line 112
    :goto_6d
    move v12, v0

    goto :goto_74

    :catchall_6f
    move-exception v0

    :try_start_70
    iput-boolean v8, v9, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->packageReadFailed:Z
    :try_end_72
    .catchall {:try_start_70 .. :try_end_72} :catchall_fa

    goto :goto_74

    .line 107
    :cond_73
    move v12, v0

    .line 113
    :goto_74
    :try_start_74
    iget-object v0, v9, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->play:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_7f

    iget-object v0, v9, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->play:Ljava/lang/reflect/Field;

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v0
    :try_end_7e
    .catchall {:try_start_74 .. :try_end_7e} :catchall_82

    goto :goto_80

    :cond_7f
    move v0, v10

    :goto_80
    move v11, v0

    goto :goto_84

    :catchall_82
    move-exception v0

    move v11, v10

    .line 114
    :goto_84
    :try_start_84
    iget-object v0, v9, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->newPlay:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_91

    iget-object v0, v9, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->newPlay:Ljava/lang/reflect/Field;

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0
    :try_end_8e
    .catchall {:try_start_84 .. :try_end_8e} :catchall_90

    move v10, v0

    goto :goto_91

    :catchall_90
    move-exception v0

    :cond_91
    :goto_91
    move v9, v11

    move v0, v12

    goto :goto_98

    .line 104
    :cond_94
    :goto_94
    const/4 v0, 0x7

    move v9, v10

    goto :goto_98

    .line 117
    :cond_97
    move v9, v10

    :goto_98
    move v2, v8

    move v8, v0

    :try_start_9a
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;

    .line 118
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v11

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v12

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v13

    if-ne v12, v13, :cond_ac

    move v12, v2

    goto :goto_ae

    :cond_ac
    move/from16 v12, v16

    .line 119
    :goto_ae
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v13

    sub-long/2addr v13, v3

    const-wide/16 v3, 0x3e8

    div-long/2addr v13, v3

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v15

    move-wide/from16 v3, p3

    move/from16 v17, v2

    move/from16 v2, p1

    invoke-direct/range {v0 .. v15}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;-><init>(IIJJLjava/lang/String;IIIIIJLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    .line 120
    const-class v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;

    monitor-enter v1
    :try_end_c6
    .catchall {:try_start_9a .. :try_end_c6} :catchall_fa

    .line 121
    :try_start_c6
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->PENDING:[Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;

    aget-object v2, v2, p0

    if-eqz v2, :cond_d1

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->COALESCED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    :cond_d1
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->PENDING:[Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;

    aput-object v0, v2, p0

    .line 122
    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->posted:Z

    if-nez v0, :cond_f5

    sput-boolean v17, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->posted:Z

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->MAIN:Landroid/os/Handler;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->DRAIN:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result v0

    if-nez v0, :cond_f5

    sput-boolean v16, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->posted:Z

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->PENDING:[Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;

    const/4 v2, 0x0

    aput-object v2, v0, v16

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->PENDING:[Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;

    aput-object v2, v0, v17

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 123
    :cond_f5
    monitor-exit v1

    .line 124
    goto :goto_100

    .line 123
    :catchall_f7
    move-exception v0

    monitor-exit v1
    :try_end_f9
    .catchall {:try_start_c6 .. :try_end_f9} :catchall_f7

    :try_start_f9
    throw v0
    :try_end_fa
    .catchall {:try_start_f9 .. :try_end_fa} :catchall_fa

    .line 124
    :catchall_fa
    move-exception v0

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 125
    :goto_100
    return-void
.end method

.method private static jsonDigit(C)Z
    .registers 2

    .line 239
    const/16 v0, 0x30

    if-lt p0, v0, :cond_a

    const/16 v0, 0x39

    if-gt p0, v0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method private static jsonNumber(Ljava/lang/String;I)I
    .registers 6

    .line 262
    nop

    .line 263
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x2d

    if-ne v0, v1, :cond_b

    add-int/lit8 p1, p1, 0x1

    .line 264
    :cond_b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v2, -0x1

    if-ne p1, v0, :cond_13

    return v2

    .line 265
    :cond_13
    add-int/lit8 v0, p1, 0x1

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    .line 266
    const/16 v3, 0x30

    if-eq p1, v3, :cond_3a

    .line 267
    const/16 v3, 0x31

    if-lt p1, v3, :cond_39

    const/16 v3, 0x39

    if-le p1, v3, :cond_26

    goto :goto_39

    .line 268
    :cond_26
    :goto_26
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-ge v0, p1, :cond_3a

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p1

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->jsonDigit(C)Z

    move-result p1

    if-eqz p1, :cond_3a

    add-int/lit8 v0, v0, 0x1

    goto :goto_26

    .line 267
    :cond_39
    :goto_39
    return v2

    .line 270
    :cond_3a
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-ge v0, p1, :cond_62

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v3, 0x2e

    if-ne p1, v3, :cond_62

    .line 271
    add-int/lit8 v0, v0, 0x1

    move p1, v0

    .line 272
    :goto_4b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge p1, v3, :cond_5e

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->jsonDigit(C)Z

    move-result v3

    if-eqz v3, :cond_5e

    add-int/lit8 p1, p1, 0x1

    goto :goto_4b

    .line 273
    :cond_5e
    if-ne p1, v0, :cond_61

    return v2

    :cond_61
    move v0, p1

    .line 275
    :cond_62
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-ge v0, p1, :cond_a8

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v3, 0x65

    if-eq p1, v3, :cond_78

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v3, 0x45

    if-ne p1, v3, :cond_a8

    .line 276
    :cond_78
    add-int/lit8 v0, v0, 0x1

    .line 277
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-ge v0, p1, :cond_90

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v3, 0x2b

    if-eq p1, v3, :cond_8e

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p1

    if-ne p1, v1, :cond_90

    :cond_8e
    add-int/lit8 v0, v0, 0x1

    .line 278
    :cond_90
    move p1, v0

    .line 279
    :goto_91
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge p1, v1, :cond_a4

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->jsonDigit(C)Z

    move-result v1

    if-eqz v1, :cond_a4

    add-int/lit8 p1, p1, 0x1

    goto :goto_91

    .line 280
    :cond_a4
    if-ne p1, v0, :cond_a7

    return v2

    :cond_a7
    move v0, p1

    .line 282
    :cond_a8
    return v0
.end method

.method private static jsonSpace(Ljava/lang/String;I)I
    .registers 4

    .line 232
    nop

    :goto_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p1, v0, :cond_1f

    .line 233
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 234
    const/16 v1, 0x20

    if-eq v0, v1, :cond_1c

    const/16 v1, 0x9

    if-eq v0, v1, :cond_1c

    const/16 v1, 0xd

    if-eq v0, v1, :cond_1c

    const/16 v1, 0xa

    if-eq v0, v1, :cond_1c

    goto :goto_1f

    .line 235
    :cond_1c
    add-int/lit8 p1, p1, 0x1

    .line 236
    goto :goto_1

    .line 237
    :cond_1f
    :goto_1f
    return p1
.end method

.method private static jsonString(Ljava/lang/String;I)I
    .registers 8

    .line 241
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, -0x1

    if-ge p1, v0, :cond_85

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x22

    if-eq v0, v2, :cond_11

    goto/16 :goto_85

    .line 242
    :cond_11
    add-int/lit8 p1, p1, 0x1

    :goto_13
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p1, v0, :cond_84

    .line 243
    add-int/lit8 v0, p1, 0x1

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    .line 244
    if-ne p1, v2, :cond_22

    return v0

    .line 245
    :cond_22
    const/16 v3, 0x20

    if-ge p1, v3, :cond_27

    return v1

    .line 246
    :cond_27
    const/16 v3, 0x5c

    if-ne p1, v3, :cond_82

    .line 247
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-ne v0, p1, :cond_32

    return v1

    .line 248
    :cond_32
    add-int/lit8 p1, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 249
    const/16 v4, 0x75

    const/16 v5, 0x66

    if-ne v0, v4, :cond_67

    .line 250
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, p1

    const/4 v3, 0x4

    if-ge v0, v3, :cond_47

    return v1

    .line 251
    :cond_47
    add-int/lit8 v0, p1, 0x4

    :goto_49
    if-ge p1, v0, :cond_83

    .line 252
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 253
    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->jsonDigit(C)Z

    move-result v4

    if-nez v4, :cond_64

    const/16 v4, 0x61

    if-lt v3, v4, :cond_5b

    if-le v3, v5, :cond_64

    :cond_5b
    const/16 v4, 0x41

    if-lt v3, v4, :cond_63

    const/16 v4, 0x46

    if-le v3, v4, :cond_64

    :cond_63
    return v1

    .line 251
    :cond_64
    add-int/lit8 p1, p1, 0x1

    goto :goto_49

    .line 255
    :cond_67
    if-eq v0, v2, :cond_83

    if-eq v0, v3, :cond_83

    const/16 v3, 0x2f

    if-eq v0, v3, :cond_83

    const/16 v3, 0x62

    if-eq v0, v3, :cond_83

    if-eq v0, v5, :cond_83

    const/16 v3, 0x6e

    if-eq v0, v3, :cond_83

    const/16 v3, 0x72

    if-eq v0, v3, :cond_83

    const/16 v3, 0x74

    if-eq v0, v3, :cond_83

    .line 256
    return v1

    .line 246
    :cond_82
    move p1, v0

    .line 258
    :cond_83
    goto :goto_13

    .line 259
    :cond_84
    return v1

    .line 241
    :cond_85
    :goto_85
    return v1
.end method

.method private static jsonValue(Ljava/lang/String;II)I
    .registers 10

    .line 285
    const/4 v0, -0x1

    if-ltz p1, :cond_d8

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-lt p1, v1, :cond_b

    goto/16 :goto_d8

    .line 286
    :cond_b
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 287
    const/16 v2, 0x22

    if-ne v1, v2, :cond_18

    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->jsonString(Ljava/lang/String;I)I

    move-result p0

    return p0

    .line 288
    :cond_18
    const/16 v2, 0x2d

    if-eq v1, v2, :cond_d3

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->jsonDigit(C)Z

    move-result v2

    if-eqz v2, :cond_24

    goto/16 :goto_d3

    .line 289
    :cond_24
    const/16 v2, 0x74

    if-ne v1, v2, :cond_33

    const-string v2, "true"

    invoke-virtual {p0, v2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_33

    add-int/lit8 p1, p1, 0x4

    return p1

    .line 290
    :cond_33
    const/16 v2, 0x66

    if-ne v1, v2, :cond_42

    const-string v2, "false"

    invoke-virtual {p0, v2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_42

    add-int/lit8 p1, p1, 0x5

    return p1

    .line 291
    :cond_42
    const/16 v2, 0x6e

    if-ne v1, v2, :cond_51

    const-string v2, "null"

    invoke-virtual {p0, v2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_51

    add-int/lit8 p1, p1, 0x4

    return p1

    .line 292
    :cond_51
    const/16 v2, 0x5b

    const/16 v3, 0x7b

    if-eq v1, v2, :cond_5a

    if-eq v1, v3, :cond_5a

    return v0

    .line 294
    :cond_5a
    const/16 v2, 0x10

    if-lt p2, v2, :cond_5f

    return v0

    .line 295
    :cond_5f
    const/4 v2, 0x0

    const/4 v4, 0x1

    if-ne v1, v3, :cond_65

    move v1, v4

    goto :goto_66

    :cond_65
    move v1, v2

    :goto_66
    if-eqz v1, :cond_6b

    const/16 v3, 0x7d

    goto :goto_6d

    :cond_6b
    const/16 v3, 0x5d

    .line 296
    :goto_6d
    add-int/2addr p1, v4

    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->jsonSpace(Ljava/lang/String;I)I

    move-result p1

    .line 297
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    if-ge p1, v5, :cond_80

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-ne v5, v3, :cond_80

    add-int/2addr p1, v4

    return p1

    .line 298
    :cond_80
    nop

    :goto_81
    const/16 v5, 0x80

    if-ge v2, v5, :cond_d2

    .line 299
    if-eqz v1, :cond_a9

    .line 300
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->jsonString(Ljava/lang/String;I)I

    move-result p1

    if-gez p1, :cond_8e

    return v0

    .line 301
    :cond_8e
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->jsonSpace(Ljava/lang/String;I)I

    move-result p1

    .line 302
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    if-eq p1, v5, :cond_a8

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x3a

    if-eq v5, v6, :cond_a1

    goto :goto_a8

    .line 303
    :cond_a1
    add-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->jsonSpace(Ljava/lang/String;I)I

    move-result p1

    goto :goto_a9

    .line 302
    :cond_a8
    :goto_a8
    return v0

    .line 305
    :cond_a9
    :goto_a9
    add-int/lit8 v5, p2, 0x1

    invoke-static {p0, p1, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->jsonValue(Ljava/lang/String;II)I

    move-result p1

    if-gez p1, :cond_b2

    return v0

    .line 306
    :cond_b2
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->jsonSpace(Ljava/lang/String;I)I

    move-result p1

    .line 307
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    if-ne p1, v5, :cond_bd

    return v0

    .line 308
    :cond_bd
    add-int/lit8 v5, p1, 0x1

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    .line 309
    if-ne p1, v3, :cond_c6

    return v5

    .line 310
    :cond_c6
    const/16 v6, 0x2c

    if-eq p1, v6, :cond_cb

    return v0

    .line 311
    :cond_cb
    invoke-static {p0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->jsonSpace(Ljava/lang/String;I)I

    move-result p1

    .line 298
    add-int/lit8 v2, v2, 0x1

    goto :goto_81

    .line 313
    :cond_d2
    return v0

    .line 288
    :cond_d3
    :goto_d3
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->jsonNumber(Ljava/lang/String;I)I

    move-result p0

    return p0

    .line 285
    :cond_d8
    :goto_d8
    return v0
.end method

.method private static membership(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)[I
    .registers 13

    .line 317
    const/4 v0, 0x3

    new-array v1, v0, [I

    const/4 v2, 0x0

    const/4 v3, -0x1

    aput v3, v1, v2

    const/4 v4, 0x1

    aput v4, v1, v4

    const/4 v5, 0x2

    aput v3, v1, v5

    .line 319
    :try_start_d
    const-string v6, "music_sources_v1"

    invoke-virtual {p0, v6, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 320
    invoke-interface {p0, p1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1b

    move v6, v4

    goto :goto_1c

    :cond_1b
    move v6, v2

    :goto_1c
    aput v6, v1, v2

    .line 321
    aget v6, v1, v2

    if-nez v6, :cond_25

    aput v2, v1, v4

    return-object v1

    .line 322
    :cond_25
    const/4 v6, 0x0

    invoke-interface {p0, p1, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_2a
    .catch Ljava/lang/ClassCastException; {:try_start_d .. :try_end_2a} :catch_b3
    .catchall {:try_start_d .. :try_end_2a} :catchall_b1

    .line 324
    nop

    .line 325
    aput v5, v1, v4

    .line 326
    if-eqz p0, :cond_b0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const v6, 0x8000

    if-le p1, v6, :cond_3a

    goto/16 :goto_b0

    .line 328
    :cond_3a
    :try_start_3a
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->strictArray(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_41

    return-object v1

    .line 329
    :cond_41
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p0

    const/16 v6, 0x80

    if-le p0, v6, :cond_4f

    return-object v1

    .line 330
    :cond_4f
    nop

    .line 331
    move p0, v2

    move v6, p0

    :goto_52
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge p0, v7, :cond_9a

    .line 332
    invoke-virtual {p1, p0}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    .line 333
    if-eqz p3, :cond_7d

    .line 334
    instance-of v8, v7, Lorg/json/JSONObject;

    if-nez v8, :cond_63

    return-object v1

    .line 335
    :cond_63
    check-cast v7, Lorg/json/JSONObject;

    const-string v8, "package"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 336
    instance-of v8, v7, Ljava/lang/String;

    if-eqz v8, :cond_7c

    move-object v8, v7

    check-cast v8, Ljava/lang/String;

    invoke-static {v8}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->packageString(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_79

    goto :goto_7c

    .line 337
    :cond_79
    check-cast v7, Ljava/lang/String;

    .line 338
    goto :goto_8d

    .line 336
    :cond_7c
    :goto_7c
    return-object v1

    .line 339
    :cond_7d
    instance-of v8, v7, Ljava/lang/String;

    if-eqz v8, :cond_99

    move-object v8, v7

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_8b

    goto :goto_99

    .line 340
    :cond_8b
    check-cast v7, Ljava/lang/String;

    .line 342
    :goto_8d
    if-eqz p2, :cond_96

    invoke-virtual {p2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_96

    move v6, v4

    .line 331
    :cond_96
    add-int/lit8 p0, p0, 0x1

    goto :goto_52

    .line 339
    :cond_99
    :goto_99
    return-object v1

    .line 344
    :cond_9a
    aput v0, v1, v4

    .line 345
    if-eqz p2, :cond_a9

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_a9

    if-eqz v6, :cond_a7

    move v2, v4

    :cond_a7
    aput v2, v1, v5
    :try_end_a9
    .catchall {:try_start_3a .. :try_end_a9} :catchall_aa

    .line 346
    :cond_a9
    goto :goto_af

    :catchall_aa
    move-exception p0

    aput v5, v1, v4

    aput v3, v1, v5

    .line 347
    :goto_af
    return-object v1

    .line 326
    :cond_b0
    :goto_b0
    return-object v1

    .line 324
    :catchall_b1
    move-exception p0

    return-object v1

    .line 323
    :catch_b3
    move-exception p0

    aput v5, v1, v4

    return-object v1
.end method

.method static metadata(ILjava/lang/Object;J)V
    .registers 5

    .line 95
    const/4 v0, 0x1

    invoke-static {v0, p0, p1, p2, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->capture(IILjava/lang/Object;J)V

    return-void
.end method

.method private static packageString(Ljava/lang/String;)Z
    .registers 6

    .line 79
    const/4 v0, 0x0

    if-eqz p0, :cond_45

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_45

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xff

    if-le v1, v2, :cond_12

    goto :goto_45

    .line 80
    :cond_12
    move v1, v0

    move v2, v1

    :goto_14
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v1, v3, :cond_44

    .line 81
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x2e

    if-ne v3, v4, :cond_24

    const/4 v2, 0x1

    goto :goto_41

    .line 82
    :cond_24
    const/16 v4, 0x61

    if-lt v3, v4, :cond_2c

    const/16 v4, 0x7a

    if-le v3, v4, :cond_41

    :cond_2c
    const/16 v4, 0x41

    if-lt v3, v4, :cond_34

    const/16 v4, 0x5a

    if-le v3, v4, :cond_41

    :cond_34
    const/16 v4, 0x30

    if-lt v3, v4, :cond_3c

    const/16 v4, 0x39

    if-le v3, v4, :cond_41

    :cond_3c
    const/16 v4, 0x5f

    if-eq v3, v4, :cond_41

    return v0

    .line 80
    :cond_41
    :goto_41
    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    .line 84
    :cond_44
    return v2

    .line 79
    :cond_45
    :goto_45
    return v0
.end method

.method private static snapshot(Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;)V
    .registers 17

    .line 149
    move-object/from16 v1, p0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-eq v0, v2, :cond_12

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    return-void

    .line 150
    :cond_12
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v4

    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->candidate:Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;

    .line 151
    nop

    .line 152
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->access:Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->diagnosticHelper()Ljava/lang/Object;

    move-result-object v6

    .line 153
    const/4 v8, 0x0

    if-eqz v6, :cond_28

    const/4 v9, 0x1

    goto :goto_29

    :cond_28
    move v9, v8

    .line 154
    :goto_29
    const/16 v10, 0x9

    if-eqz v0, :cond_b0

    iget-object v12, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->icons:Ljava/lang/reflect/Field;

    if-eqz v12, :cond_b0

    iget-object v12, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->id:Ljava/lang/reflect/Method;

    if-eqz v12, :cond_b0

    if-eqz v6, :cond_b0

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v12

    iget-object v13, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->helper:Ljava/lang/Class;

    if-ne v12, v13, :cond_b0

    .line 155
    :try_start_3f
    iget-object v12, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->icons:Ljava/lang/reflect/Field;

    invoke-virtual {v12, v6}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 156
    instance-of v12, v6, Ljava/util/List;

    if-eqz v12, :cond_a7

    check-cast v6, Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v12

    .line 157
    const/16 v13, 0x80

    if-gt v12, v13, :cond_a7

    iget v13, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->pkgState:I

    if-ne v13, v10, :cond_59

    move v13, v8

    goto :goto_5a

    :cond_59
    const/4 v13, -0x1

    :goto_5a
    move v14, v8

    move v15, v14

    :goto_5c
    if-ge v14, v12, :cond_aa

    .line 158
    invoke-interface {v6, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    if-eqz v7, :cond_a4

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v11

    iget-object v10, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->icon:Ljava/lang/Class;

    if-eq v11, v10, :cond_6d

    goto :goto_a4

    .line 159
    :cond_6d
    iget-object v10, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;->id:Ljava/lang/reflect/Method;

    new-array v11, v8, [Ljava/lang/Object;

    invoke-virtual {v10, v7, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    iget v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->source:I

    if-ne v7, v10, :cond_80

    const/4 v15, 0x1

    .line 160
    :cond_80
    invoke-static {v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v7

    .line 161
    iget v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->pkgState:I

    const/16 v11, 0x9

    if-ne v10, v11, :cond_9f

    if-eqz v7, :cond_9f

    iget-object v10, v7, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_9f

    iget-object v7, v7, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    iget-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->pkg:Ljava/lang/String;

    invoke-virtual {v7, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7
    :try_end_9c
    .catchall {:try_start_3f .. :try_end_9c} :catchall_ab

    if-eqz v7, :cond_9f

    const/4 v13, 0x1

    .line 157
    :cond_9f
    add-int/lit8 v14, v14, 0x1

    const/16 v10, 0x9

    goto :goto_5c

    .line 158
    :cond_a4
    :goto_a4
    const/4 v13, -0x1

    const/4 v15, -0x1

    goto :goto_aa

    .line 164
    :cond_a7
    const/4 v12, -0x1

    const/4 v13, -0x1

    const/4 v15, -0x1

    :cond_aa
    :goto_aa
    goto :goto_b3

    :catchall_ab
    move-exception v0

    const/4 v12, -0x1

    const/4 v13, -0x1

    const/4 v15, -0x1

    goto :goto_b3

    .line 165
    :cond_b0
    const/4 v12, -0x1

    const/4 v13, -0x1

    const/4 v15, -0x1

    :goto_b3
    iget v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->pkgState:I

    const/16 v11, 0x9

    if-ne v0, v11, :cond_c0

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->pkg:Ljava/lang/String;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byPackage(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    goto :goto_c1

    :cond_c0
    const/4 v0, 0x0

    .line 166
    :goto_c1
    const-string v6, ""

    if-eqz v0, :cond_ce

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v7

    if-eqz v7, :cond_ce

    iget-object v7, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->signerSha256:Ljava/lang/String;

    goto :goto_cf

    :cond_ce
    move-object v7, v6

    .line 167
    :goto_cf
    iget v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->source:I

    invoke-static {v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v10

    .line 168
    if-nez v10, :cond_d8

    goto :goto_da

    :cond_d8
    iget-object v6, v10, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    .line 169
    :goto_da
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "v=2 pid="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " kind="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->kind:I

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " seq="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    move v14, v9

    iget-wide v8, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->seq:J

    invoke-virtual {v10, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " source="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->source:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " event_ms="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-wide v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->at:J

    invoke-virtual {v8, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " main_ms="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " field_state="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->pkgState:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " pkg="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->pkg:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " meta_playing="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->playing:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " meta_new_state="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->newState:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " caller_uid="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->caller:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " callback_main="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->onMain:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " read_us="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v8, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->readUs:J

    invoke-virtual {v2, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " captured_selected="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " captured_selection="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v8, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    invoke-virtual {v2, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " captured_connection="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v8, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    invoke-virtual {v2, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " selected="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v4, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " selection="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v8, v4, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    invoke-virtual {v2, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " connection="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v8, v4, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    invoke-virtual {v2, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " stamp_same="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 173
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-ne v4, v3, :cond_1d6

    const/4 v3, 0x1

    goto :goto_1d7

    :cond_1d6
    const/4 v3, 0x0

    :goto_1d7
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " card="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 174
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardEpoch()J

    move-result-wide v8

    invoke-virtual {v2, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " helper="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " rows="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " oem_member="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " app_member="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " catalog="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 175
    iget v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->pkgState:I

    const/16 v8, 0x9

    if-eq v3, v8, :cond_21f

    const/4 v0, -0x1

    goto :goto_224

    :cond_21f
    if-nez v0, :cond_223

    const/4 v0, 0x0

    goto :goto_224

    :cond_223
    const/4 v0, 0x1

    :goto_224
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 176
    if-nez v5, :cond_244

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " candidate=0"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v2, v0

    goto/16 :goto_359

    .line 177
    :cond_244
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " candidate=1 candidate_wall_ms="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v2, v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->wall:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " candidate_ms="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v2, v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->at:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " delta_ms="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v2, v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->at:J

    const-wide/16 v8, 0x0

    cmp-long v2, v2, v8

    const-wide/16 v8, -0x1

    if-gez v2, :cond_277

    move-wide v2, v8

    goto :goto_27c

    :cond_277
    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->at:J

    iget-wide v12, v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->at:J

    sub-long/2addr v2, v12

    :goto_27c
    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " candidate_origin="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->origin:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " candidate_reason="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->reason:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " sessions="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->sessions:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " playing="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->playing:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " tokens="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->tokens:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " candidate_pkg="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->pkg:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " candidate_uid="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->uid:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " candidate_updated="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v2, v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->updated:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " candidate_installed="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v2, v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->installed:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " candidate_selection="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 180
    iget-object v2, v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-nez v2, :cond_2f8

    move-wide v2, v8

    goto :goto_2fc

    :cond_2f8
    iget-object v2, v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    :goto_2fc
    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " candidate_connection="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-nez v2, :cond_30b

    goto :goto_30f

    :cond_30b
    iget-object v2, v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v8, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    :goto_30f
    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " candidate_stamp_same="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 181
    iget-object v2, v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-nez v2, :cond_31f

    const/4 v2, -0x1

    goto :goto_326

    :cond_31f
    iget-object v2, v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-ne v2, v4, :cond_325

    const/4 v2, 0x1

    goto :goto_326

    :cond_325
    const/4 v2, 0x0

    :goto_326
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " package_equal="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->pkgState:I

    const/16 v8, 0x9

    if-ne v2, v8, :cond_34f

    const-string v2, "unknown"

    iget-object v3, v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->pkg:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_341

    goto :goto_34f

    :cond_341
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->pkg:Ljava/lang/String;

    iget-object v3, v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->pkg:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_34d

    const/4 v11, 0x1

    goto :goto_350

    :cond_34d
    const/4 v11, 0x0

    goto :goto_350

    :cond_34f
    :goto_34f
    const/4 v11, -0x1

    :goto_350
    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v2, v0

    .line 182
    :goto_359
    nop

    .line 183
    :try_start_35a
    sget-object v8, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->WORK:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$4;

    move-object v3, v6

    move-object v4, v7

    invoke-direct/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$4;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;)V

    invoke-virtual {v8, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_366
    .catchall {:try_start_35a .. :try_end_366} :catchall_367

    .line 184
    goto :goto_36d

    :catchall_367
    move-exception v0

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 185
    :goto_36d
    return-void
.end method

.method static source(IJ)V
    .registers 5

    .line 94
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {v0, p0, v1, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->capture(IILjava/lang/Object;J)V

    return-void
.end method

.method private static strictArray(Ljava/lang/String;)Z
    .registers 5

    .line 226
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->jsonSpace(Ljava/lang/String;I)I

    move-result v1

    .line 227
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-eq v1, v2, :cond_26

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x5b

    if-eq v2, v3, :cond_14

    goto :goto_26

    .line 228
    :cond_14
    invoke-static {p0, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->jsonValue(Ljava/lang/String;II)I

    move-result v1

    .line 229
    if-ltz v1, :cond_25

    invoke-static {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->jsonSpace(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-ne v1, p0, :cond_25

    const/4 v0, 0x1

    :cond_25
    return v0

    .line 227
    :cond_26
    :goto_26
    return v0
.end method

.method static warm(Landroid/content/Context;)V
    .registers 2

    .line 50
    :try_start_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->application:Ljava/lang/ref/WeakReference;

    .line 51
    const-class p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;

    monitor-enter p0
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_27

    :try_start_a
    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->warming:Z

    if-nez v0, :cond_22

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->access:Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Access;

    if-eqz v0, :cond_13

    goto :goto_22

    :cond_13
    const/4 v0, 0x1

    sput-boolean v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->warming:Z

    monitor-exit p0
    :try_end_17
    .catchall {:try_start_a .. :try_end_17} :catchall_24

    .line 52
    :try_start_17
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->WORK:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$2;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$2;-><init>()V

    invoke-virtual {p0, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_21
    .catchall {:try_start_17 .. :try_end_21} :catchall_27

    .line 55
    goto :goto_2d

    .line 51
    :cond_22
    :goto_22
    :try_start_22
    monitor-exit p0

    return-void

    :catchall_24
    move-exception v0

    monitor-exit p0
    :try_end_26
    .catchall {:try_start_22 .. :try_end_26} :catchall_24

    :try_start_26
    throw v0
    :try_end_27
    .catchall {:try_start_26 .. :try_end_27} :catchall_27

    .line 55
    :catchall_27
    move-exception p0

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 56
    :goto_2d
    return-void
.end method

.method private static write(Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;)V
    .registers 28

    .line 188
    move-object/from16 v1, p0

    move-object/from16 v2, p4

    const-string v0, ":"

    :try_start_6
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->application:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/Context;

    .line 189
    nop

    .line 190
    const/16 v6, 0x9

    const/4 v7, 0x0

    const/4 v9, 0x1

    if-eqz v3, :cond_1cb

    .line 191
    const-string v10, "oem_members_v3"

    move-object/from16 v11, p2

    invoke-static {v3, v10, v11, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->membership(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)[I

    move-result-object v10

    .line 192
    const-string v11, "managed_apps_v2"

    iget v12, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->pkgState:I

    if-ne v12, v6, :cond_26

    iget-object v12, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->pkg:Ljava/lang/String;

    goto :goto_27

    :cond_26
    const/4 v12, 0x0

    :goto_27
    invoke-static {v3, v11, v12, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->membership(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)[I

    move-result-object v11

    .line 193
    aget v12, v10, v7

    aget v13, v10, v9

    const/4 v14, 0x2

    aget v10, v10, v14

    .line 194
    aget v15, v11, v9

    aget v11, v11, v14

    .line 195
    iget v14, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->pkgState:I
    :try_end_38
    .catchall {:try_start_6 .. :try_end_38} :catchall_348

    if-ne v14, v6, :cond_1bf

    .line 196
    :try_start_3a
    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    iget-object v14, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->pkg:Ljava/lang/String;

    const/high16 v4, 0x8000000

    invoke-virtual {v3, v14, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v3

    .line 197
    iget-wide v4, v3, Landroid/content/pm/PackageInfo;->lastUpdateTime:J
    :try_end_48
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_3a .. :try_end_48} :catch_1b1
    .catchall {:try_start_3a .. :try_end_48} :catchall_1a4

    move v14, v7

    :try_start_49
    iget-wide v7, v3, Landroid/content/pm/PackageInfo;->firstInstallTime:J
    :try_end_4b
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_49 .. :try_end_4b} :catch_19d
    .catchall {:try_start_49 .. :try_end_4b} :catchall_196

    move/from16 p2, v14

    :try_start_4d
    iget-object v14, v3, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;
    :try_end_4f
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_4d .. :try_end_4f} :catch_190
    .catchall {:try_start_4d .. :try_end_4f} :catchall_18a

    .line 198
    if-eqz v14, :cond_78

    :try_start_51
    iget v6, v14, Landroid/content/pm/ApplicationInfo;->uid:I
    :try_end_53
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_51 .. :try_end_53} :catch_73
    .catchall {:try_start_51 .. :try_end_53} :catchall_6e

    move/from16 v18, v9

    :try_start_55
    iget-boolean v9, v14, Landroid/content/pm/ApplicationInfo;->enabled:Z

    if-eqz v9, :cond_63

    iget v9, v14, Landroid/content/pm/ApplicationInfo;->flags:I
    :try_end_5b
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_55 .. :try_end_5b} :catch_6a
    .catchall {:try_start_55 .. :try_end_5b} :catchall_66

    const/high16 v14, 0x40000000    # 2.0f

    and-int/2addr v9, v14

    if-nez v9, :cond_63

    move/from16 v9, v18

    goto :goto_7c

    :cond_63
    move/from16 v9, p2

    goto :goto_7c

    .line 213
    :catchall_66
    move-exception v0

    const/4 v3, -0x1

    goto/16 :goto_1ad

    .line 212
    :catch_6a
    move-exception v0

    const/4 v3, -0x1

    goto/16 :goto_1ba

    .line 213
    :catchall_6e
    move-exception v0

    move/from16 v18, v9

    goto/16 :goto_18d

    .line 212
    :catch_73
    move-exception v0

    move/from16 v18, v9

    goto/16 :goto_193

    .line 198
    :cond_78
    move/from16 v18, v9

    const/4 v6, -0x1

    const/4 v9, -0x1

    .line 199
    :goto_7c
    :try_start_7c
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v14, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->SIGNERS:Ljava/util/LinkedHashMap;
    :try_end_9b
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_7c .. :try_end_9b} :catch_185
    .catchall {:try_start_7c .. :try_end_9b} :catchall_180

    move-wide/from16 v19, v4

    :try_start_9d
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->pkg:Ljava/lang/String;

    invoke-virtual {v14, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    .line 200
    if-eqz v4, :cond_b3

    aget-object v5, v4, p2

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_b3

    aget-object v0, v4, v18

    goto/16 :goto_14d

    .line 202
    :cond_b3
    const-string v4, ""

    .line 203
    iget-object v5, v3, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    if-eqz v5, :cond_119

    iget-object v5, v3, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    invoke-virtual {v5}, Landroid/content/pm/SigningInfo;->hasMultipleSigners()Z

    move-result v5

    if-nez v5, :cond_119

    .line 204
    iget-object v3, v3, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    invoke-virtual {v3}, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;

    move-result-object v3

    .line 205
    if-eqz v3, :cond_119

    array-length v5, v3

    move/from16 v14, v18

    if-ne v5, v14, :cond_119

    const-string v4, "SHA-256"

    invoke-static {v4}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v4

    aget-object v3, v3, p2

    invoke-virtual {v3}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v3

    .line 206
    new-instance v4, Ljava/lang/StringBuilder;

    const/16 v5, 0x40

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(I)V

    array-length v5, v3

    move/from16 v14, p2

    :goto_e8
    if-ge v14, v5, :cond_112

    aget-byte v16, v3, v14

    ushr-int/lit8 v17, v16, 0x4

    move-object/from16 v21, v3

    and-int/lit8 v3, v17, 0xf

    move/from16 v17, v5

    const/16 v5, 0x10

    invoke-static {v3, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v22, v4

    and-int/lit8 v4, v16, 0xf

    invoke-static {v4, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v14, v14, 0x1

    move/from16 v5, v17

    move-object/from16 v3, v21

    move-object/from16 v4, v22

    goto :goto_e8

    :cond_112
    move-object/from16 v22, v4

    invoke-virtual/range {v22 .. v22}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_11a

    .line 208
    :cond_119
    move-object v3, v4

    :goto_11a
    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->SIGNERS:Ljava/util/LinkedHashMap;

    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->size()I

    move-result v4

    const/16 v5, 0x8

    if-lt v4, v5, :cond_141

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->SIGNERS:Ljava/util/LinkedHashMap;

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->pkg:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_141

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->SIGNERS:Ljava/util/LinkedHashMap;

    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->SIGNERS:Ljava/util/LinkedHashMap;

    invoke-virtual {v5}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 209
    :cond_141
    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->SIGNERS:Ljava/util/LinkedHashMap;

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->pkg:Ljava/lang/String;

    filled-new-array {v0, v3}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v5, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, v3

    .line 211
    :goto_14d
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3
    :try_end_151
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_9d .. :try_end_151} :catch_17c
    .catchall {:try_start_9d .. :try_end_151} :catchall_178

    if-eqz v3, :cond_156

    move/from16 v3, p2

    goto :goto_157

    :cond_156
    const/4 v3, 0x1

    :goto_157
    :try_start_157
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_16a

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_16a

    move-object/from16 v4, p3

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_169
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_157 .. :try_end_169} :catch_174
    .catchall {:try_start_157 .. :try_end_169} :catchall_170

    goto :goto_16b

    .line 213
    :cond_16a
    const/4 v0, -0x1

    :goto_16b
    move-wide/from16 v4, v19

    const/4 v14, 0x1

    goto/16 :goto_1db

    :catchall_170
    move-exception v0

    move-wide/from16 v4, v19

    goto :goto_1ae

    .line 212
    :catch_174
    move-exception v0

    move-wide/from16 v4, v19

    goto :goto_1bb

    .line 213
    :catchall_178
    move-exception v0

    move-wide/from16 v4, v19

    goto :goto_183

    .line 212
    :catch_17c
    move-exception v0

    move-wide/from16 v4, v19

    goto :goto_188

    .line 213
    :catchall_180
    move-exception v0

    move-wide/from16 v19, v4

    :goto_183
    const/4 v3, -0x1

    goto :goto_1ae

    .line 212
    :catch_185
    move-exception v0

    move-wide/from16 v19, v4

    :goto_188
    const/4 v3, -0x1

    goto :goto_1bb

    .line 213
    :catchall_18a
    move-exception v0

    move-wide/from16 v19, v4

    :goto_18d
    const/4 v3, -0x1

    const/4 v6, -0x1

    goto :goto_1ad

    .line 212
    :catch_190
    move-exception v0

    move-wide/from16 v19, v4

    :goto_193
    const/4 v3, -0x1

    const/4 v6, -0x1

    goto :goto_1ba

    .line 213
    :catchall_196
    move-exception v0

    move-wide/from16 v19, v4

    move/from16 p2, v14

    const/4 v3, -0x1

    goto :goto_1aa

    .line 212
    :catch_19d
    move-exception v0

    move-wide/from16 v19, v4

    move/from16 p2, v14

    const/4 v3, -0x1

    goto :goto_1b7

    .line 213
    :catchall_1a4
    move-exception v0

    move/from16 p2, v7

    const/4 v3, -0x1

    const-wide/16 v4, -0x1

    :goto_1aa
    const/4 v6, -0x1

    const-wide/16 v7, -0x1

    :goto_1ad
    const/4 v9, -0x1

    :goto_1ae
    const/4 v0, -0x1

    const/4 v14, -0x1

    goto :goto_1db

    .line 212
    :catch_1b1
    move-exception v0

    move/from16 p2, v7

    const/4 v3, -0x1

    const-wide/16 v4, -0x1

    :goto_1b7
    const/4 v6, -0x1

    const-wide/16 v7, -0x1

    :goto_1ba
    const/4 v9, -0x1

    .line 213
    :goto_1bb
    move/from16 v14, p2

    const/4 v0, -0x1

    goto :goto_1db

    .line 195
    :cond_1bf
    move/from16 p2, v7

    const/4 v0, -0x1

    const/4 v3, -0x1

    const-wide/16 v4, -0x1

    const/4 v6, -0x1

    const-wide/16 v7, -0x1

    const/4 v9, -0x1

    const/4 v14, -0x1

    goto :goto_1db

    .line 190
    :cond_1cb
    move/from16 p2, v7

    const/4 v0, -0x1

    const/4 v3, -0x1

    const-wide/16 v4, -0x1

    const/4 v6, -0x1

    const-wide/16 v7, -0x1

    const/4 v9, -0x1

    const/4 v10, -0x1

    const/4 v11, -0x1

    const/4 v12, -0x1

    const/4 v13, -0x1

    const/4 v14, -0x1

    const/4 v15, -0x1

    .line 215
    :goto_1db
    if-eqz v2, :cond_1f3

    move/from16 v16, v0

    :try_start_1df
    iget v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->pkgState:I

    move/from16 v17, v3

    const/16 v3, 0x9

    if-ne v0, v3, :cond_1f7

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Event;->pkg:Ljava/lang/String;

    iget-object v1, v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->pkg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f7

    const/4 v0, 0x1

    goto :goto_1f9

    :cond_1f3
    move/from16 v16, v0

    move/from16 v17, v3

    :cond_1f7
    move/from16 v0, p2

    .line 216
    :goto_1f9
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v3, p1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " worker_ms="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " stored_oem_set="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " stored_oem_state="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " stored_oem_member="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " stored_app_state="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " stored_app_member="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " pm="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " pm_uid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " pm_enabled="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " pm_updated="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " pm_installed="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " uid_equal="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 218
    if-eqz v0, :cond_293

    const/4 v2, 0x1

    if-ne v14, v2, :cond_293

    if-ltz v6, :cond_293

    move-object/from16 v2, p4

    iget v3, v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->uid:I

    if-gez v3, :cond_28a

    goto :goto_295

    :cond_28a
    iget v3, v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->uid:I

    if-ne v6, v3, :cond_290

    const/4 v3, 0x1

    goto :goto_296

    :cond_290
    move/from16 v3, p2

    goto :goto_296

    :cond_293
    move-object/from16 v2, p4

    :goto_295
    const/4 v3, -0x1

    :goto_296
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " updated_equal="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-wide/16 v9, 0x0

    if-eqz v0, :cond_2bd

    const/4 v3, 0x1

    if-ne v14, v3, :cond_2bd

    cmp-long v3, v4, v9

    if-ltz v3, :cond_2bd

    iget-wide v11, v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->updated:J

    cmp-long v3, v11, v9

    if-gez v3, :cond_2b2

    goto :goto_2bd

    :cond_2b2
    iget-wide v11, v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->updated:J

    cmp-long v3, v4, v11

    if-nez v3, :cond_2ba

    const/4 v3, 0x1

    goto :goto_2be

    :cond_2ba
    move/from16 v3, p2

    goto :goto_2be

    :cond_2bd
    :goto_2bd
    const/4 v3, -0x1

    :goto_2be
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " installed_equal="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 219
    if-eqz v0, :cond_2e3

    const/4 v3, 0x1

    if-ne v14, v3, :cond_2e3

    cmp-long v0, v7, v9

    if-ltz v0, :cond_2e3

    iget-wide v4, v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->installed:J

    cmp-long v0, v4, v9

    if-gez v0, :cond_2d8

    goto :goto_2e3

    :cond_2d8
    iget-wide v4, v2, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics$Candidate;->installed:J

    cmp-long v0, v7, v4

    if-nez v0, :cond_2e0

    move v7, v3

    goto :goto_2e4

    :cond_2e0
    move/from16 v7, p2

    goto :goto_2e4

    :cond_2e3
    :goto_2e3
    const/4 v7, -0x1

    :goto_2e4
    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " signer_readable="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v3, v17

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " signer_match="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v16

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " authority=-1 suppressed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->SUPPRESSED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 220
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " coalesced="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->COALESCED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " dropped="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 221
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x800

    if-le v1, v2, :cond_342

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    return-void

    :cond_342
    const-string v1, "music_oem_package"

    invoke-static {v1, v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_347
    .catchall {:try_start_1df .. :try_end_347} :catchall_348

    .line 222
    goto :goto_34e

    :catchall_348
    move-exception v0

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 223
    :goto_34e
    return-void
.end method
