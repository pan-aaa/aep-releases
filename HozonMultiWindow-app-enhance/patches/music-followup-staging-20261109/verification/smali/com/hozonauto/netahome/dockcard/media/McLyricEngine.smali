.class public final Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;
.super Ljava/lang/Object;
.source "McLyricEngine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;,
        Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;
    }
.end annotation


# static fields
.field private static final APPLY_NATIVE:Ljava/lang/Runnable;

.field private static final APPLY_STATE:Ljava/lang/Runnable;

.field private static final EXPIRY:Ljava/lang/Runnable;

.field private static final HISTORICAL:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

.field private static final INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final INVALIDATE:Ljava/lang/Runnable;

.field private static final MAIN:Landroid/os/Handler;

.field private static final NATIVE_LEASE_MS:J = 0x7530L

.field private static explicitPlayback:Z

.field private static generation:J

.field private static historicalAttempt:J

.field private static historicalAwaitProgress:Z

.field private static historicalObservation:J

.field private static historicalProgressReceiptMs:J

.field private static historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

.field private static volatile host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

.field private static lastDiagnosticMs:J

.field private static metadataFallback:Z

.field private static nativeAtMs:J

.field private static nativeDurationMs:J

.field private static nativeIndex:I

.field private static nativeLineAtMs:J

.field private static nativeLineProgressMs:J

.field private static nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

.field private static pendingNative:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;

.field private static pendingState:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;

.field private static playing:Z

.field private static positionAtMs:J

.field private static progressMs:J

.field private static providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

.field private static session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

.field private static volatile track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

