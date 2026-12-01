.class public final Lcom/hozonauto/multiwindow/collection/SteeringProbe;
.super Ljava/lang/Object;
.source "SteeringProbe.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;,
        Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;,
        Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;,
        Lcom/hozonauto/multiwindow/collection/SteeringProbe$Emission;
    }
.end annotation


# static fields
.field public static final ANGLE:I = 0x2160087b

.field public static final HAZARD:I = 0x21400590

.field private static final IDS:[I

.field private static final LOCK:Ljava/lang/Object;

.field private static final MAX_BYTES:I = 0x4000

.field private static final MAX_EVENTS:I = 0x10

.field private static final MAX_Q:I = 0x40

.field private static final MIN_EMIT_MS:J = 0x3e8L

.field private static final PERIOD_MS:J = 0x7530L

.field private static final PROPS:[Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;

.field private static final Q:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;",
            ">;"
        }
    .end annotation
.end field

.field private static final RECONCILE:Ljava/lang/Runnable;

.field private static final RETRY:Ljava/lang/Runnable;

.field private static final TICK:Ljava/lang/Runnable;

.field public static final TURN:I = 0x2140087d

.field private static final WAKE:Ljava/lang/Runnable;

.field private static active:Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;

.field private static app:Landroid/content/Context;

.field private static attemptSequence:J

.field private static attempted:J

.field private static callbackErrors:J

.field private static cleanupFailures:J

.field private static connected:Z

.field private static control:J

.field private static discarded:J

.field private static dropped:J

.field private static enabled:Z

.field private static epoch:J

.field private static generation:J

.field private static handler:Landroid/os/Handler;

.field private static healthAcknowledged:J

.field private static healthVersion:J

.field private static lastError:Ljava/lang/String;

.field private static lifecycleFailures:J

.field private static nextEmissionAt:J

.field private static received:J

.field private static rejectedEvents:J

.field private static retryQueued:Z

.field private static sequence:J

.field private static staleCallbacks:J

.field private static state:Ljava/lang/String;

.field private static thread:Landroid/os/HandlerThread;

.field private static wake:Ljava/lang/Runnable;

.field private static wakeQueued:Z

.field private static writeFailures:J

.field private static writeRetryAt:J

.field private static written:J


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 21
    const v0, 0x2140087d

    const v1, 0x21400590

    const v2, 0x2160087b

    filled-new-array {v0, v1, v2}, [I

    move-result-object v3

    sput-object v3, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->IDS:[I

    .line 25
    new-instance v3, Ljava/lang/Object;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    sput-object v3, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->LOCK:Ljava/lang/Object;

    .line 26
    new-instance v3, Ljava/util/ArrayDeque;

    invoke-direct {v3}, Ljava/util/ArrayDeque;-><init>()V

    sput-object v3, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->Q:Ljava/util/ArrayDeque;

    .line 27
    const/4 v3, 0x3

    new-array v3, v3, [Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;

    new-instance v4, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;

    invoke-direct {v4, v0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;-><init>(I)V

    const/4 v0, 0x0

    aput-object v4, v3, v0

    new-instance v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;

    invoke-direct {v0, v1}, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;-><init>(I)V

    const/4 v1, 0x1

    aput-object v0, v3, v1

    new-instance v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;

    invoke-direct {v0, v2}, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;-><init>(I)V

    const/4 v1, 0x2

    aput-object v0, v3, v1

    sput-object v3, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->PROPS:[Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;

    .line 38
    const-string v0, "disabled"

    sput-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->state:Ljava/lang/String;

    const-string v0, "none"

    sput-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->lastError:Ljava/lang/String;

    .line 122
    new-instance v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$1;

    invoke-direct {v0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe$1;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->RECONCILE:Ljava/lang/Runnable;

    .line 123
    new-instance v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$2;

    invoke-direct {v0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe$2;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->RETRY:Ljava/lang/Runnable;

    .line 124
    new-instance v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$3;

    invoke-direct {v0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe$3;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->TICK:Ljava/lang/Runnable;

    .line 131
    new-instance v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$4;

    invoke-direct {v0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe$4;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->WAKE:Ljava/lang/Runnable;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 343
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static accept(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;Landroid/car/hardware/CarPropertyValue;)V
    .registers 12

    .line 270
    const-wide/16 v1, 0x1

    :try_start_2
    sget-object v3, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->LOCK:Ljava/lang/Object;

    monitor-enter v3
    :try_end_5
    .catchall {:try_start_2 .. :try_end_5} :catchall_6e

    .line 271
    :try_start_5
    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->liveLocked(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;)Z

    move-result v0

    if-eqz v0, :cond_63

    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->connected:Z

    if-nez v0, :cond_10

    goto :goto_63

    .line 272
    :cond_10
    if-nez p1, :cond_14

    const/4 v0, -0x1

    goto :goto_1c

    :cond_14
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v0

    invoke-static {v0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->index(I)I

    move-result v0

    .line 273
    :goto_1c
    if-ltz v0, :cond_5c

    iget-object p0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->registered:[Z

    aget-boolean p0, p0, v0

    if-nez p0, :cond_25

    goto :goto_5c

    .line 274
    :cond_25
    new-instance v4, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;

    sget-wide v5, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->sequence:J

    add-long v6, v5, v1

    sput-wide v6, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->sequence:J

    sget-wide v8, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->epoch:J

    move-object v5, p1

    invoke-direct/range {v4 .. v9}, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;-><init>(Landroid/car/hardware/CarPropertyValue;JJ)V

    .line 275
    sget-object p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->Q:Ljava/util/ArrayDeque;

    invoke-virtual {p0}, Ljava/util/ArrayDeque;->size()I

    move-result p0

    const/16 p1, 0x40

    if-lt p0, p1, :cond_47

    sget-object p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->Q:Ljava/util/ArrayDeque;

    invoke-virtual {p0}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    sget-wide p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->dropped:J

    add-long/2addr p0, v1

    sput-wide p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->dropped:J

    .line 276
    :cond_47
    sget-object p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->Q:Ljava/util/ArrayDeque;

    invoke-virtual {p0, v4}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    sget-wide p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->received:J

    add-long/2addr p0, v1

    sput-wide p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->received:J

    sget-object p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->PROPS:[Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;

    aget-object p0, p0, v0

    iget-wide v4, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->events:J

    add-long/2addr v4, v1

    iput-wide v4, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->events:J

    .line 277
    monitor-exit v3

    goto :goto_7f

    .line 273
    :cond_5c
    :goto_5c
    sget-wide p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->rejectedEvents:J

    add-long/2addr p0, v1

    sput-wide p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->rejectedEvents:J

    monitor-exit v3

    return-void

    .line 271
    :cond_63
    :goto_63
    sget-wide p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->staleCallbacks:J

    add-long/2addr p0, v1

    sput-wide p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->staleCallbacks:J

    monitor-exit v3

    return-void

    .line 277
    :catchall_6a
    move-exception v0

    move-object p0, v0

    monitor-exit v3
    :try_end_6d
    .catchall {:try_start_5 .. :try_end_6d} :catchall_6a

    :try_start_6d
    throw p0
    :try_end_6e
    .catchall {:try_start_6d .. :try_end_6e} :catchall_6e

    .line 278
    :catchall_6e
    move-exception v0

    move-object p0, v0

    sget-object p1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->LOCK:Ljava/lang/Object;

    monitor-enter p1

    :try_start_73
    sget-wide v3, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->rejectedEvents:J

    add-long/2addr v3, v1

    sput-wide v3, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->rejectedEvents:J

    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->failure(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->lastError:Ljava/lang/String;

    monitor-exit p1
    :try_end_7f
    .catchall {:try_start_73 .. :try_end_7f} :catchall_84

    :goto_7f
    nop

    .line 279
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->requestWake()V

    .line 280
    return-void

    .line 278
    :catchall_84
    move-exception v0

    move-object p0, v0

    :try_start_86
    monitor-exit p1
    :try_end_87
    .catchall {:try_start_86 .. :try_end_87} :catchall_84

    throw p0
.end method

.method static synthetic access$000(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;)V
    .registers 1

    .line 19
    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->handleLife(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;)V

    return-void
.end method

.method static synthetic access$100(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;Ljava/lang/String;)V
    .registers 2

    .line 19
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->lose(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1000()Z
    .registers 1

    .line 19
    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->retryQueued:Z

    return v0
.end method

.method static synthetic access$1002(Z)Z
    .registers 1

    .line 19
    sput-boolean p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->retryQueued:Z

    return p0
.end method

.method static synthetic access$1100()Z
    .registers 1

    .line 19
    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->enabled:Z

    return v0
.end method

.method static synthetic access$1208()J
    .registers 4

    .line 19
    sget-wide v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->healthVersion:J

    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    sput-wide v2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->healthVersion:J

    return-wide v0
.end method

.method static synthetic access$1300()Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;
    .registers 1

    .line 19
    sget-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->active:Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;

    return-object v0
.end method

.method static synthetic access$1400()Z
    .registers 1

    .line 19
    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->connected:Z

    return v0
.end method

.method static synthetic access$1500(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;)V
    .registers 1

    .line 19
    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->configure(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;)V

    return-void
.end method

.method static synthetic access$1600()V
    .registers 0

    .line 19
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->requestWake()V

    return-void
.end method

.method static synthetic access$1700()Landroid/os/Handler;
    .registers 1

    .line 19
    sget-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->handler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$1800()J
    .registers 2

    .line 19
    sget-wide v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->writeRetryAt:J

    return-wide v0
.end method

.method static synthetic access$1900()J
    .registers 2

    .line 19
    sget-wide v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->nextEmissionAt:J

    return-wide v0
.end method

.method static synthetic access$200()Ljava/lang/Object;
    .registers 1

    .line 19
    sget-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$2002(Z)Z
    .registers 1

    .line 19
    sput-boolean p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->wakeQueued:Z

    return p0
.end method

.method static synthetic access$2100()Ljava/lang/Runnable;
    .registers 1

    .line 19
    sget-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->wake:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic access$300(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;)Z
    .registers 1

    .line 19
    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->liveLocked(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$408()J
    .registers 4

    .line 19
    sget-wide v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->staleCallbacks:J

    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    sput-wide v2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->staleCallbacks:J

    return-wide v0
.end method

.method static synthetic access$500(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;)V
    .registers 1

    .line 19
    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->postLife(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;)V

    return-void
.end method

.method static synthetic access$600(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;Landroid/car/hardware/CarPropertyValue;)V
    .registers 2

    .line 19
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->accept(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;Landroid/car/hardware/CarPropertyValue;)V

    return-void
.end method

.method static synthetic access$700(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;III)V
    .registers 4

    .line 19
    invoke-static {p0, p1, p2, p3}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->propertyError(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;III)V

    return-void
.end method

.method static synthetic access$800(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 19
    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->bounded(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$900()V
    .registers 0

    .line 19
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->reconcile()V

    return-void
.end method

.method private static bounded(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 92
    if-nez p0, :cond_5

    const-string p0, "null"

    goto :goto_14

    :cond_5
    const/16 v0, 0x80

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :goto_14
    return-object p0
.end method

.method public static collection(Landroid/content/Context;ZJ)V
    .registers 11

    .line 101
    nop

    .line 102
    const-wide/16 v0, 0x1

    const/4 v2, 0x0

    if-eqz p0, :cond_1f

    :try_start_6
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2
    :try_end_a
    .catchall {:try_start_6 .. :try_end_a} :catchall_b

    goto :goto_1f

    :catchall_b
    move-exception p0

    sget-object v3, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->LOCK:Ljava/lang/Object;

    monitor-enter v3

    :try_start_f
    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->failure(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->lastError:Ljava/lang/String;

    sget-wide v4, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->lifecycleFailures:J

    add-long/2addr v4, v0

    sput-wide v4, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->lifecycleFailures:J

    monitor-exit v3

    goto :goto_1f

    :catchall_1c
    move-exception p0

    monitor-exit v3
    :try_end_1e
    .catchall {:try_start_f .. :try_end_1e} :catchall_1c

    throw p0

    .line 103
    :cond_1f
    :goto_1f
    nop

    .line 104
    sget-object p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->LOCK:Ljava/lang/Object;

    monitor-enter p0

    .line 105
    if-eqz v2, :cond_27

    :try_start_25
    sput-object v2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->app:Landroid/content/Context;

    .line 106
    :cond_27
    sget-boolean v2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->enabled:Z

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ne v2, p1, :cond_36

    sget-wide v5, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->generation:J

    cmp-long v2, v5, p2

    if-eqz v2, :cond_34

    goto :goto_36

    :cond_34
    move v2, v4

    goto :goto_37

    :cond_36
    :goto_36
    move v2, v3

    .line 107
    :goto_37
    if-eqz v2, :cond_76

    sput-boolean p1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->enabled:Z

    sput-wide p2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->generation:J

    sget-wide p2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->control:J

    add-long/2addr p2, v0

    sput-wide p2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->control:J

    sget-wide p2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->discarded:J

    sget-object v5, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->Q:Ljava/util/ArrayDeque;

    invoke-virtual {v5}, Ljava/util/ArrayDeque;->size()I

    move-result v5

    int-to-long v5, v5

    add-long/2addr p2, v5

    sput-wide p2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->discarded:J

    sget-object p2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->Q:Ljava/util/ArrayDeque;

    invoke-virtual {p2}, Ljava/util/ArrayDeque;->clear()V

    sput-boolean v4, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->connected:Z

    sget-wide p2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->healthVersion:J

    add-long/2addr p2, v0

    sput-wide p2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->healthVersion:J

    const-wide/16 p2, 0x0

    sput-wide p2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->writeRetryAt:J

    sput-wide p2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->nextEmissionAt:J

    if-eqz p1, :cond_65

    const-string p2, "starting"

    goto :goto_67

    :cond_65
    const-string p2, "disabled"

    :goto_67
    sput-object p2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->state:Ljava/lang/String;

    sget-object p2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->handler:Landroid/os/Handler;

    if-eqz p2, :cond_74

    sget-object p2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->handler:Landroid/os/Handler;

    sget-object p3, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->WAKE:Ljava/lang/Runnable;

    invoke-virtual {p2, p3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_74
    sput-boolean v4, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->wakeQueued:Z
    :try_end_76
    .catchall {:try_start_25 .. :try_end_76} :catchall_b8

    .line 108
    :cond_76
    if-eqz p1, :cond_9a

    .line 109
    :try_start_78
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->ensureThreadLocked()V

    if-nez v2, :cond_87

    sget-object p1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->active:Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;

    if-nez p1, :cond_86

    sget-boolean p1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->retryQueued:Z
    :try_end_83
    .catchall {:try_start_78 .. :try_end_83} :catchall_89

    if-nez p1, :cond_86

    goto :goto_87

    :cond_86
    move v3, v4

    .line 110
    :cond_87
    :goto_87
    move v4, v3

    goto :goto_a3

    :catchall_89
    move-exception p1

    :try_start_8a
    const-string p2, "owner_start_failed"

    sput-object p2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->state:Ljava/lang/String;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->failure(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->lastError:Ljava/lang/String;

    sget-wide p1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->lifecycleFailures:J

    add-long/2addr p1, v0

    sput-wide p1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->lifecycleFailures:J

    goto :goto_a3

    .line 111
    :cond_9a
    sget-object p1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->handler:Landroid/os/Handler;

    if-eqz p1, :cond_a1

    if-eqz v2, :cond_a1

    goto :goto_a2

    :cond_a1
    move v3, v4

    :goto_a2
    move v4, v3

    .line 112
    :goto_a3
    monitor-exit p0
    :try_end_a4
    .catchall {:try_start_8a .. :try_end_a4} :catchall_b8

    .line 113
    if-eqz v4, :cond_b4

    sget-object p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->handler:Landroid/os/Handler;

    sget-object p1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->RECONCILE:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->handler:Landroid/os/Handler;

    sget-object p1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->RECONCILE:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 114
    :cond_b4
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->requestWake()V

    .line 115
    return-void

    .line 112
    :catchall_b8
    move-exception p1

    :try_start_b9
    monitor-exit p0
    :try_end_ba
    .catchall {:try_start_b9 .. :try_end_ba} :catchall_b8

    throw p1
.end method

.method private static configure(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;)V
    .registers 13

    .line 220
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    sget-object v2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->IDS:[I

    array-length v2, v2

    if-ge v1, v2, :cond_147

    .line 221
    sget-object v2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->LOCK:Ljava/lang/Object;

    monitor-enter v2

    :try_start_a
    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->liveLocked(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;)Z

    move-result v3

    if-eqz v3, :cond_142

    sget-boolean v3, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->connected:Z

    if-nez v3, :cond_16

    goto/16 :goto_142

    :cond_16
    iget-object v3, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->registered:[Z

    aget-boolean v3, v3, v1

    if-eqz v3, :cond_1f

    monitor-exit v2

    goto/16 :goto_13b

    :cond_1f
    monitor-exit v2
    :try_end_20
    .catchall {:try_start_a .. :try_end_20} :catchall_144

    .line 222
    const-string v2, "unknown"

    .line 224
    const-wide/16 v3, 0x1

    :try_start_24
    iget-object v5, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->manager:Landroid/car/hardware/property/CarPropertyManager;

    sget-object v6, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->IDS:[I

    aget v6, v6, v1

    invoke-virtual {v5, v6}, Landroid/car/hardware/property/CarPropertyManager;->getCarPropertyConfig(I)Landroid/car/hardware/CarPropertyConfig;

    move-result-object v5

    sget-object v6, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->IDS:[I

    aget v6, v6, v1

    invoke-static {v5, v6}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->validConfig(Landroid/car/hardware/CarPropertyConfig;I)Z

    move-result v6

    .line 225
    if-eqz v5, :cond_56

    invoke-virtual {v5}, Landroid/car/hardware/CarPropertyConfig;->getAccess()I

    move-result v2

    invoke-virtual {v5}, Landroid/car/hardware/CarPropertyConfig;->getChangeMode()I

    move-result v7

    invoke-virtual {v5}, Landroid/car/hardware/CarPropertyConfig;->getAreaCount()I

    move-result v8

    invoke-virtual {v5}, Landroid/car/hardware/CarPropertyConfig;->getPropertyType()Ljava/lang/Class;

    move-result-object v5

    if-nez v5, :cond_4d

    const-string v5, "null"

    goto :goto_51

    :cond_4d
    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    :goto_51
    invoke-static {v5}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->bounded(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5
    :try_end_55
    .catchall {:try_start_24 .. :try_end_55} :catchall_10f

    goto :goto_5b

    :cond_56
    const/4 v5, -0x1

    move v7, v5

    move v8, v7

    move-object v5, v2

    move v2, v8

    .line 227
    :goto_5b
    nop

    .line 228
    sget-object v9, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->LOCK:Ljava/lang/Object;

    monitor-enter v9

    .line 229
    :try_start_5f
    sget-object v10, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->PROPS:[Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;

    aget-object v10, v10, v1

    if-eqz v6, :cond_68

    const-string v11, "accepted"

    goto :goto_6a

    :cond_68
    const-string v11, "rejected"

    :goto_6a
    iput-object v11, v10, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->config:Ljava/lang/String;

    .line 230
    iput v2, v10, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->access:I

    iput v7, v10, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->mode:I

    iput v8, v10, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->areaCount:I

    iput-object v5, v10, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->type:Ljava/lang/String;

    .line 231
    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->liveLocked(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;)Z

    move-result v2

    if-nez v2, :cond_7c

    monitor-exit v9

    return-void

    .line 232
    :cond_7c
    if-nez v6, :cond_8a

    iget-wide v5, v10, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->configRejections:J

    add-long/2addr v5, v3

    iput-wide v5, v10, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->configRejections:J

    const-string v2, "config_rejected"

    iput-object v2, v10, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->lastFailure:Ljava/lang/String;

    monitor-exit v9

    goto/16 :goto_13b

    .line 233
    :cond_8a
    iget-object v2, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->touched:[Z

    const/4 v5, 0x1

    aput-boolean v5, v2, v1

    iget-wide v5, v10, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->attempts:J

    add-long/2addr v5, v3

    iput-wide v5, v10, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->attempts:J

    sget-wide v5, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->attempted:J

    add-long/2addr v5, v3

    sput-wide v5, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->attempted:J

    const-string v2, "attempting"

    iput-object v2, v10, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->registration:Ljava/lang/String;

    .line 234
    monitor-exit v9
    :try_end_9e
    .catchall {:try_start_5f .. :try_end_9e} :catchall_10c

    .line 235
    const-string v2, "none"

    .line 236
    :try_start_a0
    iget-object v5, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->manager:Landroid/car/hardware/property/CarPropertyManager;

    sget-object v6, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->IDS:[I

    aget v6, v6, v1

    const/4 v7, 0x0

    invoke-virtual {v5, p0, v6, v7}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    move-result v5
    :try_end_ab
    .catchall {:try_start_a0 .. :try_end_ab} :catchall_ac

    goto :goto_b2

    :catchall_ac
    move-exception v2

    invoke-static {v2}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->failure(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v2

    move v5, v0

    .line 237
    :goto_b2
    sget-object v6, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->LOCK:Ljava/lang/Object;

    monitor-enter v6

    :try_start_b5
    iget-object v7, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->registered:[Z

    aput-boolean v5, v7, v1

    sget-object v7, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->PROPS:[Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;

    aget-object v7, v7, v1

    if-eqz v5, :cond_c2

    const-string v8, "registered"

    goto :goto_cf

    :cond_c2
    const-string v8, "none"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_cd

    const-string v8, "returned_false"

    goto :goto_cf

    :cond_cd
    const-string v8, "exception"

    :goto_cf
    iput-object v8, v7, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->registration:Ljava/lang/String;

    sget-object v7, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->PROPS:[Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;

    aget-object v7, v7, v1

    iput-object v2, v7, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->error:Ljava/lang/String;

    if-nez v5, :cond_fa

    sget-object v7, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->PROPS:[Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;

    aget-object v7, v7, v1

    iget-wide v8, v7, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->registrationFailures:J

    add-long/2addr v8, v3

    iput-wide v8, v7, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->registrationFailures:J

    sget-object v3, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->PROPS:[Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;

    aget-object v3, v3, v1

    const-string v4, "none"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_f0

    const-string v2, "returned_false"

    :cond_f0
    iput-object v2, v3, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->lastFailure:Ljava/lang/String;

    sget-object v2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->PROPS:[Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;

    aget-object v2, v2, v1

    iget-object v2, v2, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->lastFailure:Ljava/lang/String;

    sput-object v2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->lastError:Ljava/lang/String;

    :cond_fa
    monitor-exit v6
    :try_end_fb
    .catchall {:try_start_b5 .. :try_end_fb} :catchall_109

    .line 238
    if-nez v5, :cond_13b

    .line 239
    invoke-static {p0, v1}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->unregister(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;I)Z

    move-result v2

    .line 240
    if-nez v2, :cond_13b

    const-string v0, "registration_cleanup_failed"

    invoke-static {p0, v0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->lose(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;Ljava/lang/String;)V

    return-void

    .line 237
    :catchall_109
    move-exception p0

    :try_start_10a
    monitor-exit v6
    :try_end_10b
    .catchall {:try_start_10a .. :try_end_10b} :catchall_109

    throw p0

    .line 234
    :catchall_10c
    move-exception p0

    :try_start_10d
    monitor-exit v9
    :try_end_10e
    .catchall {:try_start_10d .. :try_end_10e} :catchall_10c

    throw p0

    .line 227
    :catchall_10f
    move-exception v2

    sget-object v5, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->LOCK:Ljava/lang/Object;

    monitor-enter v5

    :try_start_113
    sget-object v6, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->PROPS:[Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;

    aget-object v6, v6, v1

    const-string v7, "exception"

    iput-object v7, v6, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->config:Ljava/lang/String;

    sget-object v6, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->PROPS:[Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;

    aget-object v6, v6, v1

    invoke-static {v2}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->failure(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->error:Ljava/lang/String;

    sget-object v6, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->PROPS:[Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;

    aget-object v6, v6, v1

    invoke-static {v2}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->failure(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->lastFailure:Ljava/lang/String;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->failure(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->lastError:Ljava/lang/String;

    sget-wide v6, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->lifecycleFailures:J

    add-long/2addr v6, v3

    sput-wide v6, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->lifecycleFailures:J

    monitor-exit v5

    .line 220
    :cond_13b
    :goto_13b
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_2

    .line 227
    :catchall_13f
    move-exception p0

    monitor-exit v5
    :try_end_141
    .catchall {:try_start_113 .. :try_end_141} :catchall_13f

    throw p0

    .line 221
    :cond_142
    :goto_142
    :try_start_142
    monitor-exit v2

    return-void

    :catchall_144
    move-exception p0

    monitor-exit v2
    :try_end_146
    .catchall {:try_start_142 .. :try_end_146} :catchall_144

    throw p0

    .line 243
    :cond_147
    sget-object v1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 244
    :try_start_14a
    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->liveLocked(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;)Z

    move-result v2

    if-eqz v2, :cond_16e

    .line 245
    iget-object p0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->registered:[Z

    array-length v2, p0

    move v3, v0

    :goto_154
    if-ge v0, v2, :cond_15f

    aget-boolean v4, p0, v0

    if-eqz v4, :cond_15c

    add-int/lit8 v3, v3, 0x1

    :cond_15c
    add-int/lit8 v0, v0, 0x1

    goto :goto_154

    .line 246
    :cond_15f
    const/4 p0, 0x3

    if-ne v3, p0, :cond_165

    const-string p0, "subscribed"

    goto :goto_16c

    :cond_165
    if-lez v3, :cond_16a

    const-string p0, "partially_subscribed"

    goto :goto_16c

    :cond_16a
    const-string p0, "subscription_unavailable"

    :goto_16c
    sput-object p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->state:Ljava/lang/String;

    .line 248
    :cond_16e
    monitor-exit v1
    :try_end_16f
    .catchall {:try_start_14a .. :try_end_16f} :catchall_173

    .line 249
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->requestWake()V

    .line 250
    return-void

    .line 248
    :catchall_173
    move-exception p0

    :try_start_174
    monitor-exit v1
    :try_end_175
    .catchall {:try_start_174 .. :try_end_175} :catchall_173

    throw p0
.end method

.method public static currentEmission(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Emission;)Z
    .registers 6

    .line 329
    sget-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    if-eqz p0, :cond_25

    :try_start_5
    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->enabled:Z

    if-eqz v1, :cond_25

    iget-wide v1, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Emission;->gen:J

    sget-wide v3, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->generation:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_25

    iget-wide v1, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Emission;->ep:J

    sget-wide v3, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->epoch:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_25

    iget-wide v1, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Emission;->revision:J

    sget-wide v3, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->control:J

    cmp-long p0, v1, v3

    if-nez p0, :cond_25

    const/4 p0, 0x1

    goto :goto_26

    :catchall_23
    move-exception p0

    goto :goto_28

    :cond_25
    const/4 p0, 0x0

    :goto_26
    monitor-exit v0

    return p0

    :goto_28
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_5 .. :try_end_29} :catchall_23

    throw p0
.end method

.method private static dispose(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;)V
    .registers 7

    .line 261
    if-nez p0, :cond_3

    return-void

    .line 262
    :cond_3
    sget-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    :try_start_7
    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->retired:Z

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_7 .. :try_end_a} :catchall_54

    .line 263
    sget-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->life:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 264
    iget-object v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->manager:Landroid/car/hardware/property/CarPropertyManager;

    if-eqz v0, :cond_2e

    const/4 v0, 0x0

    :goto_1d
    sget-object v1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->IDS:[I

    array-length v1, v1

    if-ge v0, v1, :cond_2e

    iget-object v1, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->touched:[Z

    aget-boolean v1, v1, v0

    if-eqz v1, :cond_2b

    invoke-static {p0, v0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->unregister(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;I)Z

    :cond_2b
    add-int/lit8 v0, v0, 0x1

    goto :goto_1d

    .line 265
    :cond_2e
    iget-object v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->car:Landroid/car/Car;

    if-eqz v0, :cond_4e

    :try_start_32
    iget-object v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->car:Landroid/car/Car;

    invoke-virtual {v0}, Landroid/car/Car;->disconnect()V
    :try_end_37
    .catchall {:try_start_32 .. :try_end_37} :catchall_38

    goto :goto_4e

    :catchall_38
    move-exception v0

    sget-object v1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3c
    sget-wide v2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->cleanupFailures:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    sput-wide v2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->cleanupFailures:J

    invoke-static {v0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->failure(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->lastError:Ljava/lang/String;

    monitor-exit v1

    goto :goto_4e

    :catchall_4b
    move-exception p0

    monitor-exit v1
    :try_end_4d
    .catchall {:try_start_3c .. :try_end_4d} :catchall_4b

    throw p0

    .line 266
    :cond_4e
    :goto_4e
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->manager:Landroid/car/hardware/property/CarPropertyManager;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->car:Landroid/car/Car;

    .line 267
    return-void

    .line 262
    :catchall_54
    move-exception p0

    :try_start_55
    monitor-exit v0
    :try_end_56
    .catchall {:try_start_55 .. :try_end_56} :catchall_54

    throw p0
.end method

.method private static ensureThreadLocked()V
    .registers 4

    .line 118
    sget-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->thread:Landroid/os/HandlerThread;

    if-eqz v0, :cond_d

    sget-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    .line 119
    :cond_d
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "SteeringPropertyProbe"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->thread:Landroid/os/HandlerThread;

    sget-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    new-instance v0, Landroid/os/Handler;

    sget-object v1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->handler:Landroid/os/Handler;

    .line 120
    sget-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->handler:Landroid/os/Handler;

    sget-object v1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->TICK:Ljava/lang/Runnable;

    const-wide/16 v2, 0x7530

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 121
    return-void
.end method

.method private static eventJson(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;J)Lorg/json/JSONObject;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 322
    iget-object v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->raw:Ljava/lang/Object;

    instance-of v0, v0, Ljava/lang/Float;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_27

    iget-object v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->raw:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_25

    iget-object v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->raw:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v0

    if-nez v0, :cond_25

    goto :goto_27

    :cond_25
    move v0, v1

    goto :goto_28

    :cond_27
    :goto_27
    move v0, v2

    .line 323
    :goto_28
    iget v3, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->id:I

    const v4, 0x2160087b

    if-ne v3, v4, :cond_34

    iget-object v3, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->raw:Ljava/lang/Object;

    instance-of v3, v3, Ljava/lang/Float;

    goto :goto_38

    :cond_34
    iget-object v3, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->raw:Ljava/lang/Object;

    instance-of v3, v3, Ljava/lang/Integer;

    .line 324
    :goto_38
    iget v4, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->status:I

    if-nez v4, :cond_45

    iget v4, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->area:I

    if-nez v4, :cond_45

    if-eqz v3, :cond_45

    if-eqz v0, :cond_45

    move v1, v2

    .line 325
    :cond_45
    nop

    .line 326
    const-string v3, "unknown"

    if-eqz v1, :cond_98

    iget v4, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->id:I

    const v5, 0x2140087d

    const-string v6, "right"

    const-string v7, "left"

    const-string v8, "off"

    if-ne v4, v5, :cond_6d

    iget-object v4, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->raw:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-nez v4, :cond_63

    move-object v6, v8

    goto :goto_99

    :cond_63
    if-ne v4, v2, :cond_67

    :goto_65
    move-object v6, v7

    goto :goto_99

    :cond_67
    const/4 v2, 0x2

    if-ne v4, v2, :cond_6b

    goto :goto_99

    :cond_6b
    move-object v6, v3

    goto :goto_99

    :cond_6d
    iget v4, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->id:I

    const v5, 0x21400590

    if-ne v4, v5, :cond_82

    iget-object v4, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->raw:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ne v4, v2, :cond_80

    const-string v8, "on"

    :cond_80
    move-object v6, v8

    goto :goto_99

    :cond_82
    iget-object v2, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->raw:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    const/4 v4, 0x0

    cmpl-float v5, v2, v4

    if-lez v5, :cond_90

    goto :goto_65

    :cond_90
    cmpg-float v2, v2, v4

    if-gez v2, :cond_95

    goto :goto_99

    :cond_95
    const-string v6, "center"

    goto :goto_99

    :cond_98
    move-object v6, v3

    .line 327
    :goto_99
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "event_seq"

    iget-wide v7, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->seq:J

    invoke-virtual {v2, v4, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v2

    const-string v4, "connection_epoch"

    iget-wide v7, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->connection:J

    invoke-virtual {v2, v4, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v2

    const-string v4, "property_id"

    iget v5, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->id:I

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v4, "area"

    iget v5, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->area:I

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v4, "status"

    iget v5, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->status:I

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v4, "raw_type"

    iget-object v5, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->type:Ljava/lang/String;

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    iget-object v4, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->raw:Ljava/lang/Object;

    if-eqz v4, :cond_d8

    if-nez v0, :cond_d5

    goto :goto_d8

    :cond_d5
    iget-object v4, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->raw:Ljava/lang/Object;

    goto :goto_da

    :cond_d8
    :goto_d8
    sget-object v4, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    :goto_da
    const-string v5, "raw_value"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    iget-object v4, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->raw:Ljava/lang/Object;

    if-nez v4, :cond_e7

    const-string v0, "unsupported_object_omitted"

    goto :goto_ee

    :cond_e7
    if-nez v0, :cond_ec

    const-string v0, "nonfinite_float_bits"

    goto :goto_ee

    :cond_ec
    const-string v0, "full_scalar"

    :goto_ee
    const-string v4, "raw_value_encoding"

    invoke-virtual {v2, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    iget-object v2, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->raw:Ljava/lang/Object;

    instance-of v2, v2, Ljava/lang/Float;

    if-eqz v2, :cond_10b

    iget-object v2, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->raw:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_10d

    :cond_10b
    sget-object v2, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    :goto_10d
    const-string v4, "float_bits"

    invoke-virtual {v0, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v2, "source_timestamp_raw"

    iget-wide v4, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->source:J

    invoke-virtual {v0, v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    const-string v2, "received_elapsed_ms"

    iget-wide v4, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->elapsed:J

    invoke-virtual {v0, v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    const-string v2, "received_wall_ms"

    iget-wide v4, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->wall:J

    invoke-virtual {v0, v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    iget-wide v4, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->elapsed:J

    sub-long/2addr p1, v4

    const-string p0, "age_ms"

    invoke-virtual {v0, p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object p0

    const-string p1, "acquisition"

    const-string p2, "registerCallback_on_change"

    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    const-string p1, "usable"

    invoke-virtual {p0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p0

    const-string p1, "semantic"

    invoke-virtual {p0, p1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    const-string p1, "unit"

    invoke-virtual {p0, p1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method private static failure(Ljava/lang/Throwable;)Ljava/lang/String;
    .registers 1

    .line 93
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->bounded(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static handleLife(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;)V
    .registers 9

    .line 196
    sget-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_4
    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->lifeQueued:Z

    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->liveLocked(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_13

    iget-boolean v2, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->readyReceived:Z

    if-eqz v2, :cond_13

    move v2, v3

    goto :goto_14

    :cond_13
    move v2, v1

    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_4 .. :try_end_15} :catchall_c0

    .line 197
    if-nez v2, :cond_65

    .line 199
    sget-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_1a
    sget-object v2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->active:Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;

    if-ne v2, p0, :cond_33

    sget-boolean v2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->enabled:Z

    if-eqz v2, :cond_33

    iget-wide v4, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->revision:J

    sget-wide v6, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->control:J

    cmp-long v2, v4, v6

    if-nez v2, :cond_33

    iget-wide v4, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->gen:J

    sget-wide v6, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->generation:J

    cmp-long v2, v4, v6

    if-nez v2, :cond_33

    move v1, v3

    :cond_33
    sget-object v2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->active:Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;

    if-ne v2, p0, :cond_3a

    const/4 v2, 0x0

    sput-object v2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->active:Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;

    :cond_3a
    monitor-exit v0
    :try_end_3b
    .catchall {:try_start_1a .. :try_end_3b} :catchall_62

    .line 200
    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->dispose(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;)V

    .line 201
    sget-object v2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->LOCK:Ljava/lang/Object;

    monitor-enter v2

    if-eqz v1, :cond_5a

    :try_start_43
    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->enabled:Z

    if-eqz v0, :cond_5a

    iget-wide v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->revision:J

    sget-wide v3, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->control:J

    cmp-long v0, v0, v3

    if-nez v0, :cond_5a

    iget-wide v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->gen:J

    sget-wide v3, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->generation:J

    cmp-long p0, v0, v3

    if-nez p0, :cond_5a

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->scheduleRetryLocked()V

    :cond_5a
    monitor-exit v2
    :try_end_5b
    .catchall {:try_start_43 .. :try_end_5b} :catchall_5f

    .line 202
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->requestWake()V

    return-void

    .line 201
    :catchall_5f
    move-exception p0

    :try_start_60
    monitor-exit v2
    :try_end_61
    .catchall {:try_start_60 .. :try_end_61} :catchall_5f

    throw p0

    .line 199
    :catchall_62
    move-exception p0

    :try_start_63
    monitor-exit v0
    :try_end_64
    .catchall {:try_start_63 .. :try_end_64} :catchall_62

    throw p0

    .line 204
    :cond_65
    sget-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 205
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->configured:Z

    if-eqz v0, :cond_71

    return-void

    .line 207
    :cond_71
    :try_start_71
    iget-object v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->car:Landroid/car/Car;

    const-string v1, "property"

    invoke-virtual {v0, v1}, Landroid/car/Car;->getCarManager(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/hardware/property/CarPropertyManager;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->manager:Landroid/car/hardware/property/CarPropertyManager;

    .line 208
    iget-object v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->manager:Landroid/car/hardware/property/CarPropertyManager;

    if-eqz v0, :cond_9a

    .line 209
    sget-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->LOCK:Ljava/lang/Object;

    monitor-enter v0
    :try_end_84
    .catchall {:try_start_71 .. :try_end_84} :catchall_a2

    :try_start_84
    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->liveLocked(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;)Z

    move-result v1

    if-eqz v1, :cond_90

    sput-boolean v3, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->connected:Z

    const-string v1, "configuring"

    sput-object v1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->state:Ljava/lang/String;

    :cond_90
    monitor-exit v0
    :try_end_91
    .catchall {:try_start_84 .. :try_end_91} :catchall_97

    .line 210
    :try_start_91
    iput-boolean v3, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->configured:Z

    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->configure(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;)V
    :try_end_96
    .catchall {:try_start_91 .. :try_end_96} :catchall_a2

    .line 211
    goto :goto_b9

    .line 209
    :catchall_97
    move-exception v1

    :try_start_98
    monitor-exit v0
    :try_end_99
    .catchall {:try_start_98 .. :try_end_99} :catchall_97

    :try_start_99
    throw v1

    .line 208
    :cond_9a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "manager_null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_a2
    .catchall {:try_start_99 .. :try_end_a2} :catchall_a2

    .line 211
    :catchall_a2
    move-exception v0

    sget-object v1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    :try_start_a6
    invoke-static {v0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->failure(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->lastError:Ljava/lang/String;

    sget-wide v2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->lifecycleFailures:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    sput-wide v2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->lifecycleFailures:J

    monitor-exit v1
    :try_end_b4
    .catchall {:try_start_a6 .. :try_end_b4} :catchall_bd

    const-string v0, "manager_failed"

    invoke-static {p0, v0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->lose(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;Ljava/lang/String;)V

    .line 212
    :goto_b9
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->requestWake()V

    .line 213
    return-void

    .line 211
    :catchall_bd
    move-exception p0

    :try_start_be
    monitor-exit v1
    :try_end_bf
    .catchall {:try_start_be .. :try_end_bf} :catchall_bd

    throw p0

    .line 196
    :catchall_c0
    move-exception p0

    :try_start_c1
    monitor-exit v0
    :try_end_c2
    .catchall {:try_start_c1 .. :try_end_c2} :catchall_c0

    throw p0
.end method

.method private static index(I)I
    .registers 3

    .line 91
    const/4 v0, 0x0

    :goto_1
    sget-object v1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->IDS:[I

    array-length v1, v1

    if-ge v0, v1, :cond_10

    sget-object v1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->IDS:[I

    aget v1, v1, v0

    if-ne v1, p0, :cond_d

    return v0

    :cond_d
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_10
    const/4 p0, -0x1

    return p0
.end method

.method private static liveLocked(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;)Z
    .registers 5

    .line 94
    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->enabled:Z

    if-eqz v0, :cond_1e

    sget-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->active:Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;

    if-ne v0, p0, :cond_1e

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->retired:Z

    if-nez v0, :cond_1e

    iget-wide v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->revision:J

    sget-wide v2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->control:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_1e

    iget-wide v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->gen:J

    sget-wide v2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->generation:J

    cmp-long p0, v0, v2

    if-nez p0, :cond_1e

    const/4 p0, 0x1

    goto :goto_1f

    :cond_1e
    const/4 p0, 0x0

    :goto_1f
    return p0
.end method

.method private static lose(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;Ljava/lang/String;)V
    .registers 10

    .line 185
    nop

    .line 186
    sget-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 187
    :try_start_4
    sget-object v1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->active:Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;

    const-wide/16 v2, 0x1

    if-ne v1, p0, :cond_4f

    iget-wide v4, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->revision:J

    sget-wide v6, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->control:J

    cmp-long v1, v4, v6

    if-nez v1, :cond_4f

    iget-wide v4, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->gen:J

    sget-wide v6, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->generation:J

    cmp-long v1, v4, v6

    if-nez v1, :cond_4f

    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->retired:Z

    if-eqz v1, :cond_1f

    goto :goto_4f

    .line 188
    :cond_1f
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->retired:Z

    const/4 v4, 0x0

    sput-boolean v4, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->connected:Z

    sget-wide v5, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->epoch:J

    add-long/2addr v5, v2

    sput-wide v5, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->epoch:J

    sput-object p1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->state:Ljava/lang/String;

    sget-wide v2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->discarded:J

    sget-object p1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->Q:Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->size()I

    move-result p1

    int-to-long v5, p1

    add-long/2addr v2, v5

    sput-wide v2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->discarded:J

    sget-object p1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->Q:Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->clear()V

    .line 189
    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->lifeQueued:Z

    if-nez p1, :cond_44

    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->lifeQueued:Z

    goto :goto_45

    :cond_44
    move v1, v4

    .line 190
    :goto_45
    monitor-exit v0
    :try_end_46
    .catchall {:try_start_4 .. :try_end_46} :catchall_56

    .line 191
    if-eqz v1, :cond_4b

    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->postLife(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;)V

    .line 192
    :cond_4b
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->requestWake()V

    .line 193
    return-void

    .line 187
    :cond_4f
    :goto_4f
    :try_start_4f
    sget-wide p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->staleCallbacks:J

    add-long/2addr p0, v2

    sput-wide p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->staleCallbacks:J

    monitor-exit v0

    return-void

    .line 190
    :catchall_56
    move-exception p0

    monitor-exit v0
    :try_end_58
    .catchall {:try_start_4f .. :try_end_58} :catchall_56

    throw p0
.end method

.method public static pending(J)J
    .registers 7

    .line 97
    sget-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->enabled:Z

    if-eqz v1, :cond_21

    sget-wide v1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->generation:J

    cmp-long p0, p0, v1

    if-nez p0, :cond_21

    sget-object p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->Q:Ljava/util/ArrayDeque;

    invoke-virtual {p0}, Ljava/util/ArrayDeque;->size()I

    move-result p0

    sget-wide v1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->healthVersion:J

    sget-wide v3, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->healthAcknowledged:J

    cmp-long p1, v1, v3

    if-lez p1, :cond_1d

    const/4 p1, 0x1

    goto :goto_1e

    :cond_1d
    const/4 p1, 0x0

    :goto_1e
    add-int/2addr p0, p1

    int-to-long p0, p0

    goto :goto_23

    :cond_21
    const-wide/16 p0, 0x0

    :goto_23
    monitor-exit v0

    return-wide p0

    :catchall_25
    move-exception p0

    monitor-exit v0
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_25

    throw p0
.end method

.method private static postLife(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;)V
    .registers 5

    .line 183
    sget-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->handler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->life:Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result p0

    if-nez p0, :cond_1d

    sget-object p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->LOCK:Ljava/lang/Object;

    monitor-enter p0

    :try_start_d
    const-string v0, "owner_post_failed"

    sput-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->lastError:Ljava/lang/String;

    sget-wide v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->lifecycleFailures:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    sput-wide v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->lifecycleFailures:J

    monitor-exit p0

    goto :goto_1d

    :catchall_1a
    move-exception v0

    monitor-exit p0
    :try_end_1c
    .catchall {:try_start_d .. :try_end_1c} :catchall_1a

    throw v0

    :cond_1d
    :goto_1d
    return-void
.end method

.method private static propertyError(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;III)V
    .registers 9

    .line 282
    sget-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 283
    :try_start_3
    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->liveLocked(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;)Z

    move-result p0

    const-wide/16 v1, 0x1

    if-nez p0, :cond_12

    sget-wide p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->staleCallbacks:J

    add-long/2addr p0, v1

    sput-wide p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->staleCallbacks:J

    monitor-exit v0

    return-void

    .line 284
    :cond_12
    sget-wide v3, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->callbackErrors:J

    add-long/2addr v3, v1

    sput-wide v3, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->callbackErrors:J

    invoke-static {p1}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->index(I)I

    move-result p0

    if-ltz p0, :cond_55

    sget-object p1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->PROPS:[Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;

    aget-object p1, p1, p0

    iget-wide v3, p1, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->errors:J

    add-long/2addr v3, v1

    iput-wide v3, p1, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->errors:J

    sget-object p1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->PROPS:[Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;

    aget-object p1, p1, p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "callback_error_area_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "_code_"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->error:Ljava/lang/String;

    sget-object p1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->PROPS:[Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;

    aget-object p1, p1, p0

    sget-object p2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->PROPS:[Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;

    aget-object p0, p2, p0

    iget-object p0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->error:Ljava/lang/String;

    iput-object p0, p1, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->lastFailure:Ljava/lang/String;

    .line 285
    :cond_55
    monitor-exit v0
    :try_end_56
    .catchall {:try_start_3 .. :try_end_56} :catchall_5a

    .line 286
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->requestWake()V

    .line 287
    return-void

    .line 285
    :catchall_5a
    move-exception p0

    :try_start_5b
    monitor-exit v0
    :try_end_5c
    .catchall {:try_start_5b .. :try_end_5c} :catchall_5a

    throw p0
.end method

.method private static reconcile()V
    .registers 12

    .line 158
    sget-object v1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 159
    :try_start_3
    sget-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->active:Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;

    if-eqz v0, :cond_11

    sget-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->active:Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->liveLocked(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;)Z

    move-result v0

    if-eqz v0, :cond_11

    monitor-exit v1

    return-void

    .line 160
    :cond_11
    sget-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->active:Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;

    const/4 v2, 0x0

    sput-object v2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->active:Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;

    sget-object v2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->app:Landroid/content/Context;

    sget-wide v4, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->control:J

    sget-wide v6, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->generation:J

    .line 161
    monitor-exit v1
    :try_end_1d
    .catchall {:try_start_3 .. :try_end_1d} :catchall_e9

    .line 162
    invoke-static {v0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->dispose(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;)V

    .line 163
    sget-object v3, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->LOCK:Ljava/lang/Object;

    monitor-enter v3

    .line 164
    :try_start_23
    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->enabled:Z

    if-eqz v0, :cond_e4

    sget-wide v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->control:J

    cmp-long v0, v4, v0

    if-nez v0, :cond_e4

    sget-wide v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->generation:J

    cmp-long v0, v6, v0

    if-eqz v0, :cond_35

    goto/16 :goto_e4

    .line 165
    :cond_35
    if-nez v2, :cond_40

    const-string v0, "context_missing"

    sput-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->state:Ljava/lang/String;

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->scheduleRetryLocked()V

    monitor-exit v3

    return-void

    .line 166
    :cond_40
    monitor-exit v3
    :try_end_41
    .catchall {:try_start_23 .. :try_end_41} :catchall_e6

    .line 168
    sget-object v1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 169
    :try_start_44
    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->enabled:Z

    if-eqz v0, :cond_df

    sget-wide v8, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->control:J

    cmp-long v0, v4, v8

    if-nez v0, :cond_df

    sget-wide v8, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->generation:J

    cmp-long v0, v6, v8

    if-eqz v0, :cond_56

    goto/16 :goto_df

    .line 170
    :cond_56
    new-instance v3, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;

    sget-wide v8, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->attemptSequence:J

    const-wide/16 v10, 0x1

    add-long/2addr v8, v10

    sput-wide v8, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->attemptSequence:J

    invoke-direct/range {v3 .. v9}, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;-><init>(JJJ)V

    sput-object v3, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->active:Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;

    sget-wide v4, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->epoch:J

    add-long/2addr v4, v10

    sput-wide v4, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->epoch:J

    const/4 v0, 0x0

    sput-boolean v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->connected:Z

    .line 171
    sget-wide v4, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->discarded:J

    sget-object v6, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->Q:Ljava/util/ArrayDeque;

    invoke-virtual {v6}, Ljava/util/ArrayDeque;->size()I

    move-result v6

    int-to-long v6, v6

    add-long/2addr v4, v6

    sput-wide v4, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->discarded:J

    sget-object v4, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->Q:Ljava/util/ArrayDeque;

    invoke-virtual {v4}, Ljava/util/ArrayDeque;->clear()V

    const-string v4, "connecting"

    sput-object v4, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->state:Ljava/lang/String;

    sget-object v4, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->PROPS:[Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;

    array-length v5, v4

    :goto_84
    if-ge v0, v5, :cond_8e

    aget-object v6, v4, v0

    invoke-virtual {v6}, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->reset()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_84

    .line 172
    :cond_8e
    monitor-exit v1
    :try_end_8f
    .catchall {:try_start_44 .. :try_end_8f} :catchall_e1

    .line 174
    :try_start_8f
    sget-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->handler:Landroid/os/Handler;

    invoke-static {v2, v3, v0}, Landroid/car/Car;->createCar(Landroid/content/Context;Landroid/content/ServiceConnection;Landroid/os/Handler;)Landroid/car/Car;

    move-result-object v0

    iput-object v0, v3, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->car:Landroid/car/Car;

    .line 175
    sget-object v1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->LOCK:Ljava/lang/Object;

    monitor-enter v1
    :try_end_9a
    .catchall {:try_start_8f .. :try_end_9a} :catchall_c3

    :try_start_9a
    invoke-static {v3}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->liveLocked(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;)Z

    move-result v0

    monitor-exit v1
    :try_end_9f
    .catchall {:try_start_9a .. :try_end_9f} :catchall_c0

    .line 176
    if-nez v0, :cond_a5

    :try_start_a1
    invoke-static {v3}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->dispose(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;)V

    return-void

    .line 177
    :cond_a5
    iget-object v0, v3, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->car:Landroid/car/Car;

    if-eqz v0, :cond_b8

    .line 178
    iget-object v0, v3, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->car:Landroid/car/Car;

    invoke-virtual {v0}, Landroid/car/Car;->connect()V

    .line 179
    sget-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->handler:Landroid/os/Handler;

    iget-object v1, v3, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->timeout:Ljava/lang/Runnable;

    const-wide/16 v4, 0x7530

    invoke-virtual {v0, v1, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 180
    goto :goto_d8

    .line 177
    :cond_b8
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "createCar_null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_c0
    .catchall {:try_start_a1 .. :try_end_c0} :catchall_c3

    .line 175
    :catchall_c0
    move-exception v0

    :try_start_c1
    monitor-exit v1
    :try_end_c2
    .catchall {:try_start_c1 .. :try_end_c2} :catchall_c0

    :try_start_c2
    throw v0
    :try_end_c3
    .catchall {:try_start_c2 .. :try_end_c3} :catchall_c3

    .line 180
    :catchall_c3
    move-exception v0

    sget-object v2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->LOCK:Ljava/lang/Object;

    monitor-enter v2

    :try_start_c7
    invoke-static {v0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->failure(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->lastError:Ljava/lang/String;

    sget-wide v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->lifecycleFailures:J

    add-long/2addr v0, v10

    sput-wide v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->lifecycleFailures:J

    monitor-exit v2
    :try_end_d3
    .catchall {:try_start_c7 .. :try_end_d3} :catchall_dc

    const-string v0, "connect_failed"

    invoke-static {v3, v0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->lose(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;Ljava/lang/String;)V

    .line 181
    :goto_d8
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->requestWake()V

    .line 182
    return-void

    .line 180
    :catchall_dc
    move-exception v0

    :try_start_dd
    monitor-exit v2
    :try_end_de
    .catchall {:try_start_dd .. :try_end_de} :catchall_dc

    throw v0

    .line 169
    :cond_df
    :goto_df
    :try_start_df
    monitor-exit v1

    return-void

    .line 172
    :catchall_e1
    move-exception v0

    monitor-exit v1
    :try_end_e3
    .catchall {:try_start_df .. :try_end_e3} :catchall_e1

    throw v0

    .line 164
    :cond_e4
    :goto_e4
    :try_start_e4
    monitor-exit v3

    return-void

    .line 166
    :catchall_e6
    move-exception v0

    monitor-exit v3
    :try_end_e8
    .catchall {:try_start_e4 .. :try_end_e8} :catchall_e6

    throw v0

    .line 161
    :catchall_e9
    move-exception v0

    :try_start_ea
    monitor-exit v1
    :try_end_eb
    .catchall {:try_start_ea .. :try_end_eb} :catchall_e9

    throw v0
.end method

.method public static record(Ljava/lang/String;JJJ)Lcom/hozonauto/multiwindow/collection/SteeringProbe$Emission;
    .registers 30

    .line 297
    move-wide/from16 v2, p1

    move-wide/from16 v0, p3

    sget-object v11, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->LOCK:Ljava/lang/Object;

    monitor-enter v11

    .line 298
    :try_start_7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    .line 299
    sget-boolean v4, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->enabled:Z

    if-eqz v4, :cond_319

    sget-wide v4, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->generation:J

    cmp-long v4, v2, v4

    if-nez v4, :cond_319

    sget-wide v4, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->writeRetryAt:J

    sget-wide v6, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->nextEmissionAt:J

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    cmp-long v4, v12, v4

    if-ltz v4, :cond_319

    sget-object v4, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->Q:Ljava/util/ArrayDeque;

    invoke-virtual {v4}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_35

    sget-wide v4, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->healthVersion:J

    sget-wide v6, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->healthAcknowledged:J
    :try_end_2d
    .catchall {:try_start_7 .. :try_end_2d} :catchall_31d

    cmp-long v4, v4, v6

    if-gtz v4, :cond_35

    const/16 v16, 0x0

    goto/16 :goto_31b

    .line 301
    :cond_35
    :try_start_35
    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6}, Lorg/json/JSONArray;-><init>()V

    sget-object v7, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->Q:Ljava/util/ArrayDeque;

    invoke-virtual {v7}, Ljava/util/ArrayDeque;->size()I

    move-result v7

    const/16 v8, 0x10

    invoke-static {v8, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    new-array v8, v7, [J

    .line 302
    sget-object v9, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->Q:Ljava/util/ArrayDeque;

    invoke-virtual {v9}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v9

    const/4 v15, 0x0

    :goto_4f
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_73

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v10, v16

    check-cast v10, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;
    :try_end_5d
    .catchall {:try_start_35 .. :try_end_5d} :catchall_301

    if-lt v15, v7, :cond_62

    const/16 v16, 0x0

    goto :goto_75

    :cond_62
    const/16 v16, 0x0

    :try_start_64
    invoke-static {v10, v12, v13}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->eventJson(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;J)Lorg/json/JSONObject;

    move-result-object v14

    invoke-virtual {v6, v14}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v14, v15, 0x1

    iget-wide v4, v10, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->seq:J

    aput-wide v4, v8, v15

    move v15, v14

    goto :goto_4f

    :cond_73
    const/16 v16, 0x0

    .line 303
    :goto_75
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    .line 304
    sget-object v5, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->PROPS:[Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;

    array-length v9, v5

    const/4 v10, 0x0

    :goto_7e
    if-ge v10, v9, :cond_10c

    aget-object v14, v5, v10

    new-instance v15, Lorg/json/JSONObject;

    invoke-direct {v15}, Lorg/json/JSONObject;-><init>()V

    move-object/from16 v19, v5

    const-string v5, "property_id"

    move/from16 v20, v7

    iget v7, v14, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->id:I

    invoke-virtual {v15, v5, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v5

    const-string v7, "config"

    iget-object v15, v14, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->config:Ljava/lang/String;

    invoke-virtual {v5, v7, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5

    const-string v7, "access"

    iget v15, v14, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->access:I

    invoke-virtual {v5, v7, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v5

    const-string v7, "change_mode"

    iget v15, v14, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->mode:I

    invoke-virtual {v5, v7, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v5

    const-string v7, "area_count"

    iget v15, v14, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->areaCount:I

    invoke-virtual {v5, v7, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v5

    const-string v7, "property_type"

    iget-object v15, v14, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->type:Ljava/lang/String;

    invoke-virtual {v5, v7, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5

    const-string v7, "registration"

    iget-object v15, v14, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->registration:Ljava/lang/String;

    invoke-virtual {v5, v7, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5

    const-string v7, "registration_attempts"

    move-object v15, v8

    move/from16 v21, v9

    iget-wide v8, v14, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->attempts:J

    invoke-virtual {v5, v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v5

    const-string v7, "registration_failures"

    iget-wide v8, v14, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->registrationFailures:J

    invoke-virtual {v5, v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v5

    const-string v7, "config_rejections"

    iget-wide v8, v14, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->configRejections:J

    invoke-virtual {v5, v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v5

    const-string v7, "events_received"

    iget-wide v8, v14, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->events:J

    invoke-virtual {v5, v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v5

    const-string v7, "callback_errors"

    iget-wide v8, v14, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->errors:J

    invoke-virtual {v5, v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v5

    const-string v7, "last_error"

    iget-object v8, v14, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->error:Ljava/lang/String;

    invoke-virtual {v5, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5

    const-string v7, "last_failure"

    iget-object v8, v14, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->lastFailure:Ljava/lang/String;

    invoke-virtual {v5, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v10, v10, 0x1

    move-object v8, v15

    move-object/from16 v5, v19

    move/from16 v7, v20

    move/from16 v9, v21

    goto/16 :goto_7e

    .line 305
    :cond_10c
    move/from16 v20, v7

    move-object v15, v8

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 306
    const-string v7, "schema_version"

    const/4 v8, 0x2

    invoke-virtual {v5, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v7

    const-string v9, "kind"

    const-string v10, "vehicle_properties_diag"

    invoke-virtual {v7, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    const-string v9, "contract_version"

    invoke-virtual {v7, v9, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "session"

    move-object/from16 v9, p0

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "generation"

    invoke-virtual {v7, v8, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "connection_epoch"

    sget-wide v9, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->epoch:J

    invoke-virtual {v7, v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "probe_token"

    sget-wide v9, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->control:J

    invoke-virtual {v7, v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "attempt"

    sget-object v9, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->active:Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;

    const-wide/16 v21, 0x0

    if-nez v9, :cond_152

    move-wide/from16 v9, v21

    goto :goto_156

    :cond_152
    sget-object v9, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->active:Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;

    iget-wide v9, v9, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->number:J

    :goto_156
    invoke-virtual {v7, v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "source_epoch"

    const-string v9, "unknown"

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "state"

    sget-object v9, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->state:Ljava/lang/String;

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "desired_enabled"

    sget-boolean v9, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->enabled:Z

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "connected"

    sget-boolean v9, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->connected:Z

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "last_error"

    sget-object v9, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->lastError:Ljava/lang/String;

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "snapshot_elapsed_ms"

    invoke-virtual {v7, v8, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "elapsed_ms"

    invoke-virtual {v7, v8, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "sample_seq"

    invoke-virtual {v7, v8, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "sr_callback_ms"

    move-wide/from16 v9, p5

    invoke-virtual {v7, v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "sr_associated"

    cmp-long v0, v0, v21

    if-eqz v0, :cond_1a4

    const/4 v0, 0x1

    goto :goto_1a5

    :cond_1a4
    const/4 v0, 0x0

    :goto_1a5
    invoke-virtual {v7, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "health_period_ms"
    :try_end_1ab
    .catchall {:try_start_64 .. :try_end_1ab} :catchall_2ff

    const-wide/16 v7, 0x7530

    :try_start_1ad
    invoke-virtual {v0, v1, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "min_emission_interval_ms"

    const-wide/16 v9, 0x3e8

    invoke-virtual {v0, v1, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "queue_capacity"

    const/16 v14, 0x40

    invoke-virtual {v0, v1, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "queue_depth"

    sget-object v14, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->Q:Ljava/util/ArrayDeque;

    invoke-virtual {v14}, Ljava/util/ArrayDeque;->size()I

    move-result v14

    invoke-virtual {v0, v1, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "received"
    :try_end_1cf
    .catchall {:try_start_1ad .. :try_end_1cf} :catchall_2fb

    :try_start_1cf
    sget-wide v7, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->received:J

    invoke-virtual {v0, v1, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "queue_dropped"

    sget-wide v7, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->dropped:J

    invoke-virtual {v0, v1, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "discarded_old_run"

    sget-wide v7, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->discarded:J

    invoke-virtual {v0, v1, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "stale_callbacks"

    sget-wide v7, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->staleCallbacks:J

    invoke-virtual {v0, v1, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "rejected_events"

    sget-wide v7, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->rejectedEvents:J

    invoke-virtual {v0, v1, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "diagnostic_write_failures"

    sget-wide v7, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->writeFailures:J

    invoke-virtual {v0, v1, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "records_written"

    sget-wide v7, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->written:J

    invoke-virtual {v0, v1, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "register_attempted"

    sget-wide v7, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->attempted:J

    invoke-virtual {v0, v1, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "lifecycle_failures"

    sget-wide v7, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->lifecycleFailures:J

    invoke-virtual {v0, v1, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "cleanup_failures"

    sget-wide v7, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->cleanupFailures:J

    invoke-virtual {v0, v1, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "callback_errors"

    sget-wide v7, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->callbackErrors:J

    invoke-virtual {v0, v1, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "permission_check"

    const-string v7, "registration_enforced_not_prequeried"

    invoke-virtual {v0, v1, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "acquisition"

    const-string v7, "registerCallback_on_change"

    invoke-virtual {v0, v1, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "properties"

    invoke-virtual {v0, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "events"

    invoke-virtual {v0, v1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 307
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    move-object v8, v15

    move/from16 v7, v20

    .line 309
    :goto_25b
    const-string v0, "UTF-8"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    array-length v0, v0

    const/16 v4, 0x4000

    if-le v0, v4, :cond_2bd

    if-lez v7, :cond_2bd

    .line 310
    add-int/lit8 v7, v7, -0x1

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    new-array v8, v7, [J

    .line 311
    sget-object v1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->Q:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v4, 0x0

    :goto_278
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_29c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;

    if-lt v4, v7, :cond_289

    move-wide/from16 p3, v9

    goto :goto_29e

    :cond_289
    invoke-static {v6, v12, v13}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->eventJson(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;J)Lorg/json/JSONObject;

    move-result-object v14

    invoke-virtual {v0, v14}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v14, v4, 0x1

    move-wide/from16 p3, v9

    iget-wide v9, v6, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->seq:J

    aput-wide v9, v8, v4

    move-wide/from16 v9, p3

    move v4, v14

    goto :goto_278

    :cond_29c
    move-wide/from16 p3, v9

    .line 312
    :goto_29e
    const-string v1, "events"

    invoke-virtual {v5, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-wide/from16 v9, p3

    goto :goto_25b

    .line 309
    :cond_2bd
    move-wide/from16 p3, v9

    .line 314
    const-string v0, "UTF-8"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    array-length v0, v0

    if-gt v0, v4, :cond_2ef

    .line 315
    if-nez v7, :cond_2db

    sget-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->Q:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2d3

    goto :goto_2db

    :cond_2d3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "event_budget"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 316
    :cond_2db
    :goto_2db
    add-long v9, v12, p3

    sput-wide v9, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->nextEmissionAt:J

    .line 317
    new-instance v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Emission;

    sget-wide v4, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->epoch:J

    sget-wide v6, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->control:J

    move-object v10, v8

    sget-wide v8, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->healthVersion:J
    :try_end_2e8
    .catchall {:try_start_1cf .. :try_end_2e8} :catchall_2ff

    const-wide/16 v17, 0x7530

    :try_start_2ea
    invoke-direct/range {v0 .. v10}, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Emission;-><init>(Ljava/lang/String;JJJJ[J)V
    :try_end_2ed
    .catchall {:try_start_2ea .. :try_end_2ed} :catchall_2f9

    :try_start_2ed
    monitor-exit v11
    :try_end_2ee
    .catchall {:try_start_2ed .. :try_end_2ee} :catchall_31d

    return-object v0

    .line 314
    :cond_2ef
    const-wide/16 v17, 0x7530

    :try_start_2f1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "record_budget"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2f9
    .catchall {:try_start_2f1 .. :try_end_2f9} :catchall_2f9

    .line 318
    :catchall_2f9
    move-exception v0

    goto :goto_306

    :catchall_2fb
    move-exception v0

    move-wide/from16 v17, v7

    goto :goto_306

    :catchall_2ff
    move-exception v0

    goto :goto_304

    :catchall_301
    move-exception v0

    const/16 v16, 0x0

    :goto_304
    const-wide/16 v17, 0x7530

    :goto_306
    :try_start_306
    sget-wide v1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->writeFailures:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    sput-wide v1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->writeFailures:J

    invoke-static {v0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->failure(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->lastError:Ljava/lang/String;

    add-long v12, v12, v17

    sput-wide v12, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->writeRetryAt:J

    monitor-exit v11

    return-object v16

    .line 299
    :cond_319
    const/16 v16, 0x0

    :goto_31b
    monitor-exit v11

    return-object v16

    .line 319
    :catchall_31d
    move-exception v0

    monitor-exit v11
    :try_end_31f
    .catchall {:try_start_306 .. :try_end_31f} :catchall_31d

    throw v0
.end method

.method private static requestWake()V
    .registers 5

    .line 142
    nop

    .line 143
    sget-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 144
    :try_start_4
    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->enabled:Z

    if-nez v1, :cond_a

    monitor-exit v0

    return-void

    .line 145
    :cond_a
    sget-object v1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->handler:Landroid/os/Handler;

    if-nez v1, :cond_11

    sget-object v1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->wake:Ljava/lang/Runnable;

    goto :goto_35

    .line 147
    :cond_11
    sget-boolean v1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->wakeQueued:Z

    if-eqz v1, :cond_17

    monitor-exit v0

    return-void

    .line 148
    :cond_17
    sget-wide v1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->writeRetryAt:J

    sget-wide v3, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->nextEmissionAt:J

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x0

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    .line 149
    sget-object v3, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->handler:Landroid/os/Handler;

    sget-object v4, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->WAKE:Ljava/lang/Runnable;

    invoke-virtual {v3, v4, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result v1

    sput-boolean v1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->wakeQueued:Z

    const/4 v1, 0x0

    .line 151
    :goto_35
    monitor-exit v0
    :try_end_36
    .catchall {:try_start_4 .. :try_end_36} :catchall_3e

    .line 152
    if-eqz v1, :cond_3d

    :try_start_38
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_3b
    .catchall {:try_start_38 .. :try_end_3b} :catchall_3c

    goto :goto_3d

    :catchall_3c
    move-exception v0

    .line 153
    :cond_3d
    :goto_3d
    return-void

    .line 151
    :catchall_3e
    move-exception v1

    :try_start_3f
    monitor-exit v0
    :try_end_40
    .catchall {:try_start_3f .. :try_end_40} :catchall_3e

    throw v1
.end method

.method private static scheduleRetryLocked()V
    .registers 4

    .line 216
    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->enabled:Z

    if-eqz v0, :cond_16

    sget-boolean v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->retryQueued:Z

    if-eqz v0, :cond_9

    goto :goto_16

    .line 217
    :cond_9
    const/4 v0, 0x1

    sput-boolean v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->retryQueued:Z

    sget-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->handler:Landroid/os/Handler;

    sget-object v1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->RETRY:Ljava/lang/Runnable;

    const-wide/16 v2, 0x7530

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 218
    return-void

    .line 216
    :cond_16
    :goto_16
    return-void
.end method

.method public static setWake(Ljava/lang/Runnable;)V
    .registers 2

    .line 96
    sget-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    sput-object p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->wake:Ljava/lang/Runnable;

    monitor-exit v0

    return-void

    :catchall_7
    move-exception p0

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method private static unregister(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;I)Z
    .registers 8

    .line 257
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->manager:Landroid/car/hardware/property/CarPropertyManager;

    sget-object v2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->IDS:[I

    aget v2, v2, p1

    invoke-virtual {v1, p0, v2}, Landroid/car/hardware/property/CarPropertyManager;->unregisterCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;I)V

    iget-object v1, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->touched:[Z

    aput-boolean v0, v1, p1

    iget-object p0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->registered:[Z

    aput-boolean v0, p0, p1
    :try_end_12
    .catchall {:try_start_1 .. :try_end_12} :catchall_14

    const/4 p0, 0x1

    return p0

    .line 258
    :catchall_14
    move-exception p0

    sget-object v1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    :try_start_18
    sget-wide v2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->cleanupFailures:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    sput-wide v2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->cleanupFailures:J

    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->failure(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->lastError:Ljava/lang/String;

    sget-object v2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->PROPS:[Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;

    aget-object v2, v2, p1

    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->failure(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->error:Ljava/lang/String;

    sget-object v2, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->PROPS:[Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;

    aget-object p1, v2, p1

    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->failure(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, p1, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Property;->lastFailure:Ljava/lang/String;

    monitor-exit v1

    return v0

    :catchall_3b
    move-exception p0

    monitor-exit v1
    :try_end_3d
    .catchall {:try_start_18 .. :try_end_3d} :catchall_3b

    throw p0
.end method

.method private static validConfig(Landroid/car/hardware/CarPropertyConfig;I)Z
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/car/hardware/CarPropertyConfig<",
            "*>;I)Z"
        }
    .end annotation

    .line 252
    const/4 v0, 0x0

    if-eqz p0, :cond_46

    invoke-virtual {p0}, Landroid/car/hardware/CarPropertyConfig;->getPropertyId()I

    move-result v1

    if-ne v1, p1, :cond_46

    invoke-virtual {p0}, Landroid/car/hardware/CarPropertyConfig;->getAccess()I

    move-result v1

    const/4 v2, 0x1

    and-int/2addr v1, v2

    if-eqz v1, :cond_46

    invoke-virtual {p0}, Landroid/car/hardware/CarPropertyConfig;->getChangeMode()I

    move-result v1

    if-ne v1, v2, :cond_46

    invoke-virtual {p0}, Landroid/car/hardware/CarPropertyConfig;->isGlobalProperty()Z

    move-result v1

    if-nez v1, :cond_1e

    goto :goto_46

    .line 253
    :cond_1e
    invoke-virtual {p0}, Landroid/car/hardware/CarPropertyConfig;->getPropertyType()Ljava/lang/Class;

    move-result-object v1

    const v3, 0x2160087b

    if-ne p1, v3, :cond_2c

    const-class p1, Ljava/lang/Float;

    if-eq v1, p1, :cond_31

    goto :goto_30

    :cond_2c
    const-class p1, Ljava/lang/Integer;

    if-eq v1, p1, :cond_31

    :goto_30
    return v0

    .line 254
    :cond_31
    invoke-virtual {p0}, Landroid/car/hardware/CarPropertyConfig;->getAreaIds()[I

    move-result-object p1

    invoke-virtual {p0}, Landroid/car/hardware/CarPropertyConfig;->getAreaCount()I

    move-result p0

    if-ne p0, v2, :cond_45

    if-eqz p1, :cond_45

    array-length p0, p1

    if-ne p0, v2, :cond_45

    aget p0, p1, v0

    if-nez p0, :cond_45

    move v0, v2

    :cond_45
    return v0

    .line 252
    :cond_46
    :goto_46
    return v0
.end method

.method public static written(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Emission;ZZ)V
    .registers 12

    .line 331
    nop

    .line 332
    sget-object v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 333
    if-eqz p0, :cond_6d

    if-nez p1, :cond_9

    goto :goto_6d

    .line 334
    :cond_9
    :try_start_9
    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->currentEmission(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Emission;)Z

    move-result p1

    if-nez p1, :cond_11

    monitor-exit v0

    return-void

    .line 335
    :cond_11
    const-wide/16 v1, 0x1

    const/4 p1, 0x1

    if-nez p2, :cond_25

    sget-wide v3, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->writeFailures:J

    add-long/2addr v3, v1

    sput-wide v3, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->writeFailures:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    const-wide/16 v3, 0x7530

    add-long/2addr v1, v3

    sput-wide v1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->writeRetryAt:J

    goto :goto_66

    .line 337
    :cond_25
    iget-object p2, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Emission;->seqs:[J

    array-length v3, p2

    const/4 v4, 0x0

    :goto_29
    if-ge v4, v3, :cond_4c

    aget-wide v5, p2, v4

    :goto_2d
    sget-object v7, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->Q:Ljava/util/ArrayDeque;

    invoke-virtual {v7}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_49

    sget-object v7, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->Q:Ljava/util/ArrayDeque;

    invoke-virtual {v7}, Ljava/util/ArrayDeque;->peekFirst()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;

    iget-wide v7, v7, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->seq:J

    cmp-long v7, v7, v5

    if-gtz v7, :cond_49

    sget-object v7, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->Q:Ljava/util/ArrayDeque;

    invoke-virtual {v7}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    goto :goto_2d

    :cond_49
    add-int/lit8 v4, v4, 0x1

    goto :goto_29

    .line 338
    :cond_4c
    sget-wide v3, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->healthAcknowledged:J

    iget-wide v5, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Emission;->health:J

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    sput-wide v3, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->healthAcknowledged:J

    sget-wide v3, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->written:J

    add-long/2addr v3, v1

    sput-wide v3, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->written:J

    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->writeRetryAt:J

    sget-object p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->Q:Ljava/util/ArrayDeque;

    invoke-virtual {p0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result p0

    xor-int/2addr p1, p0

    .line 340
    :goto_66
    monitor-exit v0
    :try_end_67
    .catchall {:try_start_9 .. :try_end_67} :catchall_6f

    .line 341
    if-eqz p1, :cond_6c

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->requestWake()V

    .line 342
    :cond_6c
    return-void

    .line 333
    :cond_6d
    :goto_6d
    :try_start_6d
    monitor-exit v0

    return-void

    .line 340
    :catchall_6f
    move-exception p0

    monitor-exit v0
    :try_end_71
    .catchall {:try_start_6d .. :try_end_71} :catchall_6f

    throw p0
.end method
