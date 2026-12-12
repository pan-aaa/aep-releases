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

.field private static final EVENT_APPENDED:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final EVENT_BUDGET_DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final EVENT_REJECTED:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final FAILURE:Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;

.field private static final FAILURES:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final HEALTH:Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;

.field private static final HEALTH_APPENDED:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final HEALTH_ATTEMPTS:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final HEALTH_BUDGET_DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final HEALTH_ENQUEUED:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final HEALTH_REJECTED:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final LAST_WARNING:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final MILESTONE:Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;

.field private static final ROTATIONS:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final WRITER_ENQUEUED:Ljava/util/concurrent/atomic/AtomicLong;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 12
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->FAILURES:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->CONTENTIONS:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->ROTATIONS:Ljava/util/concurrent/atomic/AtomicLong;

    .line 13
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->EVENT_BUDGET_DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEALTH_BUDGET_DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEALTH_ENQUEUED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 14
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEALTH_REJECTED:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->EVENT_REJECTED:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEALTH_APPENDED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 15
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->EVENT_APPENDED:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->WRITER_ENQUEUED:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->LAST_WARNING:Ljava/util/concurrent/atomic/AtomicLong;

    .line 16
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEALTH_ATTEMPTS:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->APPEND_ATTEMPTS:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->BACKOFF_SKIPPED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 17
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

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static captureFailure()V
    .registers 1

    .line 54
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->FAILURES:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    const-string v0, "capture"

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->warning(Ljava/lang/String;)V

    return-void
.end method

.method static counters()[J
    .registers 30

    .line 56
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

    .line 57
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

    .line 58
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

    .line 59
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

    .line 56
    return-object v0
.end method

.method static enqueued(Z)V
    .registers 2

    .line 48
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->WRITER_ENQUEUED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    if-eqz p0, :cond_c

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEALTH_ENQUEUED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    .line 49
    :cond_c
    return-void
.end method

.method static eventAdmission(Z)Z
    .registers 1

    .line 44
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

    .line 45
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

    .line 39
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEALTH_ATTEMPTS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    .line 40
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEALTH:Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore$Budget;->take()Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x1

    return v0

    .line 41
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

    .line 21
    nop

    :cond_1
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    const-wide v2, 0x7fffffffffffffffL

    cmp-long v2, v0, v2

    if-nez v2, :cond_f

    return-wide v0

    .line 22
    :cond_f
    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    invoke-virtual {p0, v0, v1, v2, v3}, Ljava/util/concurrent/atomic/AtomicLong;->compareAndSet(JJ)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 23
    return-wide v2
.end method

.method static rejected(Z)V
    .registers 2

    .line 51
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

    .line 52
    return-void
.end method

.method private static warning(Ljava/lang/String;)V
    .registers 9

    .line 63
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->LAST_WARNING:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    .line 64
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

    .line 66
    :cond_21
    const-string v0, "music"

    const-string v1, "LyricHealthDiag"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "reason="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " failures="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->FAILURES:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " health_enqueued="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEALTH_ENQUEUED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " health_queue_rejected="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEALTH_REJECTED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 67
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " event_queue_rejected="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->EVENT_REJECTED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " health_budget_dropped="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEALTH_BUDGET_DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 68
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " event_budget_dropped="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->EVENT_BUDGET_DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " health_appended="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEALTH_APPENDED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 69
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " event_appended="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->EVENT_APPENDED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " health_attempts="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEALTH_ATTEMPTS:Ljava/util/concurrent/atomic/AtomicLong;

    .line 70
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " append_attempts="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->APPEND_ATTEMPTS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " io_backoff_skipped="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->BACKOFF_SKIPPED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 71
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " sink=logcat store_counters_scope=logical_admission file_io=false"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 66
    const/4 v2, 0x5

    const/4 v3, 0x0

    invoke-static {v2, v0, v1, p0, v3}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssSystemLog(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)Z
    :try_end_f3
    .catchall {:try_start_0 .. :try_end_f3} :catchall_f4

    goto :goto_f5

    .line 72
    :catchall_f4
    move-exception p0

    :goto_f5
    nop

    .line 73
    return-void
.end method

.method static workerFailure()V
    .registers 1

    .line 53
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->FAILURES:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    const-string v0, "worker"

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->warning(Ljava/lang/String;)V

    return-void
.end method

.method static write(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 76
    const-string p1, "lyric_health"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    const-string v0, "music_diag"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    return-void

    .line 77
    :cond_11
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->APPEND_ATTEMPTS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    .line 78
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->HEALTH_APPENDED:Ljava/util/concurrent/atomic/AtomicLong;

    goto :goto_21

    :cond_1f
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->EVENT_APPENDED:Ljava/util/concurrent/atomic/AtomicLong;

    :goto_21
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    .line 79
    return-void
.end method
