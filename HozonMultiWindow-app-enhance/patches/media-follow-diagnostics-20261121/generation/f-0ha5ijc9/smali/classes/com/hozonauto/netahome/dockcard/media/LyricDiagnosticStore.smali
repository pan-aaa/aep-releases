.class final Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;
.super Ljava/lang/Object;
.source "LyricDiagnosticStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;
    }
.end annotation


# static fields
.field private static final APPEND_ATTEMPTS:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final BACKOFF_SKIPPED:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final CONTENTIONS:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final DISK:Ljava/lang/Object;

.field private static final EVENT_APPENDED:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final EVENT_BUDGET_DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final EVENT_REJECTED:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final FAILURE:Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;

.field private static final FAILURES:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final HEADER:[B

.field private static final HEALTH:Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;

.field private static final HEALTH_APPENDED:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final HEALTH_ATTEMPTS:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final HEALTH_BUDGET_DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final HEALTH_ENQUEUED:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final HEALTH_REJECTED:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final IO_STREAK:[I

.field private static final LAST_WARNING:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final MAX_BYTES:J = 0xf4240L

.field private static final MILESTONE:Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;

.field private static final RETRY_AT:[J

.field private static final ROOT:Ljava/lang/String; = "/storage/emulated/0/Download/zq-log/Mutwindown"

.field private static final ROTATIONS:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final WRITER_ENQUEUED:Ljava/util/concurrent/atomic/AtomicLong;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 22
    const-string v0, "# Mutwindown lyric diagnostics v2 | lanes=health,events | slots_per_lane=2 | max_bytes=1000000\n"

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEADER:[B

    .line 23
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->DISK:Ljava/lang/Object;

    .line 24
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->FAILURES:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->CONTENTIONS:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->ROTATIONS:Ljava/util/concurrent/atomic/AtomicLong;

    .line 25
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->EVENT_BUDGET_DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEALTH_BUDGET_DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEALTH_ENQUEUED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 26
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEALTH_REJECTED:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->EVENT_REJECTED:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEALTH_APPENDED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 27
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->EVENT_APPENDED:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->WRITER_ENQUEUED:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->LAST_WARNING:Ljava/util/concurrent/atomic/AtomicLong;

    .line 28
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEALTH_ATTEMPTS:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->APPEND_ATTEMPTS:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->BACKOFF_SKIPPED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 29
    const/4 v0, 0x2

    new-array v1, v0, [J

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->RETRY_AT:[J

    .line 30
    new-array v0, v0, [I

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->IO_STREAK:[I

    .line 31
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;

    const-wide/16 v1, 0x1f4

    const/16 v3, 0x8

    invoke-direct {v0, v3, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;-><init>(IJ)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEALTH:Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;

    const/16 v1, 0x10

    const-wide/16 v4, 0x1388

    invoke-direct {v0, v1, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;-><init>(IJ)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->FAILURE:Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;

    const-wide/16 v1, 0x2710

    invoke-direct {v0, v3, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;-><init>(IJ)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->MILESTONE:Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static captureFailure()V
    .registers 1

    .line 68
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->FAILURES:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    const-string v0, "capture"

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->warning(Ljava/lang/String;)V

    return-void
.end method

.method private static check(Ljava/io/File;Ljava/io/File;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 145
    invoke-virtual {p1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v0

    .line 146
    invoke-virtual {p0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-virtual {p1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_23

    .line 147
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_23

    .line 148
    return-void

    .line 147
    :cond_23
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0}, Ljava/io/IOException;-><init>()V

    throw p0
.end method

.method static counters()[J
    .registers 30

    .line 70
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->FAILURES:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->CONTENTIONS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->ROTATIONS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4

    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->EVENT_BUDGET_DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v6

    sget-object v8, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEALTH_BUDGET_DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 71
    invoke-virtual {v8}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v8

    sget-object v10, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEALTH_ENQUEUED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v10}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v10

    sget-object v12, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEALTH_REJECTED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v12}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v12

    sget-object v14, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->EVENT_REJECTED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v14}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v14

    sget-object v16, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEALTH_APPENDED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 72
    invoke-virtual/range {v16 .. v16}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v16

    sget-object v18, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->EVENT_APPENDED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual/range {v18 .. v18}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v18

    sget-object v20, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->WRITER_ENQUEUED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual/range {v20 .. v20}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v20

    sget-object v22, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEALTH_ATTEMPTS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual/range {v22 .. v22}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v22

    sget-object v24, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->APPEND_ATTEMPTS:Ljava/util/concurrent/atomic/AtomicLong;

    .line 73
    invoke-virtual/range {v24 .. v24}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v24

    sget-object v26, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->BACKOFF_SKIPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual/range {v26 .. v26}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v26

    move-wide/from16 v28, v0

    const/16 v0, 0xe

    new-array v0, v0, [J

    const/4 v1, 0x0

    aput-wide v28, v0, v1

    const/4 v1, 0x1

    aput-wide v2, v0, v1

    const/4 v1, 0x2

    aput-wide v4, v0, v1

    const/4 v1, 0x3

    aput-wide v6, v0, v1

    const/4 v1, 0x4

    aput-wide v8, v0, v1

    const/4 v1, 0x5

    aput-wide v10, v0, v1

    const/4 v1, 0x6

    aput-wide v12, v0, v1

    const/4 v1, 0x7

    aput-wide v14, v0, v1

    const/16 v1, 0x8

    aput-wide v16, v0, v1

    const/16 v1, 0x9

    aput-wide v18, v0, v1

    const/16 v1, 0xa

    aput-wide v20, v0, v1

    const/16 v1, 0xb

    aput-wide v22, v0, v1

    const/16 v1, 0xc

    aput-wide v24, v0, v1

    const/16 v1, 0xd

    aput-wide v26, v0, v1

    .line 70
    return-object v0
.end method

.method static enqueued(Z)V
    .registers 2

    .line 62
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->WRITER_ENQUEUED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    if-eqz p0, :cond_c

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEALTH_ENQUEUED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    .line 63
    :cond_c
    return-void
.end method

.method static eventAdmission(Z)Z
    .registers 1

    .line 58
    if-eqz p0, :cond_5

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->FAILURE:Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;

    goto :goto_7

    :cond_5
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->MILESTONE:Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;

    :goto_7
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;->take()Z

    move-result p0

    if-eqz p0, :cond_f

    const/4 p0, 0x1

    return p0

    .line 59
    :cond_f
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->EVENT_BUDGET_DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    const-string p0, "event_budget"

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->warning(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method static healthAdmission()Z
    .registers 1

    .line 53
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEALTH_ATTEMPTS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    .line 54
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEALTH:Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;->take()Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x1

    return v0

    .line 55
    :cond_f
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEALTH_BUDGET_DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    const-string v0, "health_budget"

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->warning(Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0
.end method

.method static increment(Ljava/util/concurrent/atomic/AtomicLong;)J
    .registers 5

    .line 35
    nop

    :cond_1
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    const-wide v2, 0x7fffffffffffffffL

    cmp-long v2, v0, v2

    if-nez v2, :cond_f

    return-wide v0

    .line 36
    :cond_f
    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    invoke-virtual {p0, v0, v1, v2, v3}, Ljava/util/concurrent/atomic/AtomicLong;->compareAndSet(JJ)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 37
    return-wide v2
.end method

.method private static ioFailure(ILjava/lang/String;)V
    .registers 9

    .line 140
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->FAILURES:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->IO_STREAK:[I

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->IO_STREAK:[I

    aget v1, v1, p0

    add-int/lit8 v1, v1, 0x1

    const/4 v2, 0x6

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    aput v1, v0, p0

    .line 141
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->RETRY_AT:[J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->IO_STREAK:[I

    aget v3, v3, p0

    const-wide/16 v4, 0x3e8

    shl-long v3, v4, v3

    const-wide/32 v5, 0xea60

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    add-long/2addr v1, v3

    aput-wide v1, v0, p0

    .line 142
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->warning(Ljava/lang/String;)V

    .line 143
    return-void
.end method

.method static rejected(Z)V
    .registers 2

    .line 65
    if-eqz p0, :cond_5

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEALTH_REJECTED:Ljava/util/concurrent/atomic/AtomicLong;

    goto :goto_7

    :cond_5
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->EVENT_REJECTED:Ljava/util/concurrent/atomic/AtomicLong;

    :goto_7
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    if-eqz p0, :cond_f

    const-string p0, "health_queue"

    goto :goto_11

    :cond_f
    const-string p0, "event_queue"

    :goto_11
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->warning(Ljava/lang/String;)V

    .line 66
    return-void
.end method

.method private static trimOversize(Ljava/io/File;Ljava/io/File;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 150
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/32 v2, 0xf4240

    cmp-long v0, v0, v2

    if-gtz v0, :cond_c

    return-void

    .line 151
    :cond_c
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->check(Ljava/io/File;Ljava/io/File;)V

    .line 152
    new-instance p0, Ljava/io/FileOutputStream;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    :try_start_15
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEADER:[B

    invoke-virtual {p0, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1a
    .catchall {:try_start_15 .. :try_end_1a} :catchall_23

    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    .line 153
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->ROTATIONS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    .line 154
    return-void

    .line 152
    :catchall_23
    move-exception p1

    :try_start_24
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_27
    .catchall {:try_start_24 .. :try_end_27} :catchall_28

    goto :goto_2c

    :catchall_28
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2c
    throw p1
.end method

.method private static warning(Ljava/lang/String;)V
    .registers 9

    .line 77
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->LAST_WARNING:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    .line 78
    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-eqz v4, :cond_18

    sub-long v4, v0, v2

    const-wide/16 v6, 0x3e8

    cmp-long v4, v4, v6

    if-ltz v4, :cond_20

    :cond_18
    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->LAST_WARNING:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v4, v2, v3, v0, v1}, Ljava/util/concurrent/atomic/AtomicLong;->compareAndSet(JJ)Z

    move-result v0

    if-nez v0, :cond_21

    :cond_20
    return-void

    .line 80
    :cond_21
    const-string v0, "LyricHealthDiag"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "reason="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " failures="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->FAILURES:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " health_enqueued="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEALTH_ENQUEUED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " health_queue_rejected="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEALTH_REJECTED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 81
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " event_queue_rejected="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->EVENT_REJECTED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " health_budget_dropped="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEALTH_BUDGET_DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 82
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " event_budget_dropped="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->EVENT_BUDGET_DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " health_appended="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEALTH_APPENDED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 83
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " event_appended="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->EVENT_APPENDED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " health_attempts="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEALTH_ATTEMPTS:Ljava/util/concurrent/atomic/AtomicLong;

    .line 84
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " append_attempts="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->APPEND_ATTEMPTS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " io_backoff_skipped="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->BACKOFF_SKIPPED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 85
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 80
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_e9
    .catchall {:try_start_0 .. :try_end_e9} :catchall_ea

    goto :goto_eb

    .line 86
    :catchall_ea
    move-exception p0

    :goto_eb
    nop

    .line 87
    return-void
.end method

.method static workerFailure()V
    .registers 1

    .line 67
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->FAILURES:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    const-string v0, "worker"

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->warning(Ljava/lang/String;)V

    return-void
.end method

.method static write(Ljava/lang/String;Ljava/lang/String;)V
    .registers 21

    .line 89
    move-object/from16 v0, p0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->DISK:Ljava/lang/Object;

    monitor-enter v1

    .line 90
    :try_start_5
    const-string v2, "lyric_health"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 91
    if-nez v2, :cond_17

    const-string v3, "music_diag"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_17

    monitor-exit v1
    :try_end_16
    .catchall {:try_start_5 .. :try_end_16} :catchall_29b

    return-void

    .line 92
    :cond_17
    xor-int/lit8 v3, v2, 0x1

    .line 94
    :try_start_19
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->RETRY_AT:[J

    aget-wide v6, v6, v3

    cmp-long v4, v4, v6

    if-gez v4, :cond_31

    .line 95
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->BACKOFF_SKIPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    const-string v0, "io_backoff"

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->warning(Ljava/lang/String;)V
    :try_end_2f
    .catch Ljava/nio/channels/OverlappingFileLockException; {:try_start_19 .. :try_end_2f} :catch_28d
    .catchall {:try_start_19 .. :try_end_2f} :catchall_286

    :try_start_2f
    monitor-exit v1
    :try_end_30
    .catchall {:try_start_2f .. :try_end_30} :catchall_29b

    return-void

    .line 97
    :cond_31
    :try_start_31
    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->APPEND_ATTEMPTS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    .line 98
    new-instance v4, Ljava/io/File;

    const-string v5, "/storage/emulated/0/Download/zq-log/Mutwindown"

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v4

    .line 99
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-nez v5, :cond_54

    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    move-result v5

    if-eqz v5, :cond_4e

    goto :goto_54

    :cond_4e
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0

    .line 100
    :cond_54
    :goto_54
    new-instance v5, Ljava/io/File;

    const-string v6, "lyrics"

    invoke-direct {v5, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v4, v5}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->check(Ljava/io/File;Ljava/io/File;)V

    .line 101
    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-nez v6, :cond_71

    invoke-virtual {v5}, Ljava/io/File;->mkdir()Z

    move-result v6

    if-eqz v6, :cond_6b

    goto :goto_71

    :cond_6b
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0

    .line 102
    :cond_71
    :goto_71
    new-instance v6, Ljava/io/File;

    const-string v7, ".lyrics.lock"

    invoke-direct {v6, v5, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v5, v6}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->check(Ljava/io/File;Ljava/io/File;)V

    .line 103
    new-instance v7, Ljava/io/RandomAccessFile;

    const-string v8, "rw"

    invoke-direct {v7, v6, v8}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_82
    .catch Ljava/nio/channels/OverlappingFileLockException; {:try_start_31 .. :try_end_82} :catch_28d
    .catchall {:try_start_31 .. :try_end_82} :catchall_286

    .line 104
    :try_start_82
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v8

    invoke-virtual {v8}, Ljava/nio/channels/FileChannel;->tryLock()Ljava/nio/channels/FileLock;

    move-result-object v8
    :try_end_8a
    .catchall {:try_start_82 .. :try_end_8a} :catchall_27b

    .line 105
    if-nez v8, :cond_a0

    :try_start_8c
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->CONTENTIONS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    const-string v0, "lock_contention"

    invoke-static {v3, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->ioFailure(ILjava/lang/String;)V
    :try_end_96
    .catchall {:try_start_8c .. :try_end_96} :catchall_26e

    .line 133
    if-eqz v8, :cond_9b

    :try_start_98
    invoke-virtual {v8}, Ljava/nio/channels/FileLock;->close()V
    :try_end_9b
    .catchall {:try_start_98 .. :try_end_9b} :catchall_27b

    .line 134
    :cond_9b
    :try_start_9b
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->close()V
    :try_end_9e
    .catch Ljava/nio/channels/OverlappingFileLockException; {:try_start_9b .. :try_end_9e} :catch_28d
    .catchall {:try_start_9b .. :try_end_9e} :catchall_286

    :try_start_9e
    monitor-exit v1
    :try_end_9f
    .catchall {:try_start_9e .. :try_end_9f} :catchall_29b

    .line 105
    return-void

    .line 106
    :cond_a0
    :try_start_a0
    invoke-static {v4, v5}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->check(Ljava/io/File;Ljava/io/File;)V

    invoke-static {v5, v6}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->check(Ljava/io/File;Ljava/io/File;)V

    .line 107
    if-eqz v2, :cond_ab

    const-string v4, "health"

    goto :goto_ad

    :cond_ab
    const-string v4, "events"

    .line 108
    :goto_ad
    new-instance v6, Ljava/io/File;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "lyric-"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "-0.log"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v6, v5, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v9, Ljava/io/File;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "lyric-"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v10, "-1.log"

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v9, v5, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 109
    invoke-static {v5, v6}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->check(Ljava/io/File;Ljava/io/File;)V

    invoke-static {v5, v9}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->check(Ljava/io/File;Ljava/io/File;)V

    .line 110
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_fb

    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_108

    :cond_fb
    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_10e

    invoke-virtual {v9}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_108

    goto :goto_10e

    :cond_108
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0

    .line 111
    :cond_10e
    :goto_10e
    invoke-static {v5, v6}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->trimOversize(Ljava/io/File;Ljava/io/File;)V

    invoke-static {v5, v9}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->trimOversize(Ljava/io/File;Ljava/io/File;)V

    .line 112
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_11b

    :goto_11a
    goto :goto_147

    :cond_11b
    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_122

    goto :goto_11a

    .line 113
    :cond_122
    invoke-virtual {v6}, Ljava/io/File;->lastModified()J

    move-result-wide v10

    invoke-virtual {v9}, Ljava/io/File;->lastModified()J

    move-result-wide v12

    cmp-long v4, v10, v12

    if-nez v4, :cond_13b

    .line 114
    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v10

    invoke-virtual {v9}, Ljava/io/File;->length()J

    move-result-wide v12

    cmp-long v4, v10, v12

    if-gtz v4, :cond_149

    goto :goto_147

    .line 115
    :cond_13b
    invoke-virtual {v6}, Ljava/io/File;->lastModified()J

    move-result-wide v10

    invoke-virtual {v9}, Ljava/io/File;->lastModified()J

    move-result-wide v12

    cmp-long v4, v10, v12

    if-lez v4, :cond_149

    .line 116
    :goto_147
    move-object v4, v6

    goto :goto_14a

    :cond_149
    move-object v4, v9

    :goto_14a
    new-instance v10, Ljava/text/SimpleDateFormat;

    const-string v11, "yyyy-MM-dd HH:mm:ss.SSS"

    sget-object v12, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v10, v11, v12}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v11, Ljava/util/Date;

    invoke-direct {v11}, Ljava/util/Date;-><init>()V

    invoke-virtual {v10, v11}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v10

    .line 117
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " | "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, " | "

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v10, p1

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, " [ssLog_recovered store=lyrics failures="

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v10, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->FAILURES:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v10}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v10

    invoke-virtual {v0, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, " lock_contentions="

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v10, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->CONTENTIONS:Ljava/util/concurrent/atomic/AtomicLong;

    .line 118
    invoke-virtual {v10}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v10

    invoke-virtual {v0, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, " rotations="

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v10, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->ROTATIONS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v10}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v10

    invoke-virtual {v0, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, " budget_dropped="

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v10, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->EVENT_BUDGET_DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v10}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v10

    invoke-virtual {v0, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, "]\n"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v10, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v10}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 119
    array-length v10, v0

    const/16 v11, 0x1000

    if-le v10, v11, :cond_1df

    const-string v0, "line_bound"

    invoke-static {v3, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->ioFailure(ILjava/lang/String;)V
    :try_end_1d5
    .catchall {:try_start_a0 .. :try_end_1d5} :catchall_26e

    .line 133
    if-eqz v8, :cond_1da

    :try_start_1d7
    invoke-virtual {v8}, Ljava/nio/channels/FileLock;->close()V
    :try_end_1da
    .catchall {:try_start_1d7 .. :try_end_1da} :catchall_27b

    .line 134
    :cond_1da
    :try_start_1da
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1dd
    .catch Ljava/nio/channels/OverlappingFileLockException; {:try_start_1da .. :try_end_1dd} :catch_28d
    .catchall {:try_start_1da .. :try_end_1dd} :catchall_286

    :try_start_1dd
    monitor-exit v1
    :try_end_1de
    .catchall {:try_start_1dd .. :try_end_1de} :catchall_29b

    .line 119
    return-void

    .line 120
    :cond_1df
    :try_start_1df
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v10

    const-wide/32 v12, 0xf4240

    cmp-long v10, v10, v12

    const-wide/16 v14, 0x0

    const/16 v16, 0x1

    if-gtz v10, :cond_210

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v17

    array-length v10, v0

    move-wide/from16 p0, v12

    const/4 v13, 0x0

    int-to-long v11, v10

    add-long v17, v17, v11

    .line 121
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v10

    cmp-long v10, v10, v14

    if-nez v10, :cond_205

    sget-object v10, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEADER:[B

    array-length v10, v10

    goto :goto_206

    :cond_205
    move v10, v13

    :goto_206
    int-to-long v10, v10

    add-long v17, v17, v10

    cmp-long v10, v17, p0

    if-lez v10, :cond_20e

    goto :goto_211

    :cond_20e
    move v10, v13

    goto :goto_213

    .line 120
    :cond_210
    const/4 v13, 0x0

    .line 121
    :goto_211
    move/from16 v10, v16

    .line 122
    :goto_213
    if-eqz v10, :cond_21d

    invoke-virtual {v4, v6}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_21c

    move-object v6, v9

    :cond_21c
    move-object v4, v6

    .line 123
    :cond_21d
    invoke-static {v5, v4}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->check(Ljava/io/File;Ljava/io/File;)V

    .line 124
    xor-int/lit8 v5, v10, 0x1

    if-nez v10, :cond_22f

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v9

    cmp-long v6, v9, v14

    if-nez v6, :cond_22d

    goto :goto_22f

    :cond_22d
    move/from16 v16, v13

    .line 125
    :cond_22f
    :goto_22f
    if-eqz v16, :cond_236

    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->ROTATIONS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    .line 126
    :cond_236
    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v4, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_23b
    .catchall {:try_start_1df .. :try_end_23b} :catchall_26e

    .line 127
    if-eqz v16, :cond_242

    :try_start_23d
    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEADER:[B

    invoke-virtual {v6, v4}, Ljava/io/FileOutputStream;->write([B)V

    .line 128
    :cond_242
    invoke-virtual {v6, v0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_245
    .catchall {:try_start_23d .. :try_end_245} :catchall_263

    .line 129
    :try_start_245
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V

    .line 131
    if-eqz v2, :cond_24d

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEALTH_APPENDED:Ljava/util/concurrent/atomic/AtomicLong;

    goto :goto_24f

    :cond_24d
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->EVENT_APPENDED:Ljava/util/concurrent/atomic/AtomicLong;

    :goto_24f
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    .line 132
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->IO_STREAK:[I

    aput v13, v0, v3

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->RETRY_AT:[J

    aput-wide v14, v0, v3
    :try_end_25a
    .catchall {:try_start_245 .. :try_end_25a} :catchall_26e

    .line 133
    if-eqz v8, :cond_25f

    :try_start_25c
    invoke-virtual {v8}, Ljava/nio/channels/FileLock;->close()V
    :try_end_25f
    .catchall {:try_start_25c .. :try_end_25f} :catchall_27b

    .line 134
    :cond_25f
    :try_start_25f
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->close()V
    :try_end_262
    .catch Ljava/nio/channels/OverlappingFileLockException; {:try_start_25f .. :try_end_262} :catch_28d
    .catchall {:try_start_25f .. :try_end_262} :catchall_286

    goto :goto_28c

    .line 126
    :catchall_263
    move-exception v0

    move-object v2, v0

    :try_start_265
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    :try_end_268
    .catchall {:try_start_265 .. :try_end_268} :catchall_269

    goto :goto_26d

    :catchall_269
    move-exception v0

    :try_start_26a
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_26d
    throw v2
    :try_end_26e
    .catchall {:try_start_26a .. :try_end_26e} :catchall_26e

    .line 104
    :catchall_26e
    move-exception v0

    move-object v2, v0

    if-eqz v8, :cond_27a

    :try_start_272
    invoke-virtual {v8}, Ljava/nio/channels/FileLock;->close()V
    :try_end_275
    .catchall {:try_start_272 .. :try_end_275} :catchall_276

    goto :goto_27a

    :catchall_276
    move-exception v0

    :try_start_277
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_27a
    :goto_27a
    throw v2
    :try_end_27b
    .catchall {:try_start_277 .. :try_end_27b} :catchall_27b

    .line 103
    :catchall_27b
    move-exception v0

    move-object v2, v0

    :try_start_27d
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->close()V
    :try_end_280
    .catchall {:try_start_27d .. :try_end_280} :catchall_281

    goto :goto_285

    :catchall_281
    move-exception v0

    :try_start_282
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_285
    throw v2
    :try_end_286
    .catch Ljava/nio/channels/OverlappingFileLockException; {:try_start_282 .. :try_end_286} :catch_28d
    .catchall {:try_start_282 .. :try_end_286} :catchall_286

    .line 136
    :catchall_286
    move-exception v0

    :try_start_287
    const-string v0, "append"

    invoke-static {v3, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->ioFailure(ILjava/lang/String;)V

    :goto_28c
    goto :goto_299

    .line 135
    :catch_28d
    move-exception v0

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->CONTENTIONS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    const-string v0, "lock_contention"

    invoke-static {v3, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->ioFailure(ILjava/lang/String;)V

    goto :goto_28c

    .line 137
    :goto_299
    monitor-exit v1

    .line 138
    return-void

    .line 137
    :catchall_29b
    move-exception v0

    monitor-exit v1
    :try_end_29d
    .catchall {:try_start_287 .. :try_end_29d} :catchall_29b

    throw v0
.end method
