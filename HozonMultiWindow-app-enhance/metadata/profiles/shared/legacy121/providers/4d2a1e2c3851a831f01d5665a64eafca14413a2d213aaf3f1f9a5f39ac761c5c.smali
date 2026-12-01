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

.field private static censoredCount:J

.field private static healthAt:J

.field private static lastNotAdmitted:J

.field private static lastProjectionReason:I

.field private static lastProjectionSeq:J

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

    .line 18
    const/4 v0, -0x1

    sput v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->lastProjectionReason:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static context(JJJII)V
    .registers 12

    .line 84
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

    .line 85
    goto :goto_2a

    .line 84
    :catchall_21
    move-exception p0

    monitor-exit v0
    :try_end_23
    .catchall {:try_start_b .. :try_end_23} :catchall_21

    :try_start_23
    throw p0
    :try_end_24
    .catchall {:try_start_23 .. :try_end_24} :catchall_24

    .line 85
    :catchall_24
    move-exception p0

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 86
    :goto_2a
    return-void
.end method

.method static delivery(JII)V
    .registers 5

    .line 92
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

    .line 43
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->seq:J

    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;

    invoke-direct {v2, p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;J)V

    const/4 p0, 0x0

    invoke-static {p0, v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->submit(IJLjava/lang/Runnable;)V

    .line 54
    return-void
.end method

.method private static find(J)Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;
    .registers 8

    .line 32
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

.method static lifecycleGap()V
    .registers 9

    .line 129
    :try_start_0
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/lang/Object;

    monitor-enter v0
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_28

    :try_start_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->CHAINS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    array-length v4, v3

    const/4 v5, 0x0

    :goto_b
    if-ge v5, v4, :cond_23

    aget-object v6, v3, v5

    if-eqz v6, :cond_20

    iget v7, v6, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->gap:I

    if-nez v7, :cond_20

    const/4 v7, 0x2

    iput v7, v6, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->gap:I

    iget-wide v7, v6, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->lastAt:J

    invoke-static {v1, v2, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    iput-wide v7, v6, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->gapAt:J

    :cond_20
    add-int/lit8 v5, v5, 0x1

    goto :goto_b

    :cond_23
    monitor-exit v0

    .line 130
    goto :goto_2e

    .line 129
    :catchall_25
    move-exception v1

    monitor-exit v0
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_25

    :try_start_27
    throw v1
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_28

    .line 130
    :catchall_28
    move-exception v0

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 131
    :goto_2e
    return-void
.end method

.method static loss(IJI)V
    .registers 9

    .line 36
    :try_start_0
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/lang/Object;

    monitor-enter v0
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_24

    :try_start_3
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOSSES:Ljava/util/concurrent/atomic/AtomicLongArray;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicLongArray;->incrementAndGet(I)J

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

    .line 37
    goto :goto_2a

    .line 36
    :catchall_21
    move-exception p0

    monitor-exit v0
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_21

    :try_start_23
    throw p0
    :try_end_24
    .catchall {:try_start_23 .. :try_end_24} :catchall_24

    .line 37
    :catchall_24
    move-exception p0

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 38
    :goto_2a
    return-void
.end method

.method static maintenance()V
    .registers 15

    .line 134
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 135
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/lang/Object;

    monitor-enter v2
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_69

    const/4 v3, 0x0

    const/4 v4, 0x0

    move v5, v3

    move-object v6, v4

    :goto_b
    const/4 v7, 0x4

    if-ge v5, v7, :cond_55

    :try_start_e
    sget-object v8, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->CHAINS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    aget-object v8, v8, v5

    if-nez v8, :cond_15

    goto :goto_52

    .line 136
    :cond_15
    iget v9, v8, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->gap:I

    const/4 v10, 0x1

    if-nez v9, :cond_29

    iget-wide v11, v8, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->lastAt:J

    sub-long v11, v0, v11

    const-wide/16 v13, 0x7530

    cmp-long v9, v11, v13

    if-ltz v9, :cond_29

    iput v10, v8, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->gap:I

    iput-wide v0, v8, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->gapAt:J

    goto :goto_52

    .line 137
    :cond_29
    iget v9, v8, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->gap:I

    if-eqz v9, :cond_52

    iget-wide v11, v8, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->gapAt:J

    sub-long v11, v0, v11

    const-wide/16 v13, 0x2710

    cmp-long v9, v11, v13

    if-ltz v9, :cond_52

    iget-wide v11, v8, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->lastAt:J

    iget-wide v13, v8, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->gapAt:J

    cmp-long v9, v11, v13

    if-gtz v9, :cond_52

    .line 138
    iput v10, v8, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->censored:I

    sget-wide v9, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->censoredCount:J

    const-wide/16 v11, 0x1

    add-long/2addr v9, v11

    sput-wide v9, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->censoredCount:J

    sget-object v9, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->CHAINS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    aput-object v4, v9, v5

    if-nez v6, :cond_50

    new-array v6, v7, [Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    :cond_50
    aput-object v8, v6, v5

    .line 135
    :cond_52
    :goto_52
    add-int/lit8 v5, v5, 0x1

    goto :goto_b

    .line 140
    :cond_55
    monitor-exit v2
    :try_end_56
    .catchall {:try_start_e .. :try_end_56} :catchall_66

    .line 141
    if-eqz v6, :cond_65

    :try_start_58
    array-length v2, v6

    :goto_59
    if-ge v3, v2, :cond_65

    aget-object v4, v6, v3

    if-eqz v4, :cond_62

    invoke-static {v4, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->emit(Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;J)V
    :try_end_62
    .catchall {:try_start_58 .. :try_end_62} :catchall_69

    :cond_62
    add-int/lit8 v3, v3, 0x1

    goto :goto_59

    .line 142
    :cond_65
    goto :goto_6f

    .line 140
    :catchall_66
    move-exception v0

    :try_start_67
    monitor-exit v2
    :try_end_68
    .catchall {:try_start_67 .. :try_end_68} :catchall_66

    :try_start_68
    throw v0
    :try_end_69
    .catchall {:try_start_68 .. :try_end_69} :catchall_69

    .line 142
    :catchall_69
    move-exception v0

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 143
    :goto_6f
    return-void
.end method

.method static member(JII)V
    .registers 5

    .line 91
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
    .registers 16

    .line 95
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/lang/Object;

    monitor-enter v1
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_4c

    .line 96
    if-ltz p4, :cond_e

    :try_start_9
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->META:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 97
    :cond_e
    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadataWindow:J

    const-wide/16 v6, 0x0

    cmp-long v0, v2, v6

    if-eqz v0, :cond_20

    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadataWindow:J

    sub-long v2, v4, v2

    const-wide/16 v6, 0x2710

    cmp-long v0, v2, v6

    if-ltz v0, :cond_25

    :cond_20
    sput-wide v4, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadataWindow:J

    const/4 v0, 0x0

    sput v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadataRows:I

    .line 98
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

    const/4 v9, 0x1

    add-int/2addr v0, v9

    sput v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadataRows:I

    .line 99
    monitor-exit v1
    :try_end_3a
    .catchall {:try_start_9 .. :try_end_3a} :catchall_48

    .line 100
    :try_start_3a
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$2;

    move-wide v1, p0

    move v3, p2

    move v6, p3

    move v7, p4

    move v8, p5

    invoke-direct/range {v0 .. v8}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$2;-><init>(JIJIII)V

    invoke-static {v9, v1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->submit(IJLjava/lang/Runnable;)V
    :try_end_47
    .catchall {:try_start_3a .. :try_end_47} :catchall_4c

    .line 101
    goto :goto_52

    .line 99
    :catchall_48
    move-exception v0

    move-object p0, v0

    :try_start_4a
    monitor-exit v1
    :try_end_4b
    .catchall {:try_start_4a .. :try_end_4b} :catchall_48

    :try_start_4b
    throw p0
    :try_end_4c
    .catchall {:try_start_4b .. :try_end_4c} :catchall_4c

    .line 101
    :catchall_4c
    move-exception v0

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 102
    :goto_52
    return-void
.end method

.method static notice(JLjava/lang/Object;)V
    .registers 8

    .line 88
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

    .line 89
    goto :goto_36

    .line 88
    :catchall_2d
    move-exception p0

    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_7 .. :try_end_2f} :catchall_2d

    :try_start_2f
    throw p0
    :try_end_30
    .catchall {:try_start_2f .. :try_end_30} :catchall_30

    .line 89
    :catchall_30
    move-exception p0

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 90
    :goto_36
    return-void
.end method

.method private static number(Ljava/lang/Object;)I
    .registers 1

    .line 33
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
    .registers 15

    .line 104
    :try_start_0
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/lang/Object;

    monitor-enter v1
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4a

    .line 105
    :try_start_3
    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->publicWindow:J

    const-wide/16 v5, 0x0

    cmp-long v0, v2, v5

    if-eqz v0, :cond_15

    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->publicWindow:J

    sub-long v2, p5, v2

    const-wide/16 v5, 0x2710

    cmp-long v0, v2, v5

    if-ltz v0, :cond_1a

    :cond_15
    sput-wide p5, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->publicWindow:J

    const/4 v0, 0x0

    sput v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->publicRows:I

    .line 107
    :cond_1a
    const/16 v0, 0x8

    if-ne p3, v0, :cond_3a

    sget v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->publicRows:I

    const/4 v2, 0x4

    if-lt v0, v2, :cond_24

    goto :goto_3a

    :cond_24
    sget v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->publicRows:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->publicRows:I

    .line 108
    monitor-exit v1
    :try_end_2b
    .catchall {:try_start_3 .. :try_end_2b} :catchall_47

    .line 109
    :try_start_2b
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$3;

    move-wide v1, p0

    move v3, p2

    move v4, p3

    move-object v7, p4

    move-wide v5, p5

    invoke-direct/range {v0 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$3;-><init>(JIIJLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    const/4 v1, 0x2

    invoke-static {v1, p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->submit(IJLjava/lang/Runnable;)V
    :try_end_39
    .catchall {:try_start_2b .. :try_end_39} :catchall_4a

    .line 110
    goto :goto_50

    .line 107
    :cond_3a
    :goto_3a
    :try_start_3a
    sget-wide v4, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->publicDrop:J

    const-wide/16 v6, 0x1

    add-long/2addr v4, v6

    sput-wide v4, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->publicDrop:J

    sput-wide p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->lastProjectionSeq:J

    sput p3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->lastProjectionReason:I

    monitor-exit v1

    return-void

    .line 108
    :catchall_47
    move-exception v0

    monitor-exit v1
    :try_end_49
    .catchall {:try_start_3a .. :try_end_49} :catchall_47

    :try_start_49
    throw v0
    :try_end_4a
    .catchall {:try_start_49 .. :try_end_4a} :catchall_4a

    .line 110
    :catchall_4a
    move-exception v0

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 111
    :goto_50
    return-void
.end method

.method public static registration(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 19

    .line 114
    move/from16 v7, p3

    :try_start_2
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    .line 115
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->number(Ljava/lang/Object;)I

    move-result v0

    invoke-static/range {p2 .. p2}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->number(Ljava/lang/Object;)I

    move-result v1

    invoke-static/range {p1 .. p1}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->number(Ljava/lang/Object;)I

    move-result v2

    .line 116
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

    .line 117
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

    .line 118
    :cond_44
    :goto_44
    const-wide/16 v10, 0x1

    if-nez v12, :cond_4f

    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->registrationDrop:J

    add-long/2addr v0, v10

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->registrationDrop:J

    monitor-exit v5

    return-void

    .line 119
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

    .line 120
    iget-wide v1, v12, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->number:J
    :try_end_7a
    .catchall {:try_start_15 .. :try_end_7a} :catchall_b3

    move-object v8, v5

    :try_start_7b
    iget v5, v12, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->binder:I

    iget v9, v12, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->callback:I

    iget v10, v12, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Registration;->reused:I

    .line 121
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

    .line 122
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

    .line 123
    monitor-exit v8
    :try_end_a7
    .catchall {:try_start_7b .. :try_end_a7} :catchall_b7

    .line 124
    :try_start_a7
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$4;

    move v6, v9

    move v8, v10

    invoke-direct/range {v0 .. v8}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$4;-><init>(JJIIII)V

    const/4 v3, 0x3

    invoke-static {v3, v1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->submit(IJLjava/lang/Runnable;)V
    :try_end_b2
    .catchall {:try_start_a7 .. :try_end_b2} :catchall_b9

    .line 125
    goto :goto_bf

    .line 123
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

    .line 125
    :catchall_b9
    move-exception v0

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 126
    :goto_bf
    return-void
.end method

.method static route(IJJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JJIIJ)V
    .registers 43

    .line 58
    move/from16 v1, p0

    move/from16 v0, p5

    move-wide/from16 v10, p9

    move-wide/from16 v12, p11

    move/from16 v14, p13

    move/from16 v15, p14

    const/4 v2, 0x3

    if-ne v1, v2, :cond_20

    const/4 v3, 0x7

    if-ne v0, v3, :cond_20

    move-wide/from16 v1, p1

    move/from16 v4, p6

    move/from16 v3, p7

    move-object/from16 v5, p8

    move-wide/from16 v6, p15

    invoke-static/range {v1 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->projection(JIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    return-void

    .line 59
    :cond_20
    nop

    .line 61
    const/4 v4, 0x0

    const/4 v5, 0x1

    :try_start_23
    sget-object v16, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/lang/Object;

    monitor-enter v16
    :try_end_26
    .catchall {:try_start_23 .. :try_end_26} :catchall_1bc

    .line 62
    const-wide/16 v17, 0x1

    const/16 v19, -0x1

    const-wide/16 v6, 0x2710

    const-wide/16 v8, 0x0

    if-ne v1, v5, :cond_99

    if-ne v0, v5, :cond_99

    if-nez p6, :cond_99

    .line 63
    :try_start_34
    sget-object v20, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual/range {v20 .. v20}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 64
    sget-wide v20, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->window:J
    :try_end_3b
    .catchall {:try_start_34 .. :try_end_3b} :catchall_93

    cmp-long v20, v20, v8

    if-eqz v20, :cond_4d

    :try_start_3f
    sget-wide v20, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->window:J
    :try_end_41
    .catchall {:try_start_3f .. :try_end_41} :catchall_48

    sub-long v20, p15, v20

    cmp-long v20, v20, v6

    if-ltz v20, :cond_51

    goto :goto_4d

    .line 79
    :catchall_48
    move-exception v0

    move-wide/from16 v3, p1

    goto/16 :goto_1b3

    .line 64
    :cond_4d
    :goto_4d
    :try_start_4d
    sput-wide p15, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->window:J

    sput v4, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->admitted:I
    :try_end_51
    .catchall {:try_start_4d .. :try_end_51} :catchall_93

    .line 65
    :cond_51
    move v2, v4

    :goto_52
    const/4 v3, 0x4

    if-ge v2, v3, :cond_61

    :try_start_55
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->CHAINS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    aget-object v3, v3, v2
    :try_end_59
    .catchall {:try_start_55 .. :try_end_59} :catchall_48

    if-nez v3, :cond_5e

    move/from16 v22, v2

    goto :goto_63

    :cond_5e
    add-int/lit8 v2, v2, 0x1

    goto :goto_52

    :cond_61
    move/from16 v22, v19

    .line 66
    :goto_63
    :try_start_63
    sget v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->admitted:I

    const/4 v3, 0x4

    if-ge v2, v3, :cond_86

    if-gez v22, :cond_6e

    move-wide/from16 v3, p1

    move v8, v5

    goto :goto_89

    .line 67
    :cond_6e
    sget v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->admitted:I

    add-int/2addr v2, v5

    sput v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->admitted:I

    sget-object v23, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->CHAINS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;
    :try_end_77
    .catchall {:try_start_63 .. :try_end_77} :catchall_93

    move-wide/from16 v3, p1

    move/from16 v9, p6

    move-wide/from16 v6, p15

    move v8, v5

    move/from16 v5, p7

    :try_start_80
    invoke-direct/range {v2 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;-><init>(JIJ)V

    aput-object v2, v23, v22

    goto :goto_a0

    .line 66
    :cond_86
    move-wide/from16 v3, p1

    move v8, v5

    :goto_89
    sget-wide v5, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->notAdmitted:J

    add-long v5, v5, v17

    sput-wide v5, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->notAdmitted:J

    sput-wide v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->lastNotAdmitted:J

    monitor-exit v16

    return-void

    .line 79
    :catchall_93
    move-exception v0

    move-wide/from16 v3, p1

    move v8, v5

    goto/16 :goto_1b3

    .line 62
    :cond_99
    move-wide/from16 v3, p1

    move/from16 v9, p6

    move-wide/from16 v6, p15

    move v8, v5

    .line 69
    :goto_a0
    if-ne v1, v8, :cond_a5

    move-wide/from16 v21, v3

    goto :goto_a7

    :cond_a5
    move-wide/from16 v21, p3

    :goto_a7
    invoke-static/range {v21 .. v22}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->find(J)Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    move-result-object v2

    if-eqz v2, :cond_1ad

    if-lt v0, v8, :cond_1ad

    const/16 v5, 0xd

    if-le v0, v5, :cond_b8

    move-wide/from16 v6, p3

    const/4 v8, 0x5

    goto/16 :goto_1b0

    .line 70
    :cond_b8
    iput-wide v6, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->lastAt:J

    iput v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->lastEvent:I

    iput v9, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->lastReason:I

    const/4 v8, 0x0

    iput v8, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->gap:I

    const-wide/16 v5, 0x0

    iput-wide v5, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->gapAt:J

    .line 71
    iget-wide v5, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->mask:J

    shl-long v7, v17, v0

    or-long/2addr v5, v7

    iput-wide v5, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->mask:J

    iget-object v5, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->reason:[I

    aput v9, v5, v0

    iget-wide v5, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->at:J

    sub-long v5, p15, v5

    iget-object v7, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->dt:[J

    const-wide/16 v24, 0x0

    cmp-long v8, v5, v24

    const-wide/16 v17, -0x1

    if-gez v8, :cond_e3

    move-object/from16 v22, v7

    move-wide/from16 v5, v17

    goto :goto_eb

    :cond_e3
    move-object/from16 v22, v7

    const-wide/16 v7, 0x2710

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    :goto_eb
    aput-wide v5, v22, v0

    .line 72
    move-object/from16 v5, p8

    if-nez v5, :cond_f4

    move-wide/from16 v6, v17

    goto :goto_f6

    :cond_f4
    iget-wide v6, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    :goto_f6
    iput-wide v6, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->endSelection:J

    if-nez v5, :cond_fd

    move-wide/from16 v6, v17

    goto :goto_ff

    :cond_fd
    iget-wide v6, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    :goto_ff
    iput-wide v6, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->endConnection:J

    if-nez v5, :cond_106

    move/from16 v6, v19

    goto :goto_108

    :cond_106
    iget v6, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    :goto_108
    iput v6, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->endSelected:I

    .line 73
    iget-wide v6, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->selection:J

    const-wide/16 v24, 0x0

    cmp-long v6, v6, v24

    if-gez v6, :cond_120

    if-eqz v5, :cond_120

    iget-wide v6, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    iput-wide v6, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->selection:J

    iget-wide v6, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    iput-wide v6, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->connection:J

    iget v5, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    iput v5, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->selected:I

    .line 74
    :cond_120
    const-wide/16 v24, 0x0

    cmp-long v5, v10, v24

    if-ltz v5, :cond_128

    iput-wide v10, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->explicit:J

    :cond_128
    const-wide/16 v24, 0x0

    cmp-long v5, v12, v24

    if-ltz v5, :cond_130

    iput-wide v12, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->card:J

    :cond_130
    if-ltz v14, :cond_134

    iput v14, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->sessions:I

    :cond_134
    if-ltz v15, :cond_138

    iput v15, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->playing:I

    .line 75
    :cond_138
    const/4 v5, 0x2

    if-ne v1, v5, :cond_154

    const-wide/16 v24, 0x0

    cmp-long v6, p3, v24

    if-eqz v6, :cond_154

    iput-wide v3, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->snapshotSeq:J
    :try_end_143
    .catchall {:try_start_80 .. :try_end_143} :catchall_1b2

    move-wide/from16 v6, p3

    :try_start_145
    iput-wide v6, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->snapshotParent:J

    const/16 v8, 0xd

    if-ne v0, v8, :cond_156

    if-ne v9, v8, :cond_156

    const/4 v8, 0x1

    iput v8, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->workerEarly:I
    :try_end_150
    .catchall {:try_start_145 .. :try_end_150} :catchall_151

    goto :goto_156

    .line 79
    :catchall_151
    move-exception v0

    goto/16 :goto_1b5

    .line 75
    :cond_154
    move-wide/from16 v6, p3

    .line 76
    :cond_156
    :goto_156
    const/4 v8, 0x1

    if-ne v1, v8, :cond_16e

    if-ne v0, v8, :cond_160

    if-nez v9, :cond_15e

    goto :goto_160

    :cond_15e
    const/4 v8, 0x5

    goto :goto_186

    :cond_160
    :goto_160
    const/4 v8, 0x3

    if-ne v0, v8, :cond_168

    if-eqz v9, :cond_168

    const/4 v8, 0x4

    if-ne v9, v8, :cond_15e

    :cond_168
    const/4 v8, 0x5

    if-ne v0, v8, :cond_16f

    if-nez v9, :cond_186

    goto :goto_16f

    :cond_16e
    const/4 v8, 0x5

    :cond_16f
    :goto_16f
    if-ne v1, v5, :cond_188

    const-wide/16 v24, 0x0

    cmp-long v5, v6, v24

    if-eqz v5, :cond_188

    const/16 v5, 0xd

    if-ne v0, v5, :cond_17f

    if-eqz v9, :cond_17f

    if-ne v9, v5, :cond_186

    :cond_17f
    const/16 v5, 0xa

    if-ne v0, v5, :cond_188

    const/4 v5, 0x1

    if-ne v9, v5, :cond_188

    :cond_186
    :goto_186
    const/4 v5, 0x1

    goto :goto_189

    :cond_188
    const/4 v5, 0x0

    .line 78
    :goto_189
    const/4 v10, 0x0

    if-eqz v5, :cond_1a3

    mul-int/lit8 v0, v0, 0x64

    add-int/2addr v0, v9

    :try_start_18f
    iput v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->terminal:I

    const/4 v0, 0x0

    :goto_192
    const/4 v5, 0x4

    if-ge v0, v5, :cond_1a4

    sget-object v9, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->CHAINS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    aget-object v9, v9, v0

    if-ne v9, v2, :cond_1a0

    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->CHAINS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    aput-object v10, v5, v0

    goto :goto_1a4

    :cond_1a0
    add-int/lit8 v0, v0, 0x1

    goto :goto_192

    :cond_1a3
    move-object v2, v10

    .line 79
    :cond_1a4
    :goto_1a4
    monitor-exit v16
    :try_end_1a5
    .catchall {:try_start_18f .. :try_end_1a5} :catchall_1ba

    .line 80
    if-eqz v2, :cond_1ac

    move-wide/from16 v9, p15

    :try_start_1a9
    invoke-static {v2, v9, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->emit(Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;J)V
    :try_end_1ac
    .catchall {:try_start_1a9 .. :try_end_1ac} :catchall_1b8

    .line 81
    :cond_1ac
    goto :goto_1d0

    .line 69
    :cond_1ad
    move-wide/from16 v6, p3

    const/4 v8, 0x5

    :goto_1b0
    :try_start_1b0
    monitor-exit v16

    return-void

    .line 79
    :catchall_1b2
    move-exception v0

    :goto_1b3
    move-wide/from16 v6, p3

    :goto_1b5
    const/4 v8, 0x5

    :goto_1b6
    monitor-exit v16
    :try_end_1b7
    .catchall {:try_start_1b0 .. :try_end_1b7} :catchall_1ba

    :try_start_1b7
    throw v0
    :try_end_1b8
    .catchall {:try_start_1b7 .. :try_end_1b8} :catchall_1b8

    .line 81
    :catchall_1b8
    move-exception v0

    goto :goto_1c2

    .line 79
    :catchall_1ba
    move-exception v0

    goto :goto_1b6

    .line 81
    :catchall_1bc
    move-exception v0

    move-wide/from16 v3, p1

    move-wide/from16 v6, p3

    const/4 v8, 0x5

    :goto_1c2
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    const/4 v5, 0x1

    if-ne v1, v5, :cond_1cb

    goto :goto_1cc

    :cond_1cb
    move-wide v3, v6

    :goto_1cc
    const/4 v1, 0x0

    invoke-static {v1, v3, v4, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->loss(IJI)V

    .line 82
    :goto_1d0
    return-void
.end method

.method private static submit(IJLjava/lang/Runnable;)V
    .registers 4

    .line 40
    :try_start_0
    invoke-static {p0, p1, p2, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->chainTask(IJLjava/lang/Runnable;)V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    goto :goto_9

    :catchall_4
    move-exception p3

    const/4 p3, 0x2

    invoke-static {p0, p1, p2, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->loss(IJI)V

    .line 41
    :goto_9
    return-void
.end method

.method static tick()V
    .registers 20

    .line 146
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->maintenance()V

    .line 147
    :try_start_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    .line 148
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOCK:Ljava/lang/Object;

    monitor-enter v1
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_108

    :try_start_a
    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->healthAt:J

    const-wide/16 v12, 0x0

    cmp-long v0, v2, v12

    if-eqz v0, :cond_1e

    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->healthAt:J

    sub-long v2, v9, v2

    const-wide/16 v4, 0x2710

    cmp-long v0, v2, v4

    if-gez v0, :cond_1e

    monitor-exit v1

    return-void

    :cond_1e
    sput-wide v9, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->healthAt:J

    .line 149
    const/16 v0, 0x11

    new-array v11, v0, [J

    const/4 v14, 0x4

    new-array v4, v14, [J

    new-array v7, v14, [J

    new-array v5, v14, [I

    new-array v6, v14, [I

    new-array v8, v14, [I

    .line 150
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

    sget-wide v15, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->lossCursor:J

    const/4 v12, 0x5

    aput-wide v15, v11, v12

    .line 151
    sget-wide v15, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->notAdmitted:J

    const/4 v13, 0x0

    aput-wide v15, v11, v13

    sget-wide v15, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->metadataDrop:J

    const/16 v17, 0x1

    aput-wide v15, v11, v17

    sget-wide v15, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->registrationDrop:J

    const/16 v17, 0x2

    aput-wide v15, v11, v17

    sget-wide v15, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->publicDrop:J

    const/16 v17, 0x3

    aput-wide v15, v11, v17

    sget-wide v15, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->lastNotAdmitted:J

    aput-wide v15, v11, v14

    .line 152
    sget-object v15, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v15}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v15

    const/16 v17, 0x6

    aput-wide v15, v11, v17

    sget-object v15, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->META:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v15}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v15

    const/16 v17, 0x7

    aput-wide v15, v11, v17

    sget-object v15, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v15}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v15

    const/16 v17, 0x8

    aput-wide v15, v11, v17

    move v15, v13

    :goto_86
    if-ge v15, v12, :cond_96

    add-int/lit8 v16, v15, 0x9

    sget-object v12, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->LOSSES:Ljava/util/concurrent/atomic/AtomicLongArray;

    invoke-virtual {v12, v15}, Ljava/util/concurrent/atomic/AtomicLongArray;->get(I)J

    move-result-wide v18

    aput-wide v18, v11, v16

    add-int/lit8 v15, v15, 0x1

    const/4 v12, 0x5

    goto :goto_86

    .line 153
    :cond_96
    sget-wide v15, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->censoredCount:J

    const/16 v12, 0xe

    aput-wide v15, v11, v12

    sget-wide v15, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->lastProjectionSeq:J

    const/16 v12, 0xf

    aput-wide v15, v11, v12

    sget v12, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->lastProjectionReason:I

    int-to-long v13, v12

    const/16 v12, 0x10

    aput-wide v13, v11, v12

    .line 154
    const/4 v13, 0x0

    :goto_aa
    const/4 v15, 0x4

    if-ge v13, v15, :cond_e8

    sget-object v12, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->CHAINS:[Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    aget-object v12, v12, v13
    :try_end_b1
    .catchall {:try_start_a .. :try_end_b1} :catchall_102

    if-eqz v12, :cond_d7

    move-object/from16 v16, v0

    move-object v14, v1

    :try_start_b6
    iget-wide v0, v12, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->seq:J

    aput-wide v0, v4, v13

    iget-wide v0, v12, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->at:J

    sub-long v0, v9, v0

    move-object/from16 v17, v2

    move-object/from16 v18, v3

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    aput-wide v0, v7, v13

    iget v0, v12, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->lastEvent:I

    aput v0, v5, v13

    iget v0, v12, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->lastReason:I

    aput v0, v6, v13

    iget v0, v12, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->gap:I

    aput v0, v8, v13

    goto :goto_de

    :cond_d7
    move-object/from16 v16, v0

    move-object v14, v1

    move-object/from16 v17, v2

    move-object/from16 v18, v3

    :goto_de
    add-int/lit8 v13, v13, 0x1

    move-object v1, v14

    move-object/from16 v0, v16

    move-object/from16 v2, v17

    move-object/from16 v3, v18

    goto :goto_aa

    .line 155
    :cond_e8
    move-object/from16 v16, v0

    move-object v14, v1

    move-object/from16 v17, v2

    move-object/from16 v18, v3

    monitor-exit v14
    :try_end_f0
    .catchall {:try_start_b6 .. :try_end_f0} :catchall_106

    .line 156
    :try_start_f0
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;

    move-object/from16 v1, v16

    move-object/from16 v2, v17

    move-object/from16 v3, v18

    invoke-direct/range {v0 .. v11}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;-><init>([J[I[I[J[I[I[J[IJ[J)V

    const-wide/16 v2, 0x0

    const/4 v15, 0x4

    invoke-static {v15, v2, v3, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->submit(IJLjava/lang/Runnable;)V
    :try_end_101
    .catchall {:try_start_f0 .. :try_end_101} :catchall_108

    .line 161
    goto :goto_10e

    .line 155
    :catchall_102
    move-exception v0

    move-object v14, v1

    :goto_104
    :try_start_104
    monitor-exit v14
    :try_end_105
    .catchall {:try_start_104 .. :try_end_105} :catchall_106

    :try_start_105
    throw v0
    :try_end_106
    .catchall {:try_start_105 .. :try_end_106} :catchall_108

    :catchall_106
    move-exception v0

    goto :goto_104

    .line 161
    :catchall_108
    move-exception v0

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->ERRORS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 162
    :goto_10e
    return-void
.end method