.field private static trackIngress:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 13
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->MAIN:Landroid/os/Handler;

    .line 18
    const-wide/16 v0, 0x1f40

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeDurationMs:J

    .line 20
    const/4 v0, 0x1

    sput-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->metadataFallback:Z

    .line 21
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    .line 23
    const/4 v0, -0x1

    sput v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeIndex:I

    .line 26
    const-wide/16 v0, -0x1

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalAttempt:J

    .line 27
    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalProgressReceiptMs:J

    .line 31
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$1;

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$1;-><init>()V

    invoke-direct {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;-><init>(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$PlaybackReader;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->HISTORICAL:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    .line 38
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$2;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$2;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INVALIDATE:Ljava/lang/Runnable;

    .line 46
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$3;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$3;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->APPLY_NATIVE:Ljava/lang/Runnable;

    .line 75
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$4;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$4;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->EXPIRY:Ljava/lang/Runnable;

    .line 78
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$5;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$5;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->APPLY_STATE:Ljava/lang/Runnable;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static acceptNative(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;I)V
    .registers 8

    .line 208
    if-nez p0, :cond_6

    .line 210
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    return-void

    .line 212
    :cond_6
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 213
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-nez v2, :cond_11

    const-string v2, ""

    goto :goto_1f

    :cond_11
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v2

    sget v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeIndex:I

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 214
    :goto_1f
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 215
    sget v4, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeIndex:I

    if-ne v4, p1, :cond_33

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_55

    .line 216
    :cond_33
    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeLineAtMs:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :cond_4d

    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeLineAtMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x7530

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    const-wide/16 v4, 0x9c4

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    sput-wide v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeDurationMs:J

    .line 217
    :cond_4d
    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeLineAtMs:J

    .line 218
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->positionNow()J

    move-result-wide v2

    sput-wide v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeLineProgressMs:J

    .line 220
    :cond_55
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    sput p1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeIndex:I

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeAtMs:J

    .line 221
    const/4 p0, 0x0

    sput-boolean p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->metadataFallback:Z

    .line 222
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    .line 223
    return-void
.end method

.method static synthetic access$000()Lcom/hozonauto/netahome/dockcard/media/LyricHost;
    .registers 1

    .line 12
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    return-object v0
.end method

.method static synthetic access$100()Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;
    .registers 1

    .line 12
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    return-object v0
.end method

.method static synthetic access$1002(Z)Z
    .registers 1

    .line 12
    sput-boolean p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->explicitPlayback:Z

    return p0
.end method

.method static synthetic access$1100(JZ)V
    .registers 3

    .line 12
    invoke-static {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->setPosition(JZ)V

    return-void
.end method

.method static synthetic access$1200(JJZ)V
    .registers 5

    .line 12
    invoke-static {p0, p1, p2, p3, p4}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->captureHistorical(JJZ)V

    return-void
.end method

.method static synthetic access$1302(J)J
    .registers 2

    .line 12
    sput-wide p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalProgressReceiptMs:J

    return-wide p0
.end method

.method static synthetic access$1400()J
    .registers 2

    .line 12
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->positionNow()J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic access$200()J
    .registers 2

    .line 12
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    return-wide v0
.end method

.method static synthetic access$300()Ljava/util/concurrent/atomic/AtomicLong;
    .registers 1

    .line 12
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    return-object v0
.end method

.method static synthetic access$400()Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;
    .registers 1

    .line 12
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    return-object v0
.end method

.method static synthetic access$500()V
    .registers 0

    .line 12
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->clearTrack()V

    return-void
.end method

.method static synthetic access$600()Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;
    .registers 1

    .line 12
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;

    return-object v0
.end method

.method static synthetic access$602(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;)Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;
    .registers 1

    .line 12
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;

    return-object p0
.end method

.method static synthetic access$700()V
    .registers 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 12
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->refreshTrack()V

    return-void
.end method

.method static synthetic access$800(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;I)V
    .registers 2

    .line 12
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->acceptNative(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;I)V

    return-void
.end method

.method static synthetic access$900()Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;
    .registers 1

    .line 12
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pendingState:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;

    return-object v0
.end method

.method static synthetic access$902(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;)Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;
    .registers 1

    .line 12
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pendingState:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;

    return-object p0
.end method

.method public static afterHostUpdate(Ljava/lang/Object;)V
    .registers 2

    .line 117
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->mainThread()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 118
    :cond_7
    :try_start_7
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-nez v0, :cond_12

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->attached(Ljava/lang/Object;)Z

    move-result v0
    :try_end_f
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_7 .. :try_end_f} :catch_17
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_f} :catch_17

    if-nez v0, :cond_12

    return-void

    .line 119
    :cond_12
    nop

    .line 120
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->bind(Ljava/lang/Object;)V

    .line 121
    return-void

    .line 119
    :catch_17
    move-exception p0

    const-string v0, "host_attach"

    invoke-static {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static beforeHostUpdate(Ljava/lang/Object;)V
    .registers 2

    .line 113
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->mainThread()Z

    move-result v0

    if-eqz v0, :cond_19

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v0, :cond_19

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_19

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restore()V

    .line 114
    :cond_19
    return-void
.end method

.method public static bind(Ljava/lang/Object;)V
    .registers 2

    .line 100
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->mainThread()Z

    move-result v0

    if-eqz v0, :cond_3e

    if-nez p0, :cond_9

    goto :goto_3e

    .line 102
    :cond_9
    :try_start_9
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v0, :cond_1c

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p0, :cond_1c

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->release(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 103
    :cond_1c
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-nez v0, :cond_27

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    .line 104
    :cond_27
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->refreshTrack()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V
    :try_end_2d
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_9 .. :try_end_2d} :catch_2e
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_2d} :catch_2e

    .line 108
    goto :goto_3d

    .line 105
    :catch_2e
    move-exception p0

    .line 106
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v0, :cond_38

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->release(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 107
    :cond_38
    const-string v0, "bind"

    invoke-static {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 109
    :goto_3d
    return-void

    .line 100
    :cond_3e
    :goto_3e
    return-void
.end method

.method private static captureHistorical(JJZ)V
    .registers 15

    .line 426
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eqz v0, :cond_56

    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_56

    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalObservation:J

    const-wide v2, 0x7fffffffffffffffL

    cmp-long v0, v0, v2

    if-eqz v0, :cond_56

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-ltz v2, :cond_56

    cmp-long v2, p2, v0

    if-ltz v2, :cond_56

    const-wide/32 v2, 0x7fffffff

    cmp-long v2, p2, v2

    if-gtz v2, :cond_56

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v2, v2, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    cmp-long v0, v2, v0

    if-lez v0, :cond_3d

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    cmp-long v0, p2, v0

    if-lez v0, :cond_3d

    goto :goto_56

    .line 429
    :cond_3d
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    sget-wide v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalObservation:J

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    sput-wide v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalObservation:J

    .line 430
    if-eqz p4, :cond_4c

    const/4 p4, 0x1

    goto :goto_4d

    :cond_4c
    const/4 p4, 0x2

    :goto_4d
    move v7, p4

    move-wide v5, p0

    move-wide v8, p2

    invoke-direct/range {v1 .. v9}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;-><init>(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;JJIJ)V

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    .line 431
    return-void

    .line 428
    :cond_56
    :goto_56
    return-void
.end method

.method private static clearTrack()V
    .registers 6

    .line 286
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v0

    const/16 v2, 0x17

    invoke-static {v2, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 287
    :cond_10
    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->generation:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    sput-wide v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->generation:J

    .line 288
    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    const-wide/16 v2, -0x1

    sput-wide v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    sput-wide v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalAttempt:J

    .line 289
    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    const/4 v2, -0x1

    sput v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeIndex:I

    .line 290
    const-wide/16 v2, 0x0

    sput-wide v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->progressMs:J

    sput-wide v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->positionAtMs:J

    sput-wide v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeAtMs:J

    sput-wide v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeLineAtMs:J

    .line 291
    sput-wide v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeLineProgressMs:J

    const-wide/16 v2, 0x1f40

    sput-wide v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeDurationMs:J

    sput-boolean v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    .line 292
    sput-boolean v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->explicitPlayback:Z

    const/4 v1, 0x1

    sput-boolean v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->metadataFallback:Z

    .line 293
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    if-eqz v2, :cond_48

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    iput-boolean v1, v2, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->closed:Z

    .line 294
    :cond_48
    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    .line 295
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->HISTORICAL:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->stop()V

    .line 296
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->MAIN:Landroid/os/Handler;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->EXPIRY:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 297
    const-class v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;

    monitor-enter v1

    .line 298
    :try_start_59
    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pendingState:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;

    .line 299
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->MAIN:Landroid/os/Handler;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->APPLY_STATE:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->MAIN:Landroid/os/Handler;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->APPLY_NATIVE:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 300
    monitor-exit v1
    :try_end_6c
    .catchall {:try_start_59 .. :try_end_6c} :catchall_7d

    .line 301
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v0, :cond_7c

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restore()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear()V

    .line 302
    :cond_7c
    return-void

    .line 300
    :catchall_7d
    move-exception v0

    :try_start_7e
    monitor-exit v1
    :try_end_7f
    .catchall {:try_start_7e .. :try_end_7f} :catchall_7d

    throw v0
.end method

.method static connect(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;
    .registers 6

    .line 316
    :try_start_0
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v0, :cond_7

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->refreshTrack()V
    :try_end_7
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_7} :catch_5a

    .line 317
    :cond_7
    nop

    .line 318
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v0, :cond_52

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_52

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eqz v0, :cond_52

    .line 320
    const-class v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;

    monitor-enter v0

    .line 321
    :try_start_1d
    sget-wide v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    cmp-long v1, v1, v3

    if-nez v1, :cond_47

    .line 322
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    if-eqz v1, :cond_35

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->closed:Z

    const/4 v1, 0x0

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    .line 323
    :cond_35
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    sget-wide v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    invoke-direct {v1, p0, v2, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;-><init>(Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;J)V

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    .line 324
    monitor-exit v0
    :try_end_41
    .catchall {:try_start_1d .. :try_end_41} :catchall_4f

    .line 325
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->scheduleExpiry()V

    .line 326
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    return-object p0

    .line 321
    :cond_47
    :try_start_47
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v1, "Ingress changed"

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 324
    :catchall_4f
    move-exception p0

    monitor-exit v0
    :try_end_51
    .catchall {:try_start_47 .. :try_end_51} :catchall_4f

    throw p0

    .line 319
    :cond_52
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "No attached current track"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 317
    :catch_5a
    move-exception p0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Unavailable host track"

    invoke-direct {v0, v1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method static diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 8

    .line 462
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 463
    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->lastDiagnosticMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1388

    cmp-long v2, v2, v4

    if-gez v2, :cond_f

    return-void

    .line 464
    :cond_f
    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->lastDiagnosticMs:J

    .line 466
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ":"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "McLyricEngine"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 467
    return-void
.end method

.method static disconnect(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;)V
    .registers 2

    .line 367
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->closed:Z

    .line 368
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    if-ne p0, v0, :cond_12

    const/4 p0, 0x0

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->restorePlayback()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    .line 369
    :cond_12
    return-void
.end method

.method private static documentPositionNow()J
    .registers 6

    .line 443
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->positionNow()J

    move-result-wide v0

    .line 445
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    if-eqz v2, :cond_17

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->provider:Ljava/lang/String;

    const-string v3, "historical.metadata.search"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_17

    const-wide/16 v2, 0x1f4

    add-long/2addr v0, v2

    .line 446
    :cond_17
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eqz v2, :cond_2d

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v2, v2, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :cond_2d

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v2, v2, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    :cond_2d
    return-wide v0
.end method

.method private static ensureHistoricalProvider()V
    .registers 4

    .line 434
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v0, :cond_5f

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_5f

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eqz v0, :cond_5f

    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalAwaitProgress:Z

    if-nez v0, :cond_5f

    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    .line 435
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_5f

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    if-eqz v0, :cond_5f

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->HISTORICAL:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    .line 436
    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->runningFor(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Z

    move-result v0

    if-nez v0, :cond_5f

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    if-eqz v0, :cond_3a

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    iget-boolean v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->closed:Z

    if-eqz v0, :cond_5f

    :cond_3a
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalAttempt:J

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide v2, v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->sequence:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_45

    goto :goto_5f

    .line 438
    :cond_45
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->sequence:J

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalAttempt:J

    .line 439
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->HISTORICAL:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->start(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V

    .line 440
    return-void

    .line 437
    :cond_5f
    :goto_5f
    return-void
.end method

.method public static guardProgressTask(Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .registers 8

    .line 160
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    .line 161
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    .line 162
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    .line 163
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$6;

    move-object v4, p0

    invoke-direct/range {v0 .. v6}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$6;-><init>(JLcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Ljava/lang/Runnable;J)V

    return-object v0
.end method

.method private static mainThread()Z
    .registers 2

    .line 459
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method public static onMetadataChanged(I)V
    .registers 2

    .line 182
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->mainThread()Z

    move-result v0

    if-eqz v0, :cond_22

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-nez v0, :cond_b

    goto :goto_22

    .line 184
    :cond_b
    :try_start_b
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->source()I

    move-result v0

    if-ne p0, v0, :cond_17

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->refreshTrack()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V
    :try_end_17
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_b .. :try_end_17} :catch_18
    .catch Ljava/lang/RuntimeException; {:try_start_b .. :try_end_17} :catch_18

    .line 187
    :cond_17
    goto :goto_21

    .line 185
    :catch_18
    move-exception p0

    .line 186
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->clearTrack()V

    const-string v0, "metadata"

    invoke-static {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 188
    :goto_21
    return-void

    .line 182
    :cond_22
    :goto_22
    return-void
.end method

.method public static onMetadataRemoved(I)V
    .registers 2

    .line 191
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->mainThread()Z

    move-result v0

    if-eqz v0, :cond_16

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eqz v0, :cond_16

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-ne v0, p0, :cond_16

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->clearTrack()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    .line 192
    :cond_16
    return-void
.end method

.method public static declared-synchronized onNativeIngress()V
    .registers 3

    const-class v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;

    monitor-enter v0

    .line 153
    :try_start_3
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 154
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->HISTORICAL:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->cancelPending()V

    .line 155
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->MAIN:Landroid/os/Handler;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INVALIDATE:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->MAIN:Landroid/os/Handler;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INVALIDATE:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_1d

    .line 156
    monitor-exit v0

    return-void

    .line 152
    :catchall_1d
    move-exception v1

    :try_start_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_1e .. :try_end_1f} :catchall_1d

    throw v1
.end method

.method public static onPlaybackState(IZ)V
    .registers 5

    .line 247
    const/4 v0, 0x0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->source(I)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v1

    const/16 v2, 0x1a

    invoke-static {v2, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 248
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    .line 249
    if-eqz v0, :cond_30

    iget v1, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-eq v1, p0, :cond_13

    goto :goto_30

    .line 250
    :cond_13
    const-class v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;

    monitor-enter v1

    .line 251
    :try_start_16
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;

    invoke-direct {v2, v0, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;-><init>(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;IZ)V

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pendingState:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;

    .line 252
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->MAIN:Landroid/os/Handler;

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->APPLY_STATE:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 253
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->MAIN:Landroid/os/Handler;

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->APPLY_STATE:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 254
    monitor-exit v1

    .line 255
    return-void

    .line 254
    :catchall_2d
    move-exception p0

    monitor-exit v1
    :try_end_2f
    .catchall {:try_start_16 .. :try_end_2f} :catchall_2d

    throw p0

    .line 249
    :cond_30
    :goto_30
    return-void
.end method

.method public static onProgress(I)V
    .registers 9

    .line 226
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->mainThread()Z

    move-result v0

    if-eqz v0, :cond_6b

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v0, :cond_6b

    if-gez p0, :cond_d

    goto :goto_6b

    .line 228
    :cond_d
    :try_start_d
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->refreshTrack()V

    .line 229
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-nez v0, :cond_15

    return-void

    .line 231
    :cond_15
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->positionNow()J

    move-result-wide v0

    .line 232
    int-to-long v2, p0

    sget-wide v4, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->progressMs:J

    cmp-long p0, v2, v4

    if-ltz p0, :cond_2c

    sub-long v0, v2, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    const-wide/16 v4, 0x1388

    cmp-long p0, v0, v4

    if-lez p0, :cond_35

    .line 233
    :cond_2c
    const/4 p0, 0x0

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    const/4 p0, -0x1

    sput p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeIndex:I

    .line 234
    const/4 p0, 0x1

    sput-boolean p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->metadataFallback:Z

    .line 236
    :cond_35
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalProgressReceiptMs:J

    const-wide/16 v4, 0x0

    cmp-long p0, v0, v4

    if-ltz p0, :cond_40

    .line 237
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalProgressReceiptMs:J

    goto :goto_44

    :cond_40
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 238
    :goto_44
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    sub-long/2addr v6, v0

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    .line 239
    const/4 p0, 0x0

    sput-boolean p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalAwaitProgress:Z

    .line 240
    sget-boolean p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    if-eqz p0, :cond_55

    move-wide v4, v6

    :cond_55
    add-long/2addr v4, v2

    sget-boolean p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    invoke-static {v4, v5, p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->setPosition(JZ)V

    .line 241
    sget-boolean p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    invoke-static {v0, v1, v2, v3, p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->captureHistorical(JJZ)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V
    :try_end_63
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_d .. :try_end_63} :catch_64
    .catch Ljava/lang/RuntimeException; {:try_start_d .. :try_end_63} :catch_64

    .line 242
    goto :goto_6a

    :catch_64
    move-exception p0

    const-string v0, "progress"

    invoke-static {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 243
    :goto_6a
    return-void

    .line 226
    :cond_6b
    :goto_6b
    return-void
.end method

.method public static onSeek(II)V
    .registers 4

    .line 196
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->mainThread()Z

    move-result v0

    if-eqz v0, :cond_39

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eqz v0, :cond_39

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-ne v0, p0, :cond_39

    if-gez p1, :cond_13

    goto :goto_39

    .line 197
    :cond_13
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->HISTORICAL:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->cancelPending()V

    .line 198
    sget-boolean p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    .line 199
    const/4 v0, 0x1

    sput-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalAwaitProgress:Z

    .line 200
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->clearTrack()V

    .line 201
    :try_start_25
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->refreshTrack()V
    :try_end_28
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_25 .. :try_end_28} :catch_2b
    .catch Ljava/lang/RuntimeException; {:try_start_25 .. :try_end_28} :catch_29

    .line 202
    goto :goto_31

    :catch_29
    move-exception v0

    goto :goto_2c

    :catch_2b
    move-exception v0

    :goto_2c
    const-string v1, "historical_seek"

    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 204
    :goto_31
    int-to-long v0, p1

    invoke-static {v0, v1, p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->setPosition(JZ)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    .line 205
    return-void

    .line 196
    :cond_39
    :goto_39
    return-void
.end method

.method public static onSourceChanged(I)V
    .registers 2

    .line 125
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->mainThread()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 126
    :cond_7
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eqz v0, :cond_17

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-eq v0, p0, :cond_17

    const/4 p0, 0x0

    sput-boolean p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalAwaitProgress:Z

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->clearTrack()V

    .line 127
    :cond_17
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    .line 128
    return-void
.end method

.method private static positionNow()J
    .registers 9

    .line 305
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->progressMs:J

    .line 306
    sget-boolean v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    const-wide/16 v3, 0x0

    if-eqz v2, :cond_14

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    sget-wide v7, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->positionAtMs:J

    sub-long/2addr v5, v7

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    add-long/2addr v0, v5

    .line 307
    :cond_14
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    .line 308
    if-eqz v2, :cond_24

    iget-wide v5, v2, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    cmp-long v3, v5, v3

    if-lez v3, :cond_24

    iget-wide v2, v2, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    :cond_24
    return-wide v0
.end method

.method public static queueNativeLyric(ILjava/util/List;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "*>;)V"
        }
    .end annotation

    .line 132
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->current()Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v0

    .line 134
    const/4 v1, 0x0

    :try_start_5
    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 135
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->permitsAnonymousOem()Z

    move-result v1

    const/4 v2, 0x2

    if-nez v1, :cond_13

    .line 136
    invoke-static {v2, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return-void

    .line 138
    :cond_13
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    .line 139
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    .line 140
    invoke-static {p1, p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->window(Ljava/util/List;I)Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    move-result-object p1

    .line 142
    if-nez p1, :cond_25

    invoke-static {v2, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return-void

    .line 143
    :cond_25
    const-class v6, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;

    monitor-enter v6
    :try_end_28
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_28} :catch_46

    .line 144
    :try_start_28
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;

    move v5, p0

    move-wide v2, v3

    move-object v4, p1

    invoke-direct/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;-><init>(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;JLcom/hozonauto/netahome/dockcard/media/LyricDocument;I)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;

    .line 145
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->MAIN:Landroid/os/Handler;

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->APPLY_NATIVE:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 146
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->MAIN:Landroid/os/Handler;

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->APPLY_NATIVE:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 147
    monitor-exit v6

    .line 148
    goto :goto_4d

    .line 147
    :catchall_42
    move-exception v0

    move-object p0, v0

    monitor-exit v6
    :try_end_45
    .catchall {:try_start_28 .. :try_end_45} :catchall_42

    :try_start_45
    throw p0
    :try_end_46
    .catch Ljava/lang/RuntimeException; {:try_start_45 .. :try_end_46} :catch_46

    .line 148
    :catch_46
    move-exception v0

    move-object p0, v0

    const-string p1, "native_input"

    invoke-static {p1, p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 149
    :goto_4d
    return-void
.end method

.method public static refreshExternal()V
    .registers 1

    .line 411
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->mainThread()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    :cond_9
    return-void
.end method

.method private static refreshTrack()V
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 258
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->externalSelected()Z

    move-result v0

    if-eqz v0, :cond_e

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eqz v0, :cond_d

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->clearTrack()V

    :cond_d
    return-void

    .line 259
    :cond_e
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    .line 260
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->source()I

    move-result v3

    .line 261
    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->media(I)Ljava/lang/Object;

    move-result-object v2

    .line 262
    if-nez v2, :cond_20

    const/4 v4, 0x0

    goto :goto_29

    :cond_20
    sget-wide v4, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->generation:J

    const-wide/16 v6, 0x1

    add-long/2addr v4, v6

    invoke-static {v3, v2, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->track(ILjava/lang/Object;J)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v4

    .line 263
    :goto_29
    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    cmp-long v5, v0, v5

    if-eqz v5, :cond_34

    return-void

    .line 264
    :cond_34
    if-nez v4, :cond_3e

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eqz v0, :cond_3d

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->clearTrack()V

    :cond_3d
    return-void

    .line 265
    :cond_3e
    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-virtual {v4, v5}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->sameSong(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Z

    move-result v5

    if-eqz v5, :cond_6e

    sget-wide v5, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    cmp-long v5, v5, v0

    if-eqz v5, :cond_4d

    goto :goto_6e

    .line 279
    :cond_4d
    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->explicitPlayback:Z

    if-nez v0, :cond_6d

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    if-nez v0, :cond_6d

    .line 280
    const-string v0, "isPlaying"

    invoke-static {v2, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 281
    sget-boolean v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    if-eq v0, v1, :cond_ca

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->positionNow()J

    move-result-wide v1

    invoke-static {v1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->setPosition(JZ)V

    goto :goto_ca

    .line 279
    :cond_6d
    :goto_6d
    goto :goto_ca

    .line 266
    :cond_6e
    :goto_6e
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->clearTrack()V

    .line 267
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    .line 268
    const-string v5, "getProgress"

    invoke-static {v2, v5}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->longValue()J

    move-result-wide v14

    .line 269
    const-string v5, "isPlaying"

    invoke-static {v2, v5}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    .line 270
    const-class v16, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;

    monitor-enter v16

    .line 271
    :try_start_90
    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    cmp-long v5, v0, v5

    if-eqz v5, :cond_9c

    monitor-exit v16

    return-void

    .line 272
    :cond_9c
    move v5, v2

    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-object v6, v4, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->id:Ljava/lang/String;

    move v7, v5

    iget-object v5, v4, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->title:Ljava/lang/String;

    move-object v8, v6

    iget-object v6, v4, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    move v9, v7

    iget-object v7, v4, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->album:Ljava/lang/String;

    iget-wide v10, v4, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    move-object/from16 v17, v8

    move v4, v9

    move-wide v8, v10

    sget-wide v10, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->generation:J

    move-wide/from16 v18, v0

    move v0, v4

    move-object/from16 v4, v17

    invoke-direct/range {v2 .. v11}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJ)V

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    .line 274
    sput-wide v18, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    .line 275
    monitor-exit v16
    :try_end_bf
    .catchall {:try_start_90 .. :try_end_bf} :catchall_cb

    .line 276
    invoke-static {v14, v15, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->setPosition(JZ)V

    .line 278
    sget-boolean v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalAwaitProgress:Z

    if-nez v1, :cond_6d

    invoke-static {v12, v13, v14, v15, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->captureHistorical(JJZ)V

    goto :goto_6d

    .line 283
    :cond_ca
    :goto_ca
    return-void

    .line 275
    :catchall_cb
    move-exception v0

    :try_start_cc
    monitor-exit v16
    :try_end_cd
    .catchall {:try_start_cc .. :try_end_cd} :catchall_cb

    throw v0
.end method

.method static release(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V
    .registers 2

    .line 450
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->release(Lcom/hozonauto/netahome/dockcard/media/LyricHost;Z)V

    .line 451
    return-void
.end method

.method static release(Lcom/hozonauto/netahome/dockcard/media/LyricHost;Z)V
    .registers 3

    .line 454
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eq v0, p0, :cond_5

    return-void

    .line 455
    :cond_5
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->stop()V

    .line 456
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->clearTrack()V

    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->dispose(Z)V

    .line 457
    return-void
.end method

.method static render()V
    .registers 24

    .line 377
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->mainThread()Z

    move-result v0

    if-eqz v0, :cond_108

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-nez v0, :cond_c

    goto/16 :goto_108

    .line 378
    :cond_c
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->externalSelected()Z

    move-result v0

    if-eqz v0, :cond_24

    .line 379
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eqz v0, :cond_19

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->clearTrack()V

    .line 380
    :cond_19
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->present(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 381
    const/16 v0, 0xe

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(I)V

    .line 382
    return-void

    .line 384
    :cond_24
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->stop()V

    .line 385
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eqz v0, :cond_3a

    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-eqz v0, :cond_3a

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->clearTrack()V

    .line 386
    :cond_3a
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->ensureHistoricalProvider()V

    .line 387
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 388
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_5e

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    iget-wide v5, v2, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->lastReceivedMs:J

    sub-long v5, v0, v5

    const-wide/16 v7, 0x3a98

    cmp-long v2, v5, v7

    if-ltz v2, :cond_5e

    .line 389
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    iput-boolean v4, v2, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->closed:Z

    sput-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    sput-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    .line 390
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->restorePlayback()V

    .line 392
    :cond_5e
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    const/4 v5, -0x1

    if-eqz v2, :cond_72

    sget-wide v6, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeAtMs:J

    sub-long/2addr v0, v6

    const-wide/16 v6, 0x7530

    cmp-long v0, v0, v6

    if-ltz v0, :cond_72

    .line 393
    sput-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    sput v5, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeIndex:I

    sput-boolean v4, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->metadataFallback:Z

    .line 395
    :cond_72
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-eqz v0, :cond_79

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    goto :goto_7b

    :cond_79
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    .line 396
    :goto_7b
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->documentPositionNow()J

    move-result-wide v1

    .line 397
    if-nez v0, :cond_83

    move v6, v5

    goto :goto_8e

    :cond_83
    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-ne v0, v6, :cond_8a

    sget v6, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeIndex:I

    goto :goto_8e

    :cond_8a
    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->indexAt(J)I

    move-result v6

    .line 398
    :goto_8e
    sget-object v7, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    const-wide/16 v8, 0x0

    if-ne v0, v7, :cond_98

    sget-wide v10, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeDurationMs:J

    move-wide v15, v10

    goto :goto_ad

    .line 399
    :cond_98
    if-nez v0, :cond_9e

    const-wide/16 v10, 0x1f40

    :goto_9c
    move-wide v15, v10

    goto :goto_ad

    :cond_9e
    sget-object v7, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-nez v7, :cond_a4

    move-wide v10, v8

    goto :goto_a8

    :cond_a4
    sget-object v7, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v10, v7, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    :goto_a8
    invoke-virtual {v0, v6, v10, v11}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lineDuration(IJ)J

    move-result-wide v10

    goto :goto_9c

    .line 400
    :goto_ad
    sget-object v7, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-ne v0, v7, :cond_bf

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->positionNow()J

    move-result-wide v1

    sget-wide v10, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeLineProgressMs:J

    sub-long/2addr v1, v10

    invoke-static {v8, v9, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    move-wide/from16 v17, v8

    goto :goto_c8

    .line 401
    :cond_bf
    if-nez v0, :cond_c2

    goto :goto_c6

    :cond_c2
    invoke-virtual {v0, v6, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->elapsedInLine(IJ)J

    move-result-wide v8

    :goto_c6
    move-wide/from16 v17, v8

    .line 402
    :goto_c8
    const-class v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;

    monitor-enter v1

    .line 403
    :try_start_cb
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    const/4 v7, 0x0

    if-eqz v2, :cond_de

    sget-wide v8, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v10

    cmp-long v2, v8, v10

    if-nez v2, :cond_de

    move v2, v4

    goto :goto_df

    :cond_de
    move v2, v7

    .line 404
    :goto_df
    sget-object v12, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v2, :cond_e5

    move-object v13, v0

    goto :goto_e6

    :cond_e5
    move-object v13, v3

    :goto_e6
    if-eqz v2, :cond_ea

    move v14, v6

    goto :goto_eb

    :cond_ea
    move v14, v5

    :goto_eb
    sget-boolean v19, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    sget-wide v20, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->generation:J

    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->metadataFallback:Z

    if-nez v0, :cond_f9

    if-nez v2, :cond_f6

    goto :goto_f9

    :cond_f6
    move/from16 v22, v7

    goto :goto_fb

    :cond_f9
    :goto_f9
    move/from16 v22, v4

    :goto_fb
    sget-object v23, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-virtual/range {v12 .. v23}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->present(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;IJJZJZLcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Z

    .line 406
    monitor-exit v1
    :try_end_101
    .catchall {:try_start_cb .. :try_end_101} :catchall_105

    .line 407
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->scheduleExpiry()V

    .line 408
    return-void

    .line 406
    :catchall_105
    move-exception v0

    :try_start_106
    monitor-exit v1
    :try_end_107
    .catchall {:try_start_106 .. :try_end_107} :catchall_105

    throw v0

    .line 377
    :cond_108
    :goto_108
    return-void
.end method

.method private static restorePlayback()V
    .registers 2

    .line 372
    :try_start_0
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v0, :cond_7

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->refreshTrack()V
    :try_end_7
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_7} :catch_8
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_7} :catch_8

    .line 373
    :cond_7
    goto :goto_11

    :catch_8
    move-exception v0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->clearTrack()V

    const-string v1, "playback_restore"

    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 374
    :goto_11
    return-void
.end method

.method private static scheduleExpiry()V
    .registers 11

    .line 414
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->EXPIRY:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 415
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 416
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    const-wide v3, 0x7fffffffffffffffL

    if-eqz v2, :cond_20

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    iget-wide v5, v2, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->lastReceivedMs:J

    const-wide/16 v7, 0x3a98

    add-long/2addr v5, v7

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    goto :goto_21

    :cond_20
    move-wide v5, v3

    .line 417
    :goto_21
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-eqz v2, :cond_2e

    sget-wide v7, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeAtMs:J

    const-wide/16 v9, 0x7530

    add-long/2addr v7, v9

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    .line 418
    :cond_2e
    sget-boolean v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    if-eqz v2, :cond_4d

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-nez v2, :cond_4d

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-eqz v2, :cond_4d

    .line 419
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->documentPositionNow()J

    move-result-wide v7

    invoke-virtual {v2, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->nextChangeDelay(J)J

    move-result-wide v7

    .line 420
    cmp-long v2, v7, v3

    if-eqz v2, :cond_4d

    add-long/2addr v7, v0

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    .line 422
    :cond_4d
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v2, :cond_63

    cmp-long v2, v5, v3

    if-eqz v2, :cond_63

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->MAIN:Landroid/os/Handler;

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->EXPIRY:Ljava/lang/Runnable;

    const-wide/16 v7, 0x1

    sub-long/2addr v5, v0

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 423
    :cond_63
    return-void
.end method

.method private static setPosition(JZ)V
    .registers 5

    .line 312
    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    sput-wide p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->progressMs:J

    sput-boolean p2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p0

    sput-wide p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->positionAtMs:J

    .line 313
    return-void
.end method

.method static submit(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;JIIJLjava/lang/String;)Z
    .registers 26

    .line 331
    move-object/from16 v0, p0

    move/from16 v1, p3

    move/from16 v2, p4

    move-wide/from16 v3, p5

    const/4 v5, 0x0

    :try_start_9
    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v6, :cond_10

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->refreshTrack()V
    :try_end_10
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_9 .. :try_end_10} :catch_d6
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_10} :catch_d4

    .line 334
    :cond_10
    nop

    .line 335
    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v6, :cond_d3

    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    iget-object v6, v6, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v6}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v6

    if-eqz v6, :cond_d3

    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    if-ne v0, v6, :cond_d3

    iget-boolean v6, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->closed:Z

    if-nez v6, :cond_d3

    iget-object v6, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    sget-object v7, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-ne v6, v7, :cond_d3

    iget-wide v6, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->ingress:J

    sget-object v8, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    .line 336
    invoke-virtual {v8}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v8

    cmp-long v6, v6, v8

    if-eqz v6, :cond_3b

    goto/16 :goto_d3

    .line 337
    :cond_3b
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    iget-wide v8, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->lastReceivedMs:J

    sub-long/2addr v6, v8

    const-wide/16 v8, 0x3a98

    cmp-long v6, v6, v8

    if-ltz v6, :cond_4c

    .line 338
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->disconnect(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;)V

    return v5

    .line 340
    :cond_4c
    nop

    .line 341
    const/4 v6, 0x0

    const/4 v7, 0x1

    if-ne v1, v7, :cond_58

    .line 342
    invoke-static/range {p7 .. p7}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->parse(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    move-result-object v10

    .line 343
    if-nez v10, :cond_59

    return v5

    .line 341
    :cond_58
    move-object v10, v6

    .line 345
    :cond_59
    const-class v11, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;

    monitor-enter v11

    .line 346
    :try_start_5c
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    .line 347
    sget-object v14, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    if-ne v0, v14, :cond_ce

    iget-boolean v14, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->closed:Z

    if-nez v14, :cond_ce

    iget-object v14, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    sget-object v15, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-ne v14, v15, :cond_ce

    iget-wide v14, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->ingress:J

    sget-object v16, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual/range {v16 .. v16}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v16

    cmp-long v14, v14, v16

    if-nez v14, :cond_ce

    iget-wide v14, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->lastReceivedMs:J

    sub-long v14, v12, v14

    cmp-long v8, v14, v8

    if-ltz v8, :cond_83

    goto :goto_ce

    .line 349
    :cond_83
    move-wide/from16 v8, p1

    iput-wide v8, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->lastSequence:J

    iput-wide v12, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->lastReceivedMs:J

    .line 350
    const/4 v8, 0x4

    if-eq v1, v8, :cond_c3

    .line 351
    const/4 v9, 0x3

    if-ne v1, v7, :cond_92

    sput-object v10, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    goto :goto_96

    .line 352
    :cond_92
    if-ne v1, v9, :cond_96

    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    .line 353
    :cond_96
    :goto_96
    sget-wide v12, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->progressMs:J

    cmp-long v10, v3, v12

    const/4 v12, -0x1

    if-ltz v10, :cond_ad

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->positionNow()J

    move-result-wide v13

    sub-long v13, v3, v13

    invoke-static {v13, v14}, Ljava/lang/Math;->abs(J)J

    move-result-wide v13

    const-wide/16 v15, 0x1388

    cmp-long v10, v13, v15

    if-lez v10, :cond_b3

    .line 354
    :cond_ad
    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    sput v12, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeIndex:I

    sput-boolean v7, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->metadataFallback:Z

    .line 356
    :cond_b3
    if-ne v2, v7, :cond_b6

    move v5, v7

    :cond_b6
    invoke-static {v3, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->setPosition(JZ)V

    .line 357
    if-ne v2, v9, :cond_c3

    .line 358
    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    sput v12, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeIndex:I

    sput-boolean v7, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->metadataFallback:Z

    .line 361
    :cond_c3
    monitor-exit v11
    :try_end_c4
    .catchall {:try_start_5c .. :try_end_c4} :catchall_d0

    .line 362
    if-ne v1, v8, :cond_ca

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->disconnect(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;)V

    return v7

    .line 363
    :cond_ca
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    return v7

    .line 348
    :cond_ce
    :goto_ce
    :try_start_ce
    monitor-exit v11

    return v5

    .line 361
    :catchall_d0
    move-exception v0

    monitor-exit v11
    :try_end_d2
    .catchall {:try_start_ce .. :try_end_d2} :catchall_d0

    throw v0

    .line 336
    :cond_d3
    :goto_d3
    return v5

    .line 332
    :catch_d4
    move-exception v0

    goto :goto_d7

    :catch_d6
    move-exception v0

    .line 333
    :goto_d7
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->clearTrack()V

    const-string v1, "provider_track"

    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    return v5
.end method
