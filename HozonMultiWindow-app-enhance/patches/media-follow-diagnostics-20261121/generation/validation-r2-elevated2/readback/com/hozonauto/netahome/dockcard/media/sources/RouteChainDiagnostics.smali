.class public final Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;
.super Ljava/lang/Object;
.source "RouteChainDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;,
        Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;
    }
.end annotation


# static fields
.field private static final CHAINS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

.field private static final ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final LOCK:Ljava/lang/Object;

.field private static final LOSSES:Ljava/util/concurrent/atomic/AtomicLongArray;

.field private static final LOSS_CAUSE:[I

.field private static final LOSS_KIND:[I

.field private static final LOSS_SEQ:[J

.field private static final META:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final REGISTRATIONS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;

.field private static admitted:I

.field private static healthAt:J

.field private static lastNotAdmitted:J

.field private static lossCursor:J

.field private static metadataDrop:J

.field private static metadataRows:I

.field private static metadataWindow:J

.field private static notAdmitted:J

.field private static publicDrop:J

.field private static publicRows:I

.field private static publicWindow:J

.field private static registrationCount:J

.field private static registrationDrop:J

.field private static registrationRows:I

.field private static registrationWindow:J

.field private static window:J


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 9
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/lang/Object;

    .line 10
    const/4 v0, 0x4

    new-array v1, v0, [Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->CHAINS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    .line 11
    new-array v1, v0, [Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->REGISTRATIONS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;

    .line 12
    new-instance v1, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->META:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    .line 13
    new-instance v1, Ljava/util/concurrent/atomic/AtomicLongArray;

    const/4 v2, 0x5

    invoke-direct {v1, v2}, Ljava/util/concurrent/atomic/AtomicLongArray;-><init>(I)V

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOSSES:Ljava/util/concurrent/atomic/AtomicLongArray;

    .line 14
    new-array v1, v0, [J

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOSS_SEQ:[J

    .line 15
    new-array v1, v0, [I

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOSS_KIND:[I

    new-array v0, v0, [I

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOSS_CAUSE:[I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100()Ljava/util/concurrent/atomic/AtomicLong;
    .registers 1

    .line 8
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    return-object v0
.end method

.method static synthetic access$200()Ljava/util/concurrent/atomic/AtomicLong;
    .registers 1

    .line 8
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->META:Ljava/util/concurrent/atomic/AtomicLong;

    return-object v0
.end method

.method static synthetic access$300()Ljava/util/concurrent/atomic/AtomicLong;
    .registers 1

    .line 8
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    return-object v0
.end method

.method static synthetic access$400()Ljava/util/concurrent/atomic/AtomicLongArray;
    .registers 1

    .line 8
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOSSES:Ljava/util/concurrent/atomic/AtomicLongArray;

    return-object v0
.end method

.method static context(JJJII)V
    .registers 12

    .line 82
    :try_start_0
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/lang/Object;

    monitor-enter v0
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_24

    const-wide/16 v1, 0x0

    cmp-long v3, p2, v1

    if-nez v3, :cond_a

    goto :goto_b

    :cond_a
    move-wide p0, p2

    :goto_b
    :try_start_b
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->find(J)Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    move-result-object p0

    if-eqz p0, :cond_1f

    cmp-long p1, p4, v1

    if-ltz p1, :cond_17

    iput-wide p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->desktop:J

    :cond_17
    if-ltz p6, :cond_1b

    iput p6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->origin:I

    :cond_1b
    if-ltz p7, :cond_1f

    iput p7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->latest:I

    :cond_1f
    monitor-exit v0

    .line 83
    goto :goto_2a

    .line 82
    :catchall_21
    move-exception p0

    monitor-exit v0
    :try_end_23
    .catchall {:try_start_b .. :try_end_23} :catchall_21

    :try_start_23
    throw p0
    :try_end_24
    .catchall {:try_start_23 .. :try_end_24} :catchall_24

    .line 83
    :catchall_24
    move-exception p0

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 84
    :goto_2a
    return-void
.end method

.method static delivery(JII)V
    .registers 5

    .line 90
    :try_start_0
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/lang/Object;

    monitor-enter v0
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_16

    :try_start_3
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->find(J)Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    move-result-object p0

    if-eqz p0, :cond_11

    if-ltz p2, :cond_d

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->root:I

    :cond_d
    if-ltz p3, :cond_11

    iput p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->follower:I

    :cond_11
    monitor-exit v0

    goto :goto_1c

    :catchall_13
    move-exception p0

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    :try_start_15
    throw p0
    :try_end_16
    .catchall {:try_start_15 .. :try_end_16} :catchall_16

    :catchall_16
    move-exception p0

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    :goto_1c
    return-void
.end method

.method private static emit(Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;J)V
    .registers 6

    .line 42
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->seq:J

    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;

    invoke-direct {v2, p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;J)V

    const/4 p0, 0x0

    invoke-static {p0, v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->submit(IJLjava/lang/Runnable;)V

    .line 53
    return-void
.end method

.method private static find(J)Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;
    .registers 8

    .line 31
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-eqz v0, :cond_1a

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->CHAINS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_a
    if-ge v2, v1, :cond_1a

    aget-object v3, v0, v2

    if-eqz v3, :cond_17

    iget-wide v4, v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->seq:J

    cmp-long v4, v4, p0

    if-nez v4, :cond_17

    return-object v3

    :cond_17
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_1a
    const/4 p0, 0x0

    return-object p0
.end method

.method static loss(IJI)V
    .registers 9

    .line 35
    :try_start_0
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOSSES:Ljava/util/concurrent/atomic/AtomicLongArray;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicLongArray;->incrementAndGet(I)J

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/lang/Object;

    monitor-enter v0
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_24

    :try_start_8
    sget-wide v1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->lossCursor:J

    const-wide/16 v3, 0x1

    add-long/2addr v3, v1

    sput-wide v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->lossCursor:J

    const-wide/16 v3, 0x3

    and-long/2addr v1, v3

    long-to-int v1, v1

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOSS_SEQ:[J

    aput-wide p1, v2, v1

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOSS_KIND:[I

    aput p0, p1, v1

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOSS_CAUSE:[I

    aput p3, p0, v1

    monitor-exit v0

    .line 36
    goto :goto_2a

    .line 35
    :catchall_21
    move-exception p0

    monitor-exit v0
    :try_end_23
    .catchall {:try_start_8 .. :try_end_23} :catchall_21

    :try_start_23
    throw p0
    :try_end_24
    .catchall {:try_start_23 .. :try_end_24} :catchall_24

    .line 36
    :catchall_24
    move-exception p0

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 37
    :goto_2a
    return-void
.end method

.method static member(JII)V
    .registers 5

    .line 89
    :try_start_0
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/lang/Object;

    monitor-enter v0
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_16

    :try_start_3
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->find(J)Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    move-result-object p0

    if-eqz p0, :cond_11

    if-ltz p2, :cond_d

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->catalog:I

    :cond_d
    if-ltz p3, :cond_11

    iput p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->joined:I

    :cond_11
    monitor-exit v0

    goto :goto_1c

    :catchall_13
    move-exception p0

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    :try_start_15
    throw p0
    :try_end_16
    .catchall {:try_start_15 .. :try_end_16} :catchall_16

    :catchall_16
    move-exception p0

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    :goto_1c
    return-void
.end method

.method static metadata(JIIII)V
    .registers 17

    .line 93
    if-ltz p4, :cond_7

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->META:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 94
    :cond_7
    :try_start_7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/lang/Object;

    monitor-enter v1
    :try_end_e
    .catchall {:try_start_7 .. :try_end_e} :catchall_4d

    .line 95
    :try_start_e
    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadataWindow:J

    const-wide/16 v7, 0x0

    cmp-long v0, v2, v7

    if-eqz v0, :cond_20

    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadataWindow:J

    sub-long v2, v5, v2

    const-wide/16 v7, 0x2710

    cmp-long v0, v2, v7

    if-ltz v0, :cond_25

    :cond_20
    sput-wide v5, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadataWindow:J

    const/4 v0, 0x0

    sput v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadataRows:I

    .line 96
    :cond_25
    sget v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadataRows:I

    const/4 v2, 0x4

    if-lt v0, v2, :cond_33

    sget-wide p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadataDrop:J

    const-wide/16 p2, 0x1

    add-long/2addr p0, p2

    sput-wide p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadataDrop:J

    monitor-exit v1

    return-void

    :cond_33
    sget v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadataRows:I

    const/4 v10, 0x1

    add-int/2addr v0, v10

    sput v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadataRows:I

    .line 97
    monitor-exit v1
    :try_end_3a
    .catchall {:try_start_e .. :try_end_3a} :catchall_49

    .line 98
    :try_start_3a
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$2;

    move-wide v2, p0

    move v4, p2

    move v7, p3

    move v8, p4

    move/from16 v9, p5

    invoke-direct/range {v1 .. v9}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$2;-><init>(JIJIII)V

    invoke-static {v10, p0, p1, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->submit(IJLjava/lang/Runnable;)V
    :try_end_48
    .catchall {:try_start_3a .. :try_end_48} :catchall_4d

    .line 99
    goto :goto_53

    .line 97
    :catchall_49
    move-exception v0

    move-object p0, v0

    :try_start_4b
    monitor-exit v1
    :try_end_4c
    .catchall {:try_start_4b .. :try_end_4c} :catchall_49

    :try_start_4c
    throw p0
    :try_end_4d
    .catchall {:try_start_4c .. :try_end_4d} :catchall_4d

    .line 99
    :catchall_4d
    move-exception v0

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 100
    :goto_53
    return-void
.end method

.method static notice(JLjava/lang/Object;)V
    .registers 8

    .line 86
    :try_start_0
    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->number(Ljava/lang/Object;)I

    move-result p2

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/lang/Object;

    monitor-enter v0
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_30

    :try_start_7
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->find(J)Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    move-result-object p0

    if-eqz p0, :cond_2b

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->REGISTRATIONS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;

    array-length v1, p1

    const/4 v2, 0x0

    :goto_11
    if-ge v2, v1, :cond_2b

    aget-object v3, p1, v2

    if-eqz v3, :cond_28

    iget v4, v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->callback:I

    if-ne v4, p2, :cond_28

    iget-wide p1, v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->number:J

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->registration:J

    iget p1, v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->state:I

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->registrationState:I

    iget p1, v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->reused:I

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->reused:I

    goto :goto_2b

    :cond_28
    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    :cond_2b
    :goto_2b
    monitor-exit v0

    .line 87
    goto :goto_36

    .line 86
    :catchall_2d
    move-exception p0

    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_7 .. :try_end_2f} :catchall_2d

    :try_start_2f
    throw p0
    :try_end_30
    .catchall {:try_start_2f .. :try_end_30} :catchall_30

    .line 87
    :catchall_30
    move-exception p0

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 88
    :goto_36
    return-void
.end method

.method private static number(Ljava/lang/Object;)I
    .registers 1

    .line 32
    if-nez p0, :cond_4

    const/4 p0, -0x1

    goto :goto_8

    :cond_4
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    :goto_8
    return p0
.end method

.method static projection(JIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V
    .registers 17

    .line 102
    :try_start_0
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/lang/Object;

    monitor-enter v1
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_42

    .line 103
    :try_start_3
    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->publicWindow:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-eqz v0, :cond_15

    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->publicWindow:J

    sub-long v2, p5, v2

    const-wide/16 v4, 0x2710

    cmp-long v0, v2, v4

    if-ltz v0, :cond_1a

    :cond_15
    sput-wide p5, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->publicWindow:J

    const/4 v0, 0x0

    sput v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->publicRows:I

    .line 104
    :cond_1a
    sget v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->publicRows:I

    const/4 v2, 0x4

    if-lt v0, v2, :cond_28

    sget-wide p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->publicDrop:J

    const-wide/16 p2, 0x1

    add-long/2addr p0, p2

    sput-wide p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->publicDrop:J

    monitor-exit v1

    return-void

    :cond_28
    sget v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->publicRows:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->publicRows:I

    .line 105
    monitor-exit v1
    :try_end_2f
    .catchall {:try_start_3 .. :try_end_2f} :catchall_3e

    .line 106
    :try_start_2f
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$3;

    move-wide v3, p0

    move v5, p2

    move v6, p3

    move-object v9, p4

    move-wide v7, p5

    invoke-direct/range {v2 .. v9}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$3;-><init>(JIIJLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    const/4 p2, 0x2

    invoke-static {p2, p0, p1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->submit(IJLjava/lang/Runnable;)V
    :try_end_3d
    .catchall {:try_start_2f .. :try_end_3d} :catchall_42

    .line 107
    goto :goto_48

    .line 105
    :catchall_3e
    move-exception v0

    move-object p0, v0

    :try_start_40
    monitor-exit v1
    :try_end_41
    .catchall {:try_start_40 .. :try_end_41} :catchall_3e

    :try_start_41
    throw p0
    :try_end_42
    .catchall {:try_start_41 .. :try_end_42} :catchall_42

    .line 107
    :catchall_42
    move-exception v0

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 108
    :goto_48
    return-void
.end method

.method public static registration(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 19

    .line 111
    move/from16 v7, p3

    :try_start_2
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    .line 112
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->number(Ljava/lang/Object;)I

    move-result v0

    invoke-static/range {p2 .. p2}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->number(Ljava/lang/Object;)I

    move-result v1

    invoke-static/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->number(Ljava/lang/Object;)I

    move-result v2

    .line 113
    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/lang/Object;

    monitor-enter v5
    :try_end_15
    .catchall {:try_start_2 .. :try_end_15} :catchall_b9

    :try_start_15
    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->REGISTRATIONS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;

    array-length v8, v6

    const/4 v10, 0x0

    :goto_19
    const/4 v11, 0x0

    if-ge v10, v8, :cond_28

    aget-object v12, v6, v10

    if-eqz v12, :cond_25

    iget v13, v12, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->owner:I

    if-ne v13, v0, :cond_25

    goto :goto_29

    :cond_25
    add-int/lit8 v10, v10, 0x1

    goto :goto_19

    :cond_28
    move-object v12, v11

    .line 114
    :goto_29
    const/4 v6, 0x4

    if-nez v12, :cond_44

    const/4 v8, 0x0

    :goto_2d
    if-ge v8, v6, :cond_44

    sget-object v10, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->REGISTRATIONS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;

    aget-object v10, v10, v8

    if-nez v10, :cond_41

    new-instance v12, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;

    invoke-direct {v12, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;)V

    iput v0, v12, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->owner:I

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->REGISTRATIONS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;

    aput-object v12, v0, v8

    goto :goto_44

    :cond_41
    add-int/lit8 v8, v8, 0x1

    goto :goto_2d

    .line 115
    :cond_44
    :goto_44
    const-wide/16 v10, 0x1

    if-nez v12, :cond_4f

    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->registrationDrop:J

    add-long/2addr v0, v10

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->registrationDrop:J

    monitor-exit v5

    return-void

    .line 116
    :cond_4f
    const-wide/16 v13, 0x0

    const/4 v0, 0x1

    if-ne v7, v0, :cond_73

    move-wide/from16 p1, v10

    const/4 p0, 0x0

    iget-wide v9, v12, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->number:J

    cmp-long v8, v9, v13

    if-eqz v8, :cond_63

    iget v8, v12, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->callback:I

    if-ne v8, v1, :cond_63

    move v8, v0

    goto :goto_64

    :cond_63
    move v8, p0

    :goto_64
    iput v8, v12, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->reused:I

    sget-wide v8, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->registrationCount:J

    add-long v8, v8, p1

    sput-wide v8, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->registrationCount:J

    iput-wide v8, v12, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->number:J

    iput v2, v12, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->binder:I

    iput v1, v12, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->callback:I

    goto :goto_76

    :cond_73
    move-wide/from16 p1, v10

    const/4 p0, 0x0

    :goto_76
    iput v7, v12, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->state:I

    .line 117
    iget-wide v1, v12, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->number:J
    :try_end_7a
    .catchall {:try_start_15 .. :try_end_7a} :catchall_b3

    move-object v8, v5

    :try_start_7b
    iget v5, v12, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->binder:I

    iget v9, v12, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->callback:I

    iget v10, v12, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->reused:I

    .line 118
    sget-wide v11, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->registrationWindow:J

    cmp-long v11, v11, v13

    if-eqz v11, :cond_91

    sget-wide v11, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->registrationWindow:J

    sub-long v11, v3, v11

    const-wide/16 v13, 0x2710

    cmp-long v11, v11, v13

    if-ltz v11, :cond_95

    :cond_91
    sput-wide v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->registrationWindow:J

    sput p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->registrationRows:I

    .line 119
    :cond_95
    sget v11, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->registrationRows:I

    if-lt v11, v6, :cond_a1

    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->registrationDrop:J

    add-long v0, v0, p1

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->registrationDrop:J

    monitor-exit v8

    return-void

    :cond_a1
    sget v6, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->registrationRows:I

    add-int/2addr v6, v0

    sput v6, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->registrationRows:I

    .line 120
    monitor-exit v8
    :try_end_a7
    .catchall {:try_start_7b .. :try_end_a7} :catchall_b7

    .line 121
    :try_start_a7
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$4;

    move v6, v9

    move v8, v10

    invoke-direct/range {v0 .. v8}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$4;-><init>(JJIIII)V

    const/4 v3, 0x3

    invoke-static {v3, v1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->submit(IJLjava/lang/Runnable;)V
    :try_end_b2
    .catchall {:try_start_a7 .. :try_end_b2} :catchall_b9

    .line 122
    goto :goto_bf

    .line 120
    :catchall_b3
    move-exception v0

    move-object v8, v5

    :goto_b5
    :try_start_b5
    monitor-exit v8
    :try_end_b6
    .catchall {:try_start_b5 .. :try_end_b6} :catchall_b7

    :try_start_b6
    throw v0
    :try_end_b7
    .catchall {:try_start_b6 .. :try_end_b7} :catchall_b9

    :catchall_b7
    move-exception v0

    goto :goto_b5

    .line 122
    :catchall_b9
    move-exception v0

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 123
    :goto_bf
    return-void
.end method

.method static route(IJJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JJIIJ)V
    .registers 41

    .line 57
    move/from16 v1, p0

    move/from16 v0, p5

    move-wide/from16 v10, p9

    move-wide/from16 v12, p11

    move/from16 v14, p13

    move/from16 v15, p14

    const/4 v2, 0x1

    if-ne v1, v2, :cond_18

    if-ne v0, v2, :cond_18

    if-nez p6, :cond_18

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 58
    :cond_18
    const/4 v3, 0x3

    if-ne v1, v3, :cond_2c

    const/4 v4, 0x7

    if-ne v0, v4, :cond_2c

    move-wide/from16 v1, p1

    move/from16 v4, p6

    move/from16 v3, p7

    move-object/from16 v5, p8

    move-wide/from16 v6, p15

    invoke-static/range {v1 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->projection(JIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    return-void

    .line 59
    :cond_2c
    nop

    .line 61
    const/4 v4, 0x5

    const/4 v5, 0x0

    :try_start_2f
    sget-object v16, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/lang/Object;

    monitor-enter v16
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_1b4

    .line 62
    const-wide/16 v17, 0x1

    const/16 v19, -0x1

    const-wide/16 v6, 0x2710

    const/4 v8, 0x4

    const-wide/16 v20, 0x0

    if-ne v1, v2, :cond_ab

    if-ne v0, v2, :cond_ab

    if-nez p6, :cond_ab

    .line 63
    :try_start_41
    sget-wide v22, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->window:J
    :try_end_43
    .catchall {:try_start_41 .. :try_end_43} :catchall_a5

    cmp-long v9, v22, v20

    if-eqz v9, :cond_58

    :try_start_47
    sget-wide v22, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->window:J
    :try_end_49
    .catchall {:try_start_47 .. :try_end_49} :catchall_50

    sub-long v22, p15, v22

    cmp-long v9, v22, v6

    if-ltz v9, :cond_5c

    goto :goto_58

    .line 77
    :catchall_50
    move-exception v0

    move-wide/from16 v6, p3

    move v8, v4

    move-wide/from16 v3, p1

    goto/16 :goto_1ae

    .line 63
    :cond_58
    :goto_58
    :try_start_58
    sput-wide p15, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->window:J

    sput v5, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->admitted:I
    :try_end_5c
    .catchall {:try_start_58 .. :try_end_5c} :catchall_a5

    .line 64
    :cond_5c
    move v9, v5

    :goto_5d
    if-ge v9, v8, :cond_69

    :try_start_5f
    sget-object v22, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->CHAINS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    aget-object v22, v22, v9
    :try_end_63
    .catchall {:try_start_5f .. :try_end_63} :catchall_50

    if-nez v22, :cond_66

    goto :goto_6b

    :cond_66
    add-int/lit8 v9, v9, 0x1

    goto :goto_5d

    :cond_69
    move/from16 v9, v19

    .line 65
    :goto_6b
    move/from16 v22, v2

    :try_start_6d
    sget v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->admitted:I

    if-ge v2, v8, :cond_90

    if-gez v9, :cond_78

    move-wide/from16 v3, p1

    move/from16 v8, v22

    goto :goto_94

    .line 66
    :cond_78
    sget v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->admitted:I

    add-int/lit8 v2, v2, 0x1

    sput v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->admitted:I

    sget-object v23, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->CHAINS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;
    :try_end_82
    .catchall {:try_start_6d .. :try_end_82} :catchall_9e

    move-wide/from16 v3, p1

    move/from16 v5, p7

    move-wide/from16 v6, p15

    move/from16 v8, v22

    :try_start_8a
    invoke-direct/range {v2 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;-><init>(JIJ)V

    aput-object v2, v23, v9

    goto :goto_ae

    .line 65
    :cond_90
    move-wide/from16 v3, p1

    move/from16 v8, v22

    :goto_94
    sget-wide v5, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->notAdmitted:J

    add-long v5, v5, v17

    sput-wide v5, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->notAdmitted:J

    sput-wide v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->lastNotAdmitted:J

    monitor-exit v16

    return-void

    .line 77
    :catchall_9e
    move-exception v0

    move-wide/from16 v3, p1

    move/from16 v8, v22

    goto/16 :goto_1ab

    :catchall_a5
    move-exception v0

    move-wide/from16 v3, p1

    move v8, v2

    goto/16 :goto_1ab

    .line 62
    :cond_ab
    move-wide/from16 v3, p1

    move v8, v2

    .line 68
    :goto_ae
    if-ne v1, v8, :cond_b3

    move-wide/from16 v22, v3

    goto :goto_b5

    :cond_b3
    move-wide/from16 v22, p3

    :goto_b5
    invoke-static/range {v22 .. v23}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->find(J)Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    move-result-object v2

    if-eqz v2, :cond_1a5

    if-lt v0, v8, :cond_1a5

    const/16 v5, 0xd

    if-le v0, v5, :cond_c6

    move-wide/from16 v6, p3

    const/4 v8, 0x5

    goto/16 :goto_1a8

    .line 69
    :cond_c6
    iget-wide v8, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->mask:J

    shl-long v17, v17, v0

    or-long v8, v8, v17

    iput-wide v8, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->mask:J

    iget-object v8, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->reason:[I

    move/from16 v9, p6

    aput v9, v8, v0

    iget-wide v5, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->at:J

    sub-long v5, p15, v5

    iget-object v7, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->dt:[J

    cmp-long v8, v5, v20

    const-wide/16 v17, -0x1

    if-gez v8, :cond_e5

    move-object/from16 v23, v7

    move-wide/from16 v5, v17

    goto :goto_ed

    :cond_e5
    move-object/from16 v23, v7

    const-wide/16 v7, 0x2710

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    :goto_ed
    aput-wide v5, v23, v0

    .line 70
    move-object/from16 v5, p8

    if-nez v5, :cond_f6

    move-wide/from16 v6, v17

    goto :goto_f8

    :cond_f6
    iget-wide v6, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    :goto_f8
    iput-wide v6, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->endSelection:J

    if-nez v5, :cond_ff

    move-wide/from16 v6, v17

    goto :goto_101

    :cond_ff
    iget-wide v6, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    :goto_101
    iput-wide v6, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->endConnection:J

    if-nez v5, :cond_108

    move/from16 v6, v19

    goto :goto_10a

    :cond_108
    iget v6, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    :goto_10a
    iput v6, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->endSelected:I

    .line 71
    iget-wide v6, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->selection:J

    cmp-long v6, v6, v20

    if-gez v6, :cond_120

    if-eqz v5, :cond_120

    iget-wide v6, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    iput-wide v6, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->selection:J

    iget-wide v6, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    iput-wide v6, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->connection:J

    iget v5, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    iput v5, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->selected:I

    .line 72
    :cond_120
    cmp-long v5, v10, v20

    if-ltz v5, :cond_126

    iput-wide v10, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->explicit:J

    :cond_126
    cmp-long v5, v12, v20

    if-ltz v5, :cond_12c

    iput-wide v12, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->card:J

    :cond_12c
    if-ltz v14, :cond_130

    iput v14, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->sessions:I

    :cond_130
    if-ltz v15, :cond_134

    iput v15, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->playing:I

    .line 73
    :cond_134
    const/4 v5, 0x2

    if-ne v1, v5, :cond_14e

    cmp-long v6, p3, v20

    if-eqz v6, :cond_14e

    iput-wide v3, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->snapshotSeq:J
    :try_end_13d
    .catchall {:try_start_8a .. :try_end_13d} :catchall_1aa

    move-wide/from16 v6, p3

    :try_start_13f
    iput-wide v6, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->snapshotParent:J

    const/16 v8, 0xd

    if-ne v0, v8, :cond_150

    if-ne v9, v8, :cond_150

    const/4 v8, 0x1

    iput v8, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->workerEarly:I
    :try_end_14a
    .catchall {:try_start_13f .. :try_end_14a} :catchall_14b

    goto :goto_150

    .line 77
    :catchall_14b
    move-exception v0

    goto/16 :goto_1ad

    .line 73
    :cond_14e
    move-wide/from16 v6, p3

    .line 74
    :cond_150
    :goto_150
    const/4 v8, 0x1

    if-ne v1, v8, :cond_168

    if-ne v0, v8, :cond_15a

    if-nez v9, :cond_158

    goto :goto_15a

    :cond_158
    const/4 v8, 0x5

    goto :goto_17e

    :cond_15a
    :goto_15a
    const/4 v8, 0x3

    if-ne v0, v8, :cond_162

    if-eqz v9, :cond_162

    const/4 v8, 0x4

    if-ne v9, v8, :cond_158

    :cond_162
    const/4 v8, 0x5

    if-ne v0, v8, :cond_169

    if-nez v9, :cond_17e

    goto :goto_169

    :cond_168
    const/4 v8, 0x5

    :cond_169
    :goto_169
    if-ne v1, v5, :cond_180

    cmp-long v5, v6, v20

    if-eqz v5, :cond_180

    const/16 v5, 0xd

    if-ne v0, v5, :cond_177

    if-eqz v9, :cond_177

    if-ne v9, v5, :cond_17e

    :cond_177
    const/16 v5, 0xa

    if-ne v0, v5, :cond_180

    const/4 v5, 0x1

    if-ne v9, v5, :cond_180

    :cond_17e
    :goto_17e
    const/4 v5, 0x1

    goto :goto_181

    :cond_180
    const/4 v5, 0x0

    .line 76
    :goto_181
    const/4 v10, 0x0

    if-eqz v5, :cond_19b

    mul-int/lit8 v0, v0, 0x64

    add-int/2addr v0, v9

    :try_start_187
    iput v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->terminal:I

    const/4 v5, 0x0

    :goto_18a
    const/4 v0, 0x4

    if-ge v5, v0, :cond_19c

    sget-object v9, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->CHAINS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    aget-object v9, v9, v5

    if-ne v9, v2, :cond_198

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->CHAINS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    aput-object v10, v0, v5

    goto :goto_19c

    :cond_198
    add-int/lit8 v5, v5, 0x1

    goto :goto_18a

    :cond_19b
    move-object v2, v10

    .line 77
    :cond_19c
    :goto_19c
    monitor-exit v16
    :try_end_19d
    .catchall {:try_start_187 .. :try_end_19d} :catchall_1b2

    .line 78
    if-eqz v2, :cond_1a4

    move-wide/from16 v9, p15

    :try_start_1a1
    invoke-static {v2, v9, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->emit(Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;J)V
    :try_end_1a4
    .catchall {:try_start_1a1 .. :try_end_1a4} :catchall_1b0

    .line 79
    :cond_1a4
    goto :goto_1c8

    .line 68
    :cond_1a5
    move-wide/from16 v6, p3

    const/4 v8, 0x5

    :goto_1a8
    :try_start_1a8
    monitor-exit v16

    return-void

    .line 77
    :catchall_1aa
    move-exception v0

    :goto_1ab
    move-wide/from16 v6, p3

    :goto_1ad
    const/4 v8, 0x5

    :goto_1ae
    monitor-exit v16
    :try_end_1af
    .catchall {:try_start_1a8 .. :try_end_1af} :catchall_1b2

    :try_start_1af
    throw v0
    :try_end_1b0
    .catchall {:try_start_1af .. :try_end_1b0} :catchall_1b0

    .line 79
    :catchall_1b0
    move-exception v0

    goto :goto_1ba

    .line 77
    :catchall_1b2
    move-exception v0

    goto :goto_1ae

    .line 79
    :catchall_1b4
    move-exception v0

    move-wide/from16 v6, p3

    move v8, v4

    move-wide/from16 v3, p1

    :goto_1ba
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    const/4 v5, 0x1

    if-ne v1, v5, :cond_1c3

    goto :goto_1c4

    :cond_1c3
    move-wide v3, v6

    :goto_1c4
    const/4 v1, 0x0

    invoke-static {v1, v3, v4, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->loss(IJI)V

    .line 80
    :goto_1c8
    return-void
.end method

.method private static submit(IJLjava/lang/Runnable;)V
    .registers 4

    .line 39
    :try_start_0
    invoke-static {p0, p1, p2, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->chainTask(IJLjava/lang/Runnable;)V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    goto :goto_9

    :catchall_4
    move-exception p3

    const/4 p3, 0x2

    invoke-static {p0, p1, p2, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->loss(IJI)V

    .line 40
    :goto_9
    return-void
.end method

.method static tick()V
    .registers 15

    .line 126
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    .line 127
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/lang/Object;

    monitor-enter v1
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_7c

    :try_start_7
    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->healthAt:J

    const-wide/16 v8, 0x0

    cmp-long v0, v2, v8

    if-eqz v0, :cond_1b

    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->healthAt:J

    sub-long v2, v4, v2

    const-wide/16 v6, 0x2710

    cmp-long v0, v2, v6

    if-gez v0, :cond_1b

    monitor-exit v1

    return-void

    :cond_1b
    sput-wide v4, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->healthAt:J

    .line 128
    const/4 v0, 0x6

    new-array v6, v0, [J

    const/4 v10, 0x4

    new-array v7, v10, [J

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOSS_SEQ:[J

    invoke-virtual {v0}, [J->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOSS_KIND:[I

    invoke-virtual {v2}, [I->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOSS_CAUSE:[I

    invoke-virtual {v3}, [I->clone()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [I

    sget-wide v11, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->lossCursor:J

    const/4 v13, 0x5

    aput-wide v11, v6, v13

    .line 129
    sget-wide v11, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->notAdmitted:J

    const/4 v13, 0x0

    aput-wide v11, v6, v13

    sget-wide v11, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadataDrop:J

    const/4 v14, 0x1

    aput-wide v11, v6, v14

    sget-wide v11, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->registrationDrop:J

    const/4 v14, 0x2

    aput-wide v11, v6, v14

    sget-wide v11, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->publicDrop:J

    const/4 v14, 0x3

    aput-wide v11, v6, v14

    sget-wide v11, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->lastNotAdmitted:J

    aput-wide v11, v6, v10

    .line 130
    nop

    :goto_59
    if-ge v13, v10, :cond_6e

    sget-object v11, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->CHAINS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    aget-object v11, v11, v13

    if-nez v11, :cond_63

    move-wide v11, v8

    goto :goto_69

    :cond_63
    sget-object v11, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->CHAINS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    aget-object v11, v11, v13

    iget-wide v11, v11, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->seq:J

    :goto_69
    aput-wide v11, v7, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_59

    .line 131
    :cond_6e
    monitor-exit v1
    :try_end_6f
    .catchall {:try_start_7 .. :try_end_6f} :catchall_79

    .line 132
    move-object v1, v0

    :try_start_70
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;

    invoke-direct/range {v0 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;-><init>([J[I[IJ[J[J)V

    invoke-static {v10, v8, v9, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->submit(IJLjava/lang/Runnable;)V
    :try_end_78
    .catchall {:try_start_70 .. :try_end_78} :catchall_7c

    .line 136
    goto :goto_82

    .line 131
    :catchall_79
    move-exception v0

    :try_start_7a
    monitor-exit v1
    :try_end_7b
    .catchall {:try_start_7a .. :try_end_7b} :catchall_79

    :try_start_7b
    throw v0
    :try_end_7c
    .catchall {:try_start_7b .. :try_end_7c} :catchall_7c

    .line 136
    :catchall_7c
    move-exception v0

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 137
    :goto_82
    return-void
.end method
