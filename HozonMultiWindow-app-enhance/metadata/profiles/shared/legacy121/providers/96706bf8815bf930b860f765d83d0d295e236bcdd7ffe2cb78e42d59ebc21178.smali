.class public final Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;
.super Ljava/lang/Object;
.source "McLyricEngine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;,
        Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;,
        Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;,
        Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;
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

.field private static confirmedPause:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

.field private static confirmedPauseSelection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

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

.field private static pausedDisplay:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;

.field private static pendingNative:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;

.field private static pendingState:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;

.field private static playing:Z

.field private static positionAtMs:J

.field private static progressMs:J

.field private static providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

.field private static providerDocumentPresented:Z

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

    .line 25
    const/4 v0, -0x1

    sput v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeIndex:I

    .line 28
    const-wide/16 v0, -0x1

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalAttempt:J

    .line 29
    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalProgressReceiptMs:J

    .line 35
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$1;

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$1;-><init>()V

    invoke-direct {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;-><init>(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$PlaybackReader;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->HISTORICAL:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    .line 42
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$2;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$2;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INVALIDATE:Ljava/lang/Runnable;

    .line 50
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$3;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$3;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->APPLY_NATIVE:Ljava/lang/Runnable;

    .line 80
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$4;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$4;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->EXPIRY:Ljava/lang/Runnable;

    .line 83
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$5;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$5;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->APPLY_STATE:Ljava/lang/Runnable;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 116
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static acceptNative(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;I)V
    .registers 8

    .line 331
    if-nez p0, :cond_6

    .line 333
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    return-void

    .line 335
    :cond_6
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 336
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

    .line 337
    :goto_1f
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 338
    sget v4, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeIndex:I

    if-ne v4, p1, :cond_33

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_55

    .line 339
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

    .line 340
    :cond_4d
    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeLineAtMs:J

    .line 341
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->positionNow()J

    move-result-wide v2

    sput-wide v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeLineProgressMs:J

    .line 343
    :cond_55
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    sput p1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeIndex:I

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeAtMs:J

    .line 344
    const/4 p0, 0x0

    sput-boolean p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->metadataFallback:Z

    .line 345
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    .line 346
    return-void
.end method

.method public static acceptNativeMetadataPause(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)V
    .registers 10

    .line 232
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->mainThread()Z

    move-result v0

    const/16 v1, 0xa

    const/16 v2, 0x26

    if-eqz v0, :cond_19e

    if-eqz p0, :cond_19e

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v0, :cond_19e

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2000(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    move-result-object v3

    if-ne v0, v3, :cond_19e

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    .line 233
    invoke-virtual {v0}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_19e

    .line 234
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2100(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_19e

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->permitsAnonymousOem()Z

    move-result v0

    if-eqz v0, :cond_19e

    .line 235
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2200(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)J

    move-result-wide v3

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-nez v0, :cond_19e

    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalAwaitProgress:Z

    if-eqz v0, :cond_46

    goto/16 :goto_19e

    .line 240
    :cond_46
    :try_start_46
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2400(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)J

    move-result-wide v5

    sub-long/2addr v3, v5

    .line 241
    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-ltz v0, :cond_184

    const-wide/16 v7, 0x1388

    cmp-long v0, v3, v7

    if-gtz v0, :cond_184

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->source()I

    move-result v0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2500(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v3

    iget v3, v3, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-eq v0, v3, :cond_69

    goto/16 :goto_184

    .line 244
    :cond_69
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->refreshTrack()V

    .line 245
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2500(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v0

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->media(I)Ljava/lang/Object;

    move-result-object v0

    .line 246
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eqz v3, :cond_17a

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2500(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v3

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-virtual {v3, v4}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->sameSong(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Z

    move-result v3

    if-eqz v3, :cond_17a

    if-eqz v0, :cond_17a

    .line 247
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2500(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v3

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2500(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v4

    iget v4, v4, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    invoke-static {v4, v0, v5, v6}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->track(ILjava/lang/Object;J)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->sameSong(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Z

    move-result v3

    if-eqz v3, :cond_17a

    const-string v3, "getProgress"

    .line 248
    invoke-static {v0, v3}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->longValue()J

    move-result-wide v3

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2600(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)J

    move-result-wide v5

    cmp-long v3, v3, v5

    if-nez v3, :cond_17a

    const-string v3, "getNewPlayState"

    .line 249
    invoke-static {v0, v3}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2700(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)I

    move-result v4

    if-ne v3, v4, :cond_17a

    .line 250
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2500(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v3

    iget v3, v3, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    const-string v4, "isPlaying"

    .line 251
    invoke-static {v0, v4}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2700(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)I

    move-result v4

    .line 250
    invoke-static {v3, v0, v4}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeMetadataPaused(IZI)Z

    move-result v0

    if-nez v0, :cond_e0

    goto/16 :goto_17a

    .line 254
    :cond_e0
    const-class v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;

    monitor-enter v0
    :try_end_e3
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_46 .. :try_end_e3} :catch_18e
    .catch Ljava/lang/RuntimeException; {:try_start_46 .. :try_end_e3} :catch_18c

    .line 255
    :try_start_e3
    sget-wide v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2200(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)J

    move-result-wide v5

    cmp-long v3, v3, v5

    if-nez v3, :cond_16e

    sget-wide v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    cmp-long v3, v3, v5

    if-nez v3, :cond_16e

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    .line 256
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2000(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    move-result-object v4

    if-ne v3, v4, :cond_16e

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2100(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v3

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v3

    if-eqz v3, :cond_16e

    sget-boolean v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalAwaitProgress:Z

    if-eqz v3, :cond_110

    goto :goto_16e

    .line 260
    :cond_110
    const/4 v1, 0x1

    sput-boolean v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->explicitPlayback:Z

    .line 261
    const/4 v3, 0x0

    sput-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPause:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    sput-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPauseSelection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 262
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2600(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)J

    move-result-wide v3

    const/4 v5, 0x0

    invoke-static {v3, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->setPosition(JZ)V

    .line 263
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2400(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)J

    move-result-wide v3

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2600(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)J

    move-result-wide v6

    invoke-static {v3, v4, v6, v7, v5}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->captureHistorical(JJZ)V

    .line 264
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    if-eqz v3, :cond_169

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-ne v3, v4, :cond_169

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget v3, v3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->state:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_169

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide v3, v3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->observedElapsedMs:J

    .line 266
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2400(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)J

    move-result-wide v5

    cmp-long v3, v3, v5

    if-nez v3, :cond_169

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide v3, v3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->positionMs:J

    .line 267
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2600(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)J

    move-result-wide v5

    cmp-long v3, v3, v5

    if-nez v3, :cond_169

    .line 268
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    sput-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPause:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2100(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v3

    sput-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPauseSelection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 269
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v3

    invoke-static {v2, v1, v3}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->repair(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 271
    :cond_169
    monitor-exit v0
    :try_end_16a
    .catchall {:try_start_e3 .. :try_end_16a} :catchall_177

    .line 272
    :try_start_16a
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V
    :try_end_16d
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_16a .. :try_end_16d} :catch_18e
    .catch Ljava/lang/RuntimeException; {:try_start_16a .. :try_end_16d} :catch_18c

    .line 276
    goto :goto_19d

    .line 258
    :cond_16e
    :goto_16e
    :try_start_16e
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2300(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v3

    invoke-static {v2, v1, v3}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->repair(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    monitor-exit v0

    return-void

    .line 271
    :catchall_177
    move-exception v1

    monitor-exit v0
    :try_end_179
    .catchall {:try_start_16e .. :try_end_179} :catchall_177

    :try_start_179
    throw v1

    .line 252
    :cond_17a
    :goto_17a
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2300(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v0

    const/16 v1, 0x11

    invoke-static {v2, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->repair(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return-void

    .line 242
    :cond_184
    :goto_184
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2300(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v0

    invoke-static {v2, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->repair(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V
    :try_end_18b
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_179 .. :try_end_18b} :catch_18e
    .catch Ljava/lang/RuntimeException; {:try_start_179 .. :try_end_18b} :catch_18c

    return-void

    .line 273
    :catch_18c
    move-exception v0

    goto :goto_18f

    :catch_18e
    move-exception v0

    .line 274
    :goto_18f
    const/16 v1, 0xf

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2300(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p0

    invoke-static {v2, v1, p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->repair(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 275
    const-string p0, "metadata_pause_apply"

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 277
    :goto_19d
    return-void

    .line 236
    :cond_19e
    :goto_19e
    if-eqz p0, :cond_1a7

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2300(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p0

    invoke-static {v2, v1, p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->repair(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 237
    :cond_1a7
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

.method static synthetic access$1000()Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;
    .registers 1

    .line 12
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pendingState:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;

    return-object v0
.end method

.method static synthetic access$1002(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;)Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;
    .registers 1

    .line 12
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pendingState:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;

    return-object p0
.end method

.method static synthetic access$1100()Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;
    .registers 1

    .line 12
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->retainedPause()Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1200(J)Z
    .registers 2

    .line 12
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pausedDocumentAt(J)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1302(Z)Z
    .registers 1

    .line 12
    sput-boolean p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->explicitPlayback:Z

    return p0
.end method

.method static synthetic access$1400(I)V
    .registers 1

    .line 12
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->invalidatePausedDisplay(I)V

    return-void
.end method

.method static synthetic access$1502(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;
    .registers 1

    .line 12
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPause:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    return-object p0
.end method

.method static synthetic access$1602(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;
    .registers 1

    .line 12
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPauseSelection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    return-object p0
.end method

.method static synthetic access$1700(JZ)V
    .registers 3

    .line 12
    invoke-static {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->setPosition(JZ)V

    return-void
.end method

.method static synthetic access$1800(JJZ)V
    .registers 5

    .line 12
    invoke-static {p0, p1, p2, p3, p4}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->captureHistorical(JJZ)V

    return-void
.end method

.method static synthetic access$200()J
    .registers 2

    .line 12
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    return-wide v0
.end method

.method static synthetic access$2802(J)J
    .registers 2

    .line 12
    sput-wide p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalProgressReceiptMs:J

    return-wide p0
.end method

.method static synthetic access$2900()Lcom/hozonauto/netahome/dockcard/media/LyricDocument;
    .registers 1

    .line 12
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    return-object v0
.end method

.method static synthetic access$300()Ljava/util/concurrent/atomic/AtomicLong;
    .registers 1

    .line 12
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    return-object v0
.end method

.method static synthetic access$3000()J
    .registers 2

    .line 12
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->progressMs:J

    return-wide v0
.end method

.method static synthetic access$400()Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;
    .registers 1

    .line 12
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    return-object v0
.end method

.method static synthetic access$500(I)V
    .registers 1

    .line 12
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->clearTrack(I)V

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

.method static synthetic access$900()J
    .registers 2

    .line 12
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->positionNow()J

    move-result-wide v0

    return-wide v0
.end method

.method public static afterHostUpdate(Ljava/lang/Object;)V
    .registers 2

    .line 139
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->mainThread()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 140
    :cond_7
    :try_start_7
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-nez v0, :cond_15

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->attached(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->unattached()V
    :try_end_14
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_7 .. :try_end_14} :catch_1a
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_14} :catch_1a

    return-void

    .line 141
    :cond_15
    nop

    .line 142
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->bind(Ljava/lang/Object;)V

    .line 143
    return-void

    .line 141
    :catch_1a
    move-exception p0

    const-string v0, "host_attach"

    invoke-static {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static beforeHostUpdate(Ljava/lang/Object;)V
    .registers 2

    .line 135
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

    .line 136
    :cond_19
    return-void
.end method

.method public static bind(Ljava/lang/Object;)V
    .registers 2

    .line 120
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->mainThread()Z

    move-result v0

    if-eqz v0, :cond_4a

    if-eqz p0, :cond_4a

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_4a

    .line 121
    :cond_f
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->startup()V

    .line 123
    :try_start_12
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v0, :cond_25

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p0, :cond_25

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->release(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 124
    :cond_25
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-nez v0, :cond_30

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    .line 125
    :cond_30
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->refreshTrack()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V
    :try_end_36
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_12 .. :try_end_36} :catch_37
    .catch Ljava/lang/RuntimeException; {:try_start_12 .. :try_end_36} :catch_37

    .line 130
    goto :goto_49

    .line 126
    :catch_37
    move-exception p0

    .line 127
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v0, :cond_41

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->release(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 128
    :cond_41
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->failed()V

    .line 129
    const-string v0, "bind"

    invoke-static {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 131
    :goto_49
    return-void

    .line 120
    :cond_4a
    :goto_4a
    return-void
.end method

.method private static captureHistorical(JJZ)V
    .registers 15

    .line 715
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

    .line 718
    :cond_3d
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    sget-wide v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalObservation:J

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    sput-wide v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalObservation:J

    .line 719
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

    .line 720
    return-void

    .line 717
    :cond_56
    :goto_56
    return-void
.end method

.method public static captureNativeMetadataPause(Ljava/lang/Object;JLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;
    .registers 21

    .line 206
    move-object/from16 v0, p0

    move-object/from16 v3, p3

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    .line 207
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4

    const-wide/16 v6, 0x1

    add-long v8, v4, v6

    .line 208
    const/4 v12, 0x0

    if-eqz v2, :cond_ce

    if-eqz v0, :cond_ce

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v1

    if-eqz v1, :cond_ce

    .line 209
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->permitsAnonymousOem()Z

    move-result v1

    if-nez v1, :cond_23

    goto/16 :goto_ce

    .line 211
    :cond_23
    :try_start_23
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sub-long v4, v4, p1

    .line 212
    const-string v1, "getSourceType"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 213
    const-string v10, "isPlayState"

    invoke-static {v0, v10}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Boolean;

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v10

    .line 214
    const-string v11, "getNewPlayState"

    invoke-static {v0, v11}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    .line 215
    const/4 v13, 0x1

    if-lt v1, v13, :cond_c4

    const/16 v13, 0xa

    if-gt v1, v13, :cond_c4

    iget v13, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    if-eqz v13, :cond_5c

    iget v13, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    if-ne v13, v1, :cond_c4

    :cond_5c
    const-wide/16 v13, 0x0

    cmp-long v15, v4, v13

    if-ltz v15, :cond_c4

    const-wide/16 v15, 0x1388

    cmp-long v4, v4, v15

    if-gtz v4, :cond_c4

    .line 217
    invoke-static {v1, v10, v11}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeMetadataPaused(IZI)Z

    move-result v4

    if-nez v4, :cond_6f

    goto :goto_c4

    .line 218
    :cond_6f
    invoke-static {v1, v0, v13, v14}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->track(ILjava/lang/Object;J)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v1

    .line 219
    const-string v4, "getProgress"

    invoke-static {v0, v4}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->longValue()J

    move-result-wide v4

    .line 220
    if-eqz v1, :cond_c3

    cmp-long v10, v4, v13

    if-ltz v10, :cond_c3

    move-wide v15, v6

    iget-wide v6, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    cmp-long v6, v6, v13

    if-lez v6, :cond_92

    iget-wide v6, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    cmp-long v6, v4, v6

    if-gez v6, :cond_c3

    :cond_92
    const-string v6, "getDuration"

    .line 221
    invoke-static {v0, v6}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->longValue()J

    move-result-wide v6

    cmp-long v0, v6, v13

    if-ltz v0, :cond_c3

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    .line 222
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v6

    add-long/2addr v6, v15

    cmp-long v0, v8, v6

    if-eqz v0, :cond_ae

    goto :goto_c3

    .line 223
    :cond_ae
    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v0

    const/16 v6, 0x26

    const/4 v7, 0x0

    invoke-static {v6, v7, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->repair(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 224
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;

    move v10, v11

    const/4 v11, 0x0

    move-wide v6, v4

    move-wide/from16 v4, p1

    invoke-direct/range {v0 .. v11}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;-><init>(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/LyricHost;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JJJILcom/hozonauto/netahome/dockcard/media/McLyricEngine$1;)V
    :try_end_c2
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_23 .. :try_end_c2} :catch_c7
    .catch Ljava/lang/RuntimeException; {:try_start_23 .. :try_end_c2} :catch_c5

    return-object v0

    .line 222
    :cond_c3
    :goto_c3
    return-object v12

    .line 217
    :cond_c4
    :goto_c4
    return-object v12

    .line 225
    :catch_c5
    move-exception v0

    goto :goto_c8

    :catch_c7
    move-exception v0

    .line 226
    :goto_c8
    const-string v1, "metadata_pause_capture"

    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v12

    .line 209
    :cond_ce
    :goto_ce
    return-object v12
.end method

.method private static clearTrack(I)V
    .registers 6

    .line 417
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v0, :cond_12

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    iput p0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->lastClear:I

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    const/16 v0, 0x10

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->display:I

    .line 418
    :cond_12
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    const/4 v0, 0x0

    if-eqz p0, :cond_22

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p0

    const/16 v1, 0x17

    invoke-static {v1, v0, p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 419
    :cond_22
    sget-wide v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->generation:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    sput-wide v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->generation:J

    .line 420
    const/4 p0, 0x0

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    const-wide/16 v1, -0x1

    sput-wide v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    sput-wide v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalAttempt:J

    .line 421
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    const/4 v1, -0x1

    sput v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeIndex:I

    .line 422
    sput-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocumentPresented:Z

    const/16 v1, 0x11

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->invalidatePausedDisplay(I)V

    .line 423
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPause:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPauseSelection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 424
    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->progressMs:J

    sput-wide v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->positionAtMs:J

    sput-wide v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeAtMs:J

    sput-wide v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeLineAtMs:J

    .line 425
    sput-wide v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeLineProgressMs:J

    const-wide/16 v1, 0x1f40

    sput-wide v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeDurationMs:J

    sput-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    .line 426
    sput-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->explicitPlayback:Z

    const/4 v0, 0x1

    sput-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->metadataFallback:Z

    .line 427
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    if-eqz v1, :cond_65

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    iput-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->closed:Z

    .line 428
    :cond_65
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    .line 429
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->HISTORICAL:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->stop()V

    .line 430
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->EXPIRY:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 431
    const-class v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;

    monitor-enter v0

    .line 432
    :try_start_76
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pendingState:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;

    .line 433
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->APPLY_STATE:Ljava/lang/Runnable;

    invoke-virtual {p0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->APPLY_NATIVE:Ljava/lang/Runnable;

    invoke-virtual {p0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 434
    monitor-exit v0
    :try_end_89
    .catchall {:try_start_76 .. :try_end_89} :catchall_9a

    .line 435
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz p0, :cond_99

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restore()V

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear()V

    .line 436
    :cond_99
    return-void

    .line 434
    :catchall_9a
    move-exception p0

    :try_start_9b
    monitor-exit v0
    :try_end_9c
    .catchall {:try_start_9b .. :try_end_9c} :catchall_9a

    throw p0
.end method

.method static connect(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;
    .registers 6

    .line 454
    :try_start_0
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v0, :cond_7

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->refreshTrack()V
    :try_end_7
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_7} :catch_62

    .line 455
    :cond_7
    nop

    .line 456
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v0, :cond_5a

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_5a

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eqz v0, :cond_5a

    .line 458
    const-class v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;

    monitor-enter v0

    .line 459
    :try_start_1d
    sget-wide v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    cmp-long v1, v1, v3

    if-nez v1, :cond_4f

    .line 460
    const/16 v1, 0x10

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->invalidatePausedDisplay(I)V

    const/4 v1, 0x0

    sput-boolean v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocumentPresented:Z

    .line 461
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    if-eqz v1, :cond_3d

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->closed:Z

    const/4 v1, 0x0

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    .line 462
    :cond_3d
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    sget-wide v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    invoke-direct {v1, p0, v2, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;-><init>(Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;J)V

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    .line 463
    monitor-exit v0
    :try_end_49
    .catchall {:try_start_1d .. :try_end_49} :catchall_57

    .line 464
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->scheduleExpiry()V

    .line 465
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    return-object p0

    .line 459
    :cond_4f
    :try_start_4f
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v1, "Ingress changed"

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 463
    :catchall_57
    move-exception p0

    monitor-exit v0
    :try_end_59
    .catchall {:try_start_4f .. :try_end_59} :catchall_57

    throw p0

    .line 457
    :cond_5a
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "No attached current track"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 455
    :catch_62
    move-exception p0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Unavailable host track"

    invoke-direct {v0, v1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method static diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 8

    .line 752
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 753
    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->lastDiagnosticMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1388

    cmp-long v2, v2, v4

    if-gez v2, :cond_f

    return-void

    .line 754
    :cond_f
    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->lastDiagnosticMs:J

    .line 756
    :try_start_11
    const-string v0, "music"

    const-string v1, "McLyricEngine"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, ":"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    const/4 v2, 0x5

    invoke-static {v2, v0, v1, p0, p1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssSystemLog(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)Z
    :try_end_39
    .catchall {:try_start_11 .. :try_end_39} :catchall_3a

    goto :goto_3b

    :catchall_3a
    move-exception p0

    .line 757
    :goto_3b
    return-void
.end method

.method static disconnect(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;)V
    .registers 3

    .line 509
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->closed:Z

    .line 510
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    const/16 v1, 0x10

    if-ne p0, v0, :cond_1b

    .line 511
    const/4 p0, 0x0

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    const/4 p0, 0x0

    sput-boolean p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocumentPresented:Z

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->invalidatePausedDisplay(I)V

    .line 512
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->restorePlayback()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    goto :goto_2e

    .line 513
    :cond_1b
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pausedDisplay:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;

    if-eqz v0, :cond_2e

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pausedDisplay:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;->owner:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    if-ne v0, p0, :cond_2e

    .line 514
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->invalidatePausedDisplay(I)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->restorePlayback()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    .line 516
    :cond_2e
    :goto_2e
    return-void
.end method

.method private static displayDocument()Lcom/hozonauto/netahome/dockcard/media/LyricDocument;
    .registers 2

    .line 622
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->retainedPause()Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;

    move-result-object v0

    .line 623
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-eqz v1, :cond_b

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    goto :goto_18

    :cond_b
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-eqz v1, :cond_12

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    goto :goto_18

    .line 624
    :cond_12
    if-nez v0, :cond_16

    const/4 v0, 0x0

    goto :goto_18

    :cond_16
    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    .line 623
    :goto_18
    return-object v0
.end method

.method private static documentPositionNow()J
    .registers 6

    .line 733
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->positionNow()J

    move-result-wide v0

    .line 735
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

    .line 736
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

    .line 723
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v0, :cond_65

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_65

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eqz v0, :cond_65

    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalAwaitProgress:Z

    if-nez v0, :cond_65

    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    .line 724
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_65

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    if-eqz v0, :cond_65

    .line 725
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->retainedPause()Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;

    move-result-object v0

    if-nez v0, :cond_65

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->HISTORICAL:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    .line 726
    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->runningFor(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Z

    move-result v0

    if-nez v0, :cond_65

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    if-eqz v0, :cond_40

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    iget-boolean v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->closed:Z

    if-eqz v0, :cond_65

    :cond_40
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalAttempt:J

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide v2, v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->sequence:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_4b

    goto :goto_65

    .line 728
    :cond_4b
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->sequence:J

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalAttempt:J

    .line 729
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->HISTORICAL:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->start(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V

    .line 730
    return-void

    .line 727
    :cond_65
    :goto_65
    return-void
.end method

.method public static guardProgressTask(Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .registers 13

    .line 281
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    .line 282
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    .line 283
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    .line 284
    const-wide/16 v7, -0x1

    const/4 v11, 0x0

    const/4 v0, 0x2

    const/4 v4, -0x1

    move-wide v9, v5

    const-wide/16 v5, -0x1

    invoke-static/range {v0 .. v11}, Lcom/hozonauto/netahome/dockcard/media/AnonymousOemDiagnostics;->record(IJLcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;IJJJZ)V

    .line 285
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$6;

    move-object v4, p0

    move-wide v5, v9

    invoke-direct/range {v0 .. v6}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$6;-><init>(JLcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Ljava/lang/Runnable;J)V

    return-object v0
.end method

.method static healthChanged()V
    .registers 1

    .line 633
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v0, :cond_b

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->changed()V

    :cond_b
    return-void
.end method

.method static healthState(Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;)V
    .registers 7

    .line 635
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->diagnosticState(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)[J

    move-result-object v0

    .line 636
    const/4 v1, 0x0

    aget-wide v2, v0, v1

    long-to-int v2, v2

    iput v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->capabilityState:I

    const/4 v2, 0x1

    aget-wide v3, v0, v2

    iput-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->factsGeneration:J

    const/4 v3, 0x2

    aget-wide v4, v0, v3

    iput-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->statusGeneration:J

    .line 637
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->externalSelected()Z

    move-result v0

    if-eqz v0, :cond_22

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->healthState(Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;)V

    return-void

    .line 638
    :cond_22
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    if-nez v0, :cond_2c

    move v0, v1

    goto :goto_2d

    :cond_2c
    move v0, v2

    :goto_2d
    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->route:I

    .line 639
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    .line 640
    if-nez v0, :cond_38

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->current()Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v4

    goto :goto_3c

    :cond_38
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v4

    :goto_3c
    iput-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 641
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->readiness(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)I

    move-result v4

    iput v4, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->metadata:I

    .line 642
    if-nez v0, :cond_48

    move v0, v2

    goto :goto_4f

    :cond_48
    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    if-eqz v0, :cond_4e

    const/4 v0, 0x3

    goto :goto_4f

    :cond_4e
    move v0, v3

    :goto_4f
    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->playback:I

    .line 643
    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalAwaitProgress:Z

    if-eqz v0, :cond_57

    const/4 v1, 0x6

    goto :goto_68

    :cond_57
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    if-nez v0, :cond_5c

    goto :goto_68

    .line 644
    :cond_5c
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->observedElapsedMs:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    invoke-static {v0, v1, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->age(JJ)I

    move-result v1

    :goto_68
    iput v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->sampleAge:I

    .line 645
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->HISTORICAL:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-virtual {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->healthState(Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;)V

    .line 646
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->displayDocument()Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    move-result-object v0

    .line 647
    if-eqz v0, :cond_8b

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-ne v0, v1, :cond_7a

    goto :goto_7b

    :cond_7a
    move v2, v3

    :goto_7b
    iput v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->document:I

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->bucket(I)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->rows:I

    .line 648
    :cond_8b
    return-void
.end method

.method private static invalidatePausedDisplay(I)V
    .registers 3

    .line 603
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pausedDisplay:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;

    .line 604
    if-eqz v0, :cond_b

    const/16 v1, 0x28

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v1, p0, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->repair(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 605
    :cond_b
    const/4 p0, 0x0

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pausedDisplay:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;

    .line 606
    return-void
.end method

.method private static mainThread()Z
    .registers 2

    .line 749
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

.method private static nativeMetadataPaused(IZI)Z
    .registers 3

    .line 200
    if-nez p1, :cond_15

    const/4 p1, 0x5

    if-eq p0, p1, :cond_10

    const/4 p1, 0x6

    if-eq p0, p1, :cond_10

    const/16 p1, 0x9

    if-eq p0, p1, :cond_10

    const/16 p1, 0xa

    if-ne p0, p1, :cond_13

    :cond_10
    const/4 p0, 0x2

    if-ne p2, p0, :cond_15

    :cond_13
    const/4 p0, 0x1

    goto :goto_16

    :cond_15
    const/4 p0, 0x0

    :goto_16
    return p0
.end method

.method public static onMetadataChanged(I)V
    .registers 2

    .line 304
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->mainThread()Z

    move-result v0

    if-eqz v0, :cond_24

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-nez v0, :cond_b

    goto :goto_24

    .line 306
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

    .line 309
    :cond_17
    goto :goto_23

    .line 307
    :catch_18
    move-exception p0

    .line 308
    const/16 v0, 0x9

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->clearTrack(I)V

    const-string v0, "metadata"

    invoke-static {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 310
    :goto_23
    return-void

    .line 304
    :cond_24
    :goto_24
    return-void
.end method

.method public static onMetadataRemoved(I)V
    .registers 2

    .line 313
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->mainThread()Z

    move-result v0

    if-eqz v0, :cond_17

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eqz v0, :cond_17

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-ne v0, p0, :cond_17

    const/4 p0, 0x4

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->clearTrack(I)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    .line 314
    :cond_17
    return-void
.end method

.method public static declared-synchronized onNativeIngress()V
    .registers 3

    const-class v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;

    monitor-enter v0

    .line 176
    :try_start_3
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 177
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->HISTORICAL:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->cancelPending()V

    .line 178
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->MAIN:Landroid/os/Handler;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INVALIDATE:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->MAIN:Landroid/os/Handler;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INVALIDATE:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_1d

    .line 179
    monitor-exit v0

    return-void

    .line 175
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

    .line 377
    const/4 v0, 0x0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->source(I)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v1

    const/16 v2, 0x1a

    invoke-static {v2, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 378
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    .line 379
    if-eqz v0, :cond_30

    iget v1, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-eq v1, p0, :cond_13

    goto :goto_30

    .line 380
    :cond_13
    const-class v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;

    monitor-enter v1

    .line 381
    :try_start_16
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;

    invoke-direct {v2, v0, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;-><init>(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;IZ)V

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pendingState:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;

    .line 382
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->MAIN:Landroid/os/Handler;

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->APPLY_STATE:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 383
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->MAIN:Landroid/os/Handler;

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->APPLY_STATE:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 384
    monitor-exit v1

    .line 385
    return-void

    .line 384
    :catchall_2d
    move-exception p0

    monitor-exit v1
    :try_end_2f
    .catchall {:try_start_16 .. :try_end_2f} :catchall_2d

    throw p0

    .line 379
    :cond_30
    :goto_30
    return-void
.end method

.method public static onProgress(I)V
    .registers 22

    .line 349
    move/from16 v0, p0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->mainThread()Z

    move-result v1

    if-eqz v1, :cond_b4

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v1, :cond_b4

    if-gez v0, :cond_10

    goto/16 :goto_b4

    .line 351
    :cond_10
    :try_start_10
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->refreshTrack()V

    .line 352
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-nez v1, :cond_18

    return-void

    .line 353
    :cond_18
    sget-wide v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalProgressReceiptMs:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-ltz v1, :cond_23

    .line 354
    sget-wide v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalProgressReceiptMs:J

    goto :goto_27

    :cond_23
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    :goto_27
    move-wide v14, v1

    .line 355
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sub-long/2addr v1, v14

    .line 356
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->retainedPause()Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;

    move-result-object v5

    .line 357
    sget-boolean v6, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    const-wide/16 v17, 0x1388

    if-nez v6, :cond_47

    cmp-long v6, v1, v3

    if-ltz v6, :cond_3f

    cmp-long v6, v1, v17

    if-lez v6, :cond_47

    :cond_3f
    int-to-long v6, v0

    invoke-static {v6, v7}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pausedDocumentAt(J)Z

    move-result v6

    if-eqz v6, :cond_47

    return-void

    .line 358
    :cond_47
    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    .line 360
    int-to-long v10, v0

    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    if-eqz v0, :cond_51

    move-wide v3, v1

    :cond_51
    add-long/2addr v3, v10

    .line 361
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->positionNow()J

    move-result-wide v12

    .line 362
    sget-wide v6, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->progressMs:J

    cmp-long v0, v3, v6

    const/16 v19, 0x0

    const/16 v20, 0x1

    if-ltz v0, :cond_6e

    sub-long v6, v3, v12

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(J)J

    move-result-wide v6

    cmp-long v0, v6, v17

    if-lez v0, :cond_6b

    goto :goto_6e

    :cond_6b
    move/from16 v16, v19

    goto :goto_70

    :cond_6e
    :goto_6e
    move/from16 v16, v20

    .line 363
    :goto_70
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v6

    sget-object v8, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    const/4 v9, -0x1

    move-object v0, v5

    const/4 v5, 0x3

    invoke-static/range {v5 .. v16}, Lcom/hozonauto/netahome/dockcard/media/AnonymousOemDiagnostics;->record(IJLcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;IJJJZ)V

    .line 364
    if-eqz v16, :cond_88

    .line 365
    const/4 v5, 0x0

    sput-object v5, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    const/4 v5, -0x1

    sput v5, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeIndex:I

    .line 366
    sput-boolean v20, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->metadataFallback:Z

    .line 368
    :cond_88
    sput-boolean v19, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalAwaitProgress:Z

    .line 369
    if-eqz v0, :cond_9a

    sget-boolean v5, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    if-nez v5, :cond_9a

    iget-wide v5, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;->progressMs:J

    cmp-long v0, v10, v5

    if-nez v0, :cond_9a

    cmp-long v0, v1, v17

    if-lez v0, :cond_9f

    :cond_9a
    const/16 v0, 0x10

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->invalidatePausedDisplay(I)V

    .line 370
    :cond_9f
    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    invoke-static {v3, v4, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->setPosition(JZ)V

    .line 371
    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    invoke-static {v14, v15, v10, v11, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->captureHistorical(JJZ)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V
    :try_end_ac
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_10 .. :try_end_ac} :catch_ad
    .catch Ljava/lang/RuntimeException; {:try_start_10 .. :try_end_ac} :catch_ad

    .line 372
    goto :goto_b3

    :catch_ad
    move-exception v0

    const-string v1, "progress"

    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 373
    :goto_b3
    return-void

    .line 349
    :cond_b4
    :goto_b4
    return-void
.end method

.method public static onSeek(II)V
    .registers 14

    .line 318
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->mainThread()Z

    move-result v0

    if-eqz v0, :cond_51

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eqz v0, :cond_51

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-ne v0, p0, :cond_51

    if-gez p1, :cond_13

    goto :goto_51

    .line 319
    :cond_13
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    int-to-long v5, p1

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->positionNow()J

    move-result-wide v7

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    const/4 v11, 0x1

    const/4 v0, 0x4

    const/4 v4, -0x1

    invoke-static/range {v0 .. v11}, Lcom/hozonauto/netahome/dockcard/media/AnonymousOemDiagnostics;->record(IJLcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;IJJJZ)V

    .line 320
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->HISTORICAL:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->cancelPending()V

    .line 321
    sget-boolean p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    .line 322
    const/4 p1, 0x1

    sput-boolean p1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalAwaitProgress:Z

    .line 323
    const/4 p1, 0x5

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->clearTrack(I)V

    .line 324
    :try_start_3d
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->refreshTrack()V
    :try_end_40
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_3d .. :try_end_40} :catch_43
    .catch Ljava/lang/RuntimeException; {:try_start_3d .. :try_end_40} :catch_41

    .line 325
    goto :goto_4a

    :catch_41
    move-exception v0

    goto :goto_44

    :catch_43
    move-exception v0

    :goto_44
    move-object p1, v0

    const-string v0, "historical_seek"

    invoke-static {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 327
    :goto_4a
    invoke-static {v5, v6, p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->setPosition(JZ)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    .line 328
    return-void

    .line 318
    :cond_51
    :goto_51
    return-void
.end method

.method public static onSourceChanged(I)V
    .registers 2

    .line 147
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->mainThread()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 148
    :cond_7
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eqz v0, :cond_18

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-eq v0, p0, :cond_18

    const/4 p0, 0x0

    sput-boolean p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalAwaitProgress:Z

    const/4 p0, 0x3

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->clearTrack(I)V

    .line 149
    :cond_18
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    .line 150
    return-void
.end method

.method private static pauseDocumentAvailable()Z
    .registers 7

    .line 596
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-eqz v0, :cond_54

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->plain()Z

    move-result v0

    if-eqz v0, :cond_10

    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocumentPresented:Z

    if-nez v0, :cond_52

    :cond_10
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    .line 597
    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->timed()Z

    move-result v0

    if-eqz v0, :cond_54

    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocumentPresented:Z

    if-nez v0, :cond_52

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-nez v0, :cond_52

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    if-eqz v0, :cond_54

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    iget-boolean v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->closed:Z

    if-nez v0, :cond_54

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-ne v0, v1, :cond_54

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    iget-wide v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->ingress:J

    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_54

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v0, :cond_54

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    .line 599
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->documentPositionNow()J

    move-result-wide v5

    invoke-virtual/range {v1 .. v6}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->retainsRestDocument(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;J)Z

    move-result v0

    if-eqz v0, :cond_54

    :cond_52
    const/4 v0, 0x1

    goto :goto_55

    :cond_54
    const/4 v0, 0x0

    .line 596
    :goto_55
    return v0
.end method

.method private static pauseRetirementRejection(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;J)I
    .registers 10

    .line 541
    if-eqz p0, :cond_102

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    if-ne p0, v0, :cond_102

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->closed:Z

    if-nez v0, :cond_102

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->provider:Ljava/lang/String;

    .line 544
    const-string v1, "historical.metadata.search"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    goto/16 :goto_102

    .line 545
    :cond_16
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    const/4 v1, 0x2

    if-eqz v0, :cond_101

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    .line 546
    invoke-virtual {v0}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_101

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-nez v0, :cond_2b

    goto/16 :goto_101

    .line 548
    :cond_2b
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eq v0, v2, :cond_33

    const/4 p0, 0x3

    return p0

    .line 549
    :cond_33
    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->ingress:J

    sget-wide v4, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    cmp-long v0, v2, v4

    if-nez v0, :cond_ff

    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    .line 550
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-eqz v0, :cond_49

    goto/16 :goto_ff

    .line 551
    :cond_49
    if-eqz p1, :cond_fd

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    if-ne p1, v0, :cond_fd

    iget-object v0, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eq v0, v2, :cond_57

    goto/16 :goto_fd

    .line 554
    :cond_57
    iget v0, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->state:I

    if-eq v0, v1, :cond_5d

    const/4 p0, 0x6

    return p0

    .line 555
    :cond_5d
    iget-wide v2, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->positionMs:J

    sget-wide v4, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->progressMs:J

    cmp-long v0, v2, v4

    if-eqz v0, :cond_67

    const/4 p0, 0x7

    return p0

    .line 556
    :cond_67
    iget-wide v2, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->observedElapsedMs:J

    cmp-long v0, p2, v2

    if-ltz v0, :cond_fa

    iget-wide v2, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->observedElapsedMs:J

    sub-long v2, p2, v2

    const-wide/16 v4, 0x1388

    cmp-long v0, v2, v4

    if-gtz v0, :cond_79

    goto/16 :goto_fa

    .line 558
    :cond_79
    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->lastReceivedMs:J

    cmp-long v0, p2, v2

    if-ltz v0, :cond_f7

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->lastReceivedMs:J

    sub-long/2addr p2, v2

    const-wide/16 v2, 0x3a98

    cmp-long p0, p2, v2

    if-ltz p0, :cond_8a

    goto/16 :goto_f7

    .line 560
    :cond_8a
    sget-boolean p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    if-eqz p0, :cond_91

    const/16 p0, 0xa

    return p0

    .line 561
    :cond_91
    sget-boolean p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->explicitPlayback:Z

    if-nez p0, :cond_98

    const/16 p0, 0xb

    return p0

    .line 562
    :cond_98
    sget-boolean p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalAwaitProgress:Z

    if-eqz p0, :cond_9f

    const/16 p0, 0xc

    return p0

    .line 563
    :cond_9f
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPause:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    if-eqz p0, :cond_f4

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPause:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    sget-object p2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-ne p0, p2, :cond_f4

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPause:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->state:I

    if-eq p0, v1, :cond_b2

    goto :goto_f4

    .line 566
    :cond_b2
    iget-wide p2, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->sequence:J

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPause:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->sequence:J

    cmp-long p0, p2, v0

    if-ltz p0, :cond_f1

    iget-wide p2, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->observedElapsedMs:J

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPause:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->observedElapsedMs:J

    cmp-long p0, p2, v0

    if-gez p0, :cond_c7

    goto :goto_f1

    .line 568
    :cond_c7
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPauseSelection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result p0

    if-eqz p0, :cond_ee

    .line 569
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->permitsAnonymousOem()Z

    move-result p0

    if-nez p0, :cond_d6

    goto :goto_ee

    .line 570
    :cond_d6
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPause:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->positionMs:J

    iget-wide p0, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->positionMs:J

    cmp-long p0, p2, p0

    if-eqz p0, :cond_e3

    const/16 p0, 0x10

    return p0

    .line 571
    :cond_e3
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pauseDocumentAvailable()Z

    move-result p0

    if-nez p0, :cond_ec

    const/16 p0, 0x11

    return p0

    .line 572
    :cond_ec
    const/4 p0, 0x0

    return p0

    .line 569
    :cond_ee
    :goto_ee
    const/16 p0, 0xf

    return p0

    .line 567
    :cond_f1
    :goto_f1
    const/16 p0, 0xe

    return p0

    .line 565
    :cond_f4
    :goto_f4
    const/16 p0, 0xd

    return p0

    .line 559
    :cond_f7
    :goto_f7
    const/16 p0, 0x9

    return p0

    .line 557
    :cond_fa
    :goto_fa
    const/16 p0, 0x8

    return p0

    .line 553
    :cond_fd
    :goto_fd
    const/4 p0, 0x5

    return p0

    .line 550
    :cond_ff
    :goto_ff
    const/4 p0, 0x4

    return p0

    .line 547
    :cond_101
    :goto_101
    return v1

    .line 544
    :cond_102
    :goto_102
    const/4 p0, 0x1

    return p0
.end method

.method private static pausedDocumentAt(J)Z
    .registers 9

    .line 577
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->retainedPause()Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;

    move-result-object v0

    .line 578
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_11

    iget-wide v3, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;->progressMs:J

    cmp-long p0, p0, v3

    if-nez p0, :cond_f

    goto :goto_10

    :cond_f
    move v1, v2

    :goto_10
    return v1

    .line 579
    :cond_11
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v0, :cond_cb

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_cb

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eqz v0, :cond_cb

    sget-wide v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    .line 580
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-nez v0, :cond_cb

    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    if-nez v0, :cond_cb

    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->explicitPlayback:Z

    if-eqz v0, :cond_cb

    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalAwaitProgress:Z

    if-nez v0, :cond_cb

    sget-wide v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->progressMs:J

    cmp-long v0, p0, v3

    if-nez v0, :cond_cb

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    if-eqz v0, :cond_cb

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    iget-boolean v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->closed:Z

    if-nez v0, :cond_cb

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-ne v0, v3, :cond_cb

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    iget-wide v3, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->ingress:J

    sget-wide v5, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    cmp-long v0, v3, v5

    if-nez v0, :cond_cb

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->provider:Ljava/lang/String;

    .line 583
    const-string v3, "historical.metadata.search"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_cb

    .line 584
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pauseDocumentAvailable()Z

    move-result v0

    if-eqz v0, :cond_cb

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPause:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    if-eqz v0, :cond_cb

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPause:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-ne v0, v3, :cond_cb

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPause:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->state:I

    const/4 v3, 0x2

    if-ne v0, v3, :cond_cb

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPause:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide v4, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->positionMs:J

    cmp-long v0, v4, p0

    if-nez v0, :cond_cb

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPauseSelection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 587
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_cb

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->permitsAnonymousOem()Z

    move-result v0

    if-eqz v0, :cond_cb

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    if-eqz v0, :cond_cb

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-ne v0, v4, :cond_cb

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->state:I

    if-ne v0, v3, :cond_cb

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide v3, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->positionMs:J

    cmp-long p0, v3, p0

    if-nez p0, :cond_cb

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide p0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->sequence:J

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPause:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide v3, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->sequence:J

    cmp-long p0, p0, v3

    if-ltz p0, :cond_cb

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide p0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->observedElapsedMs:J

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPause:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide v3, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->observedElapsedMs:J

    cmp-long p0, p0, v3

    if-ltz p0, :cond_cb

    goto :goto_cc

    :cond_cb
    move v1, v2

    .line 579
    :goto_cc
    return v1
.end method

.method private static positionNow()J
    .registers 9

    .line 439
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->progressMs:J

    .line 440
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

    .line 441
    :cond_14
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    .line 442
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
    .registers 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "*>;)V"
        }
    .end annotation

    .line 154
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->current()Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v0

    .line 156
    :try_start_4
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    const/4 v13, 0x0

    const/4 v2, 0x1

    const-wide/16 v7, -0x1

    const-wide/16 v9, -0x1

    move/from16 v6, p0

    invoke-static/range {v2 .. v13}, Lcom/hozonauto/netahome/dockcard/media/AnonymousOemDiagnostics;->record(IJLcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;IJJJZ)V

    .line 157
    const/4 v1, 0x0

    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 158
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->permitsAnonymousOem()Z

    move-result v1

    const/4 v2, 0x2

    if-nez v1, :cond_2a

    .line 159
    invoke-static {v2, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return-void

    .line 161
    :cond_2a
    sget-object v15, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    .line 162
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v16

    .line 163
    move/from16 v6, p0

    move-object/from16 v1, p1

    invoke-static {v1, v6}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->window(Ljava/util/List;I)Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    move-result-object v18

    .line 165
    if-nez v18, :cond_40

    invoke-static {v2, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return-void

    .line 166
    :cond_40
    const-class v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;

    monitor-enter v1
    :try_end_43
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_43} :catch_5f

    .line 167
    :try_start_43
    new-instance v14, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;

    move/from16 v19, v6

    invoke-direct/range {v14 .. v19}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;-><init>(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;JLcom/hozonauto/netahome/dockcard/media/LyricDocument;I)V

    sput-object v14, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;

    .line 168
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->MAIN:Landroid/os/Handler;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->APPLY_NATIVE:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 169
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->MAIN:Landroid/os/Handler;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->APPLY_NATIVE:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 170
    monitor-exit v1

    .line 171
    goto :goto_65

    .line 170
    :catchall_5c
    move-exception v0

    monitor-exit v1
    :try_end_5e
    .catchall {:try_start_43 .. :try_end_5e} :catchall_5c

    :try_start_5e
    throw v0
    :try_end_5f
    .catch Ljava/lang/RuntimeException; {:try_start_5e .. :try_end_5f} :catch_5f

    .line 171
    :catch_5f
    move-exception v0

    const-string v1, "native_input"

    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 172
    :goto_65
    return-void
.end method

.method public static refreshExternal()V
    .registers 1

    .line 700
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

    .line 388
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->externalSelected()Z

    move-result v0

    if-eqz v0, :cond_10

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eqz v0, :cond_f

    const/16 v0, 0x8

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->clearTrack(I)V

    :cond_f
    return-void

    .line 389
    :cond_10
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    .line 390
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->source()I

    move-result v3

    .line 391
    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->media(I)Ljava/lang/Object;

    move-result-object v2

    .line 392
    if-nez v2, :cond_22

    const/4 v4, 0x0

    goto :goto_2b

    :cond_22
    sget-wide v4, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->generation:J

    const-wide/16 v6, 0x1

    add-long/2addr v4, v6

    invoke-static {v3, v2, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->track(ILjava/lang/Object;J)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v4

    .line 393
    :goto_2b
    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    cmp-long v5, v0, v5

    if-eqz v5, :cond_36

    return-void

    .line 394
    :cond_36
    if-nez v4, :cond_41

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eqz v0, :cond_40

    const/4 v0, 0x6

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->clearTrack(I)V

    :cond_40
    return-void

    .line 395
    :cond_41
    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-virtual {v4, v5}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->sameSong(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Z

    move-result v5

    if-eqz v5, :cond_71

    sget-wide v5, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    cmp-long v5, v5, v0

    if-eqz v5, :cond_50

    goto :goto_71

    .line 410
    :cond_50
    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->explicitPlayback:Z

    if-nez v0, :cond_70

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    if-nez v0, :cond_70

    .line 411
    const-string v0, "isPlaying"

    invoke-static {v2, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 412
    sget-boolean v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    if-eq v0, v1, :cond_d1

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->positionNow()J

    move-result-wide v1

    invoke-static {v1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->setPosition(JZ)V

    goto :goto_d1

    .line 410
    :cond_70
    :goto_70
    goto :goto_d1

    .line 396
    :cond_71
    :goto_71
    const/4 v5, 0x7

    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->clearTrack(I)V

    .line 397
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    .line 398
    const-string v5, "getProgress"

    invoke-static {v2, v5}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->longValue()J

    move-result-wide v14

    .line 399
    const-string v5, "isPlaying"

    invoke-static {v2, v5}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    .line 400
    const-class v16, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;

    monitor-enter v16

    .line 401
    :try_start_94
    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    cmp-long v5, v0, v5

    if-eqz v5, :cond_a0

    monitor-exit v16

    return-void

    .line 402
    :cond_a0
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

    .line 404
    sput-wide v18, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    .line 405
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->healthChanged()V

    .line 406
    monitor-exit v16
    :try_end_c6
    .catchall {:try_start_94 .. :try_end_c6} :catchall_d2

    .line 407
    invoke-static {v14, v15, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->setPosition(JZ)V

    .line 409
    sget-boolean v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalAwaitProgress:Z

    if-nez v1, :cond_70

    invoke-static {v12, v13, v14, v15, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->captureHistorical(JJZ)V

    goto :goto_70

    .line 414
    :cond_d1
    :goto_d1
    return-void

    .line 406
    :catchall_d2
    move-exception v0

    :try_start_d3
    monitor-exit v16
    :try_end_d4
    .catchall {:try_start_d3 .. :try_end_d4} :catchall_d2

    throw v0
.end method

.method static release(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V
    .registers 2

    .line 740
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->release(Lcom/hozonauto/netahome/dockcard/media/LyricHost;Z)V

    .line 741
    return-void
.end method

.method static release(Lcom/hozonauto/netahome/dockcard/media/LyricHost;Z)V
    .registers 3

    .line 744
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eq v0, p0, :cond_5

    return-void

    .line 745
    :cond_5
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->stop()V

    .line 746
    const/16 v0, 0xa

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->clearTrack(I)V

    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->dispose(Z)V

    .line 747
    return-void
.end method

.method static render()V
    .registers 39

    .line 650
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->mainThread()Z

    move-result v0

    if-eqz v0, :cond_1d7

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-nez v0, :cond_c

    goto/16 :goto_1d7

    .line 651
    :cond_c
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->externalSelected()Z

    move-result v0

    if-eqz v0, :cond_26

    .line 652
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eqz v0, :cond_1b

    const/16 v0, 0x8

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->clearTrack(I)V

    .line 653
    :cond_1b
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->present(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 654
    const/16 v0, 0xe

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(I)V

    .line 655
    return-void

    .line 657
    :cond_26
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->stop()V

    .line 658
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    const/4 v1, 0x1

    if-eqz v0, :cond_3d

    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-eqz v0, :cond_3d

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->clearTrack(I)V

    .line 659
    :cond_3d
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->ensureHistoricalProvider()V

    .line 660
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 661
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-eqz v0, :cond_63

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    iget-wide v6, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->lastReceivedMs:J

    sub-long v6, v2, v6

    const-wide/16 v8, 0x3a98

    cmp-long v0, v6, v8

    if-ltz v0, :cond_63

    .line 662
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    iput-boolean v1, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->closed:Z

    sput-object v4, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    sput-object v4, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    .line 663
    sput-boolean v5, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocumentPresented:Z

    .line 664
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->restorePlayback()V

    .line 666
    :cond_63
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    const/4 v6, -0x1

    if-eqz v0, :cond_78

    sget-wide v7, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeAtMs:J

    sub-long v7, v2, v7

    const-wide/16 v9, 0x7530

    cmp-long v0, v7, v9

    if-ltz v0, :cond_78

    .line 667
    sput-object v4, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    sput v6, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeIndex:I

    sput-boolean v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->metadataFallback:Z

    .line 669
    :cond_78
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->retainedPause()Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;

    move-result-object v0

    .line 670
    if-nez v0, :cond_83

    .line 671
    const/16 v7, 0xa

    invoke-static {v7}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->invalidatePausedDisplay(I)V

    .line 673
    :cond_83
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->displayDocument()Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    move-result-object v7

    .line 674
    if-eqz v7, :cond_91

    invoke-virtual {v7}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->plain()Z

    move-result v8

    if-eqz v8, :cond_91

    move v8, v1

    goto :goto_92

    :cond_91
    move v8, v5

    .line 675
    :goto_92
    const-wide/16 v9, 0x0

    if-eqz v8, :cond_98

    move-wide v11, v9

    goto :goto_a5

    :cond_98
    if-eqz v0, :cond_a1

    iget-object v11, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-ne v7, v11, :cond_a1

    iget-wide v11, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;->positionMs:J

    goto :goto_a5

    :cond_a1
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->documentPositionNow()J

    move-result-wide v11

    .line 676
    :goto_a5
    if-nez v7, :cond_a9

    move v13, v6

    goto :goto_b8

    :cond_a9
    sget-object v13, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-ne v7, v13, :cond_b0

    sget v13, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeIndex:I

    goto :goto_b8

    :cond_b0
    if-eqz v8, :cond_b4

    move v13, v5

    goto :goto_b8

    :cond_b4
    invoke-virtual {v7, v11, v12}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->indexAt(J)I

    move-result v13

    .line 677
    :goto_b8
    if-eqz v8, :cond_bd

    move-wide/from16 v22, v9

    goto :goto_dc

    :cond_bd
    sget-object v14, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-ne v7, v14, :cond_c6

    sget-wide v14, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeDurationMs:J

    move-wide/from16 v22, v14

    goto :goto_dc

    .line 678
    :cond_c6
    if-nez v7, :cond_cd

    const-wide/16 v14, 0x1f40

    :goto_ca
    move-wide/from16 v22, v14

    goto :goto_dc

    :cond_cd
    sget-object v14, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-nez v14, :cond_d3

    move-wide v14, v9

    goto :goto_d7

    :cond_d3
    sget-object v14, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v14, v14, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    :goto_d7
    invoke-virtual {v7, v13, v14, v15}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lineDuration(IJ)J

    move-result-wide v14

    goto :goto_ca

    .line 679
    :goto_dc
    if-eqz v8, :cond_e1

    move-wide/from16 v24, v9

    goto :goto_ff

    :cond_e1
    sget-object v14, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-ne v7, v14, :cond_f4

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->positionNow()J

    move-result-wide v14

    sget-wide v16, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeLineProgressMs:J

    sub-long v14, v14, v16

    invoke-static {v9, v10, v14, v15}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v14

    move-wide/from16 v24, v14

    goto :goto_ff

    .line 680
    :cond_f4
    if-nez v7, :cond_f9

    move-wide/from16 v24, v9

    goto :goto_ff

    :cond_f9
    invoke-virtual {v7, v13, v11, v12}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->elapsedInLine(IJ)J

    move-result-wide v14

    move-wide/from16 v24, v14

    .line 681
    :goto_ff
    const-class v29, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;

    monitor-enter v29

    .line 682
    :try_start_102
    sget-object v14, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eqz v14, :cond_115

    sget-wide v14, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    sget-object v16, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual/range {v16 .. v16}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v16

    cmp-long v14, v14, v16

    if-nez v14, :cond_115

    move/from16 v30, v1

    goto :goto_117

    :cond_115
    move/from16 v30, v5

    .line 683
    :goto_117
    sget-object v14, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v30, :cond_11d

    move-object v15, v7

    goto :goto_11e

    :cond_11d
    move-object v15, v4

    .line 684
    :goto_11e
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-ne v7, v1, :cond_124

    move-object v0, v7

    goto :goto_12d

    :cond_124
    if-eqz v0, :cond_12b

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-ne v7, v1, :cond_12b

    goto :goto_12d

    :cond_12b
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    :goto_12d
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    .line 683
    invoke-virtual {v14, v15, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->frame(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    move-result-object v31

    .line 685
    if-eqz v8, :cond_13a

    invoke-virtual/range {v31 .. v31}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->stopMotion()V

    move v0, v13

    goto :goto_17f

    .line 687
    :cond_13a
    sget-wide v14, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->progressMs:J

    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->positionAtMs:J

    cmp-long v0, v0, v9

    if-gtz v0, :cond_147

    const-wide/16 v0, -0x1

    :goto_144
    move-wide/from16 v18, v0

    goto :goto_14c

    :cond_147
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->positionAtMs:J

    sub-long v0, v2, v0

    goto :goto_144

    :goto_14c
    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    if-eqz v0, :cond_153

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_154

    :cond_153
    const/4 v0, 0x0

    :goto_154
    move/from16 v20, v0

    sget-boolean v21, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    move-wide/from16 v16, v11

    move v0, v13

    move-object/from16 v13, v31

    invoke-virtual/range {v13 .. v21}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->clock(JJJFZ)V

    .line 688
    if-eqz v30, :cond_164

    const/4 v1, 0x2

    goto :goto_165

    :cond_164
    const/4 v1, 0x7

    :goto_165
    move/from16 v33, v1

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    .line 689
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision()J

    move-result-wide v35

    if-eqz v30, :cond_174

    move/from16 v37, v0

    goto :goto_176

    :cond_174
    move/from16 v37, v6

    .line 688
    :goto_176
    const/16 v32, 0x35

    const/16 v34, 0x0

    const/16 v38, 0x0

    invoke-virtual/range {v31 .. v38}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->event(IIIJIZ)V

    .line 691
    :goto_17f
    sget-object v16, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v30, :cond_186

    move-object/from16 v17, v7

    goto :goto_188

    :cond_186
    move-object/from16 v17, v4

    :goto_188
    if-eqz v30, :cond_18d

    move/from16 v18, v0

    goto :goto_18f

    :cond_18d
    move/from16 v18, v6

    :goto_18f
    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    if-eqz v0, :cond_19a

    if-nez v8, :cond_19a

    move-wide/from16 v19, v22

    const/16 v23, 0x1

    goto :goto_19e

    :cond_19a
    move-wide/from16 v19, v22

    move/from16 v23, v5

    :goto_19e
    move-wide/from16 v21, v24

    sget-wide v24, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->generation:J

    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->metadataFallback:Z

    if-nez v0, :cond_1ac

    if-nez v30, :cond_1a9

    goto :goto_1ac

    :cond_1a9
    move/from16 v26, v5

    goto :goto_1ae

    :cond_1ac
    :goto_1ac
    const/16 v26, 0x1

    :goto_1ae
    sget-object v27, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-object/from16 v28, v31

    invoke-virtual/range {v16 .. v28}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->present(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;IJJZJZLcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/LyricFrame;)Z

    move-result v0

    .line 693
    if-eqz v0, :cond_1cc

    if-eqz v30, :cond_1cc

    if-eqz v7, :cond_1cc

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-ne v7, v0, :cond_1cc

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    if-eqz v0, :cond_1cc

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    iget-boolean v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->closed:Z

    if-nez v0, :cond_1cc

    const/4 v1, 0x1

    goto :goto_1cd

    :cond_1cc
    move v1, v5

    :goto_1cd
    sput-boolean v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocumentPresented:Z

    .line 695
    monitor-exit v29
    :try_end_1d0
    .catchall {:try_start_102 .. :try_end_1d0} :catchall_1d4

    .line 696
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->scheduleExpiry()V

    .line 697
    return-void

    .line 695
    :catchall_1d4
    move-exception v0

    :try_start_1d5
    monitor-exit v29
    :try_end_1d6
    .catchall {:try_start_1d5 .. :try_end_1d6} :catchall_1d4

    throw v0

    .line 650
    :cond_1d7
    :goto_1d7
    return-void
.end method

.method private static restorePlayback()V
    .registers 2

    .line 628
    :try_start_0
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v0, :cond_7

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->refreshTrack()V
    :try_end_7
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_7} :catch_8
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_7} :catch_8

    .line 629
    :cond_7
    goto :goto_13

    :catch_8
    move-exception v0

    const/16 v1, 0x9

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->clearTrack(I)V

    const-string v1, "playback_restore"

    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 630
    :goto_13
    return-void
.end method

.method private static retainedPause()Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;
    .registers 5

    .line 609
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pausedDisplay:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;

    .line 618
    if-eqz v0, :cond_86

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-ne v1, v2, :cond_86

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v1, :cond_86

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    .line 610
    invoke-virtual {v1}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_86

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-ne v1, v2, :cond_86

    iget-wide v1, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;->ingress:J

    sget-wide v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_86

    sget-wide v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    .line 611
    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    cmp-long v1, v1, v3

    if-nez v1, :cond_86

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    if-eqz v1, :cond_86

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-ne v1, v2, :cond_86

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget v1, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->state:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_86

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide v1, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->positionMs:J

    iget-wide v3, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;->progressMs:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_86

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide v1, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->sequence:J

    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;->sample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide v3, v3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->sequence:J

    cmp-long v1, v1, v3

    if-ltz v1, :cond_86

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide v1, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->observedElapsedMs:J

    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;->sample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide v3, v3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->observedElapsedMs:J

    cmp-long v1, v1, v3

    if-ltz v1, :cond_86

    sget-boolean v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    if-nez v1, :cond_86

    iget-wide v1, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;->progressMs:J

    sget-wide v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->progressMs:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_86

    sget-boolean v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalAwaitProgress:Z

    if-nez v1, :cond_86

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;->selection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 617
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v1

    if-eqz v1, :cond_86

    .line 618
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->permitsAnonymousOem()Z

    move-result v1

    if-eqz v1, :cond_86

    goto :goto_87

    :cond_86
    const/4 v0, 0x0

    .line 610
    :goto_87
    return-object v0
.end method

.method static retireHistoricalPause(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;)Z
    .registers 12

    .line 520
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol;->requireLocalMain()V

    .line 521
    const-class v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;

    monitor-enter v1

    .line 522
    :try_start_6
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 523
    invoke-static {p0, p1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pauseRetirementRejection(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;J)I

    move-result v0

    .line 524
    if-nez p0, :cond_13

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    goto :goto_15

    :cond_13
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    :goto_15
    invoke-static {v2, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->pauseRetirementBoundary(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;I)V

    .line 525
    const/16 v2, 0x27

    const/4 v3, 0x0

    if-eqz v0, :cond_41

    .line 526
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPauseSelection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-eqz v0, :cond_3f

    if-eqz p0, :cond_3f

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    if-ne p0, v0, :cond_3f

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eqz v0, :cond_3f

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-ne p0, v0, :cond_3f

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    if-ne p1, p0, :cond_3f

    .line 528
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPauseSelection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p0

    const/4 p1, 0x7

    invoke-static {v2, p1, p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->repair(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 529
    :cond_3f
    monitor-exit v1

    return v3

    .line 531
    :cond_41
    new-instance v4, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;

    sget-object v7, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPauseSelection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->documentPositionNow()J

    move-result-wide v8

    move-object v5, p0

    move-object v6, p1

    invoke-direct/range {v4 .. v9}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;-><init>(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    sput-object v4, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pausedDisplay:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;

    .line 532
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p0

    const/4 p1, 0x1

    invoke-static {v2, p1, p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->repair(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 533
    iput-boolean p1, v5, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->closed:Z

    const/4 p0, 0x0

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    sput-boolean v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocumentPresented:Z

    .line 534
    monitor-exit v1
    :try_end_64
    .catchall {:try_start_6 .. :try_end_64} :catchall_68

    .line 535
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    .line 536
    return p1

    .line 534
    :catchall_68
    move-exception v0

    move-object p0, v0

    :try_start_6a
    monitor-exit v1
    :try_end_6b
    .catchall {:try_start_6a .. :try_end_6b} :catchall_68

    throw p0
.end method

.method private static scheduleExpiry()V
    .registers 11

    .line 703
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->EXPIRY:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 704
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 705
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

    .line 706
    :goto_21
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-eqz v2, :cond_2e

    sget-wide v7, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeAtMs:J

    const-wide/16 v9, 0x7530

    add-long/2addr v7, v9

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    .line 707
    :cond_2e
    sget-boolean v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    if-eqz v2, :cond_55

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-nez v2, :cond_55

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-eqz v2, :cond_55

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->plain()Z

    move-result v2

    if-nez v2, :cond_55

    .line 708
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->documentPositionNow()J

    move-result-wide v7

    invoke-virtual {v2, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->nextChangeDelay(J)J

    move-result-wide v7

    .line 709
    cmp-long v2, v7, v3

    if-eqz v2, :cond_55

    add-long/2addr v7, v0

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    .line 711
    :cond_55
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v2, :cond_6b

    cmp-long v2, v5, v3

    if-eqz v2, :cond_6b

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->MAIN:Landroid/os/Handler;

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->EXPIRY:Ljava/lang/Runnable;

    const-wide/16 v7, 0x1

    sub-long/2addr v5, v0

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 712
    :cond_6b
    return-void
.end method

.method private static setPosition(JZ)V
    .registers 9

    .line 446
    const-wide/16 v0, 0x0

    if-nez p2, :cond_e

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    sget-wide v4, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->progressMs:J

    cmp-long v2, v2, v4

    if-eqz v2, :cond_13

    .line 447
    :cond_e
    const/16 v2, 0x10

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->invalidatePausedDisplay(I)V

    .line 449
    :cond_13
    if-eqz p2, :cond_1a

    const/4 v2, 0x0

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPause:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPauseSelection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 450
    :cond_1a
    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    sput-wide p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->progressMs:J

    sput-boolean p2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p0

    sput-wide p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->positionAtMs:J

    .line 451
    return-void
.end method

.method static submit(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;JIIJLjava/lang/String;)Z
    .registers 26

    .line 470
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
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_9 .. :try_end_10} :catch_f2
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_10} :catch_f0

    .line 473
    :cond_10
    nop

    .line 474
    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v6, :cond_ef

    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    iget-object v6, v6, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v6}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v6

    if-eqz v6, :cond_ef

    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    if-ne v0, v6, :cond_ef

    iget-boolean v6, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->closed:Z

    if-nez v6, :cond_ef

    iget-object v6, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    sget-object v7, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-ne v6, v7, :cond_ef

    iget-wide v6, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->ingress:J

    sget-object v8, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    .line 475
    invoke-virtual {v8}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v8

    cmp-long v6, v6, v8

    if-eqz v6, :cond_3b

    goto/16 :goto_ef

    .line 476
    :cond_3b
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    iget-wide v8, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->lastReceivedMs:J

    sub-long/2addr v6, v8

    const-wide/16 v8, 0x3a98

    cmp-long v6, v6, v8

    if-ltz v6, :cond_4c

    .line 477
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->disconnect(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;)V

    return v5

    .line 479
    :cond_4c
    nop

    .line 480
    const/4 v6, 0x0

    const/4 v7, 0x1

    if-ne v1, v7, :cond_67

    .line 481
    const-string v10, "historical.metadata.search"

    iget-object v11, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->provider:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_60

    .line 482
    invoke-static/range {p7 .. p7}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->parseHistorical(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    move-result-object v10

    goto :goto_64

    :cond_60
    invoke-static/range {p7 .. p7}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->parse(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    move-result-object v10

    .line 483
    :goto_64
    if-nez v10, :cond_68

    return v5

    .line 480
    :cond_67
    move-object v10, v6

    .line 485
    :cond_68
    const-class v11, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;

    monitor-enter v11

    .line 486
    :try_start_6b
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    .line 487
    sget-object v14, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    if-ne v0, v14, :cond_ea

    iget-boolean v14, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->closed:Z

    if-nez v14, :cond_ea

    iget-object v14, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    sget-object v15, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-ne v14, v15, :cond_ea

    iget-wide v14, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->ingress:J

    sget-object v16, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual/range {v16 .. v16}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v16

    cmp-long v14, v14, v16

    if-nez v14, :cond_ea

    iget-wide v14, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->lastReceivedMs:J

    sub-long v14, v12, v14

    cmp-long v8, v14, v8

    if-ltz v8, :cond_92

    goto :goto_ea

    .line 489
    :cond_92
    move-wide/from16 v8, p1

    iput-wide v8, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->lastSequence:J

    iput-wide v12, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->lastReceivedMs:J

    .line 490
    const/4 v8, 0x4

    if-eq v1, v8, :cond_df

    .line 491
    const/16 v9, 0x10

    invoke-static {v9}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->invalidatePausedDisplay(I)V

    .line 492
    const/4 v9, 0x3

    if-ne v1, v7, :cond_a8

    sput-object v10, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    sput-boolean v5, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocumentPresented:Z

    goto :goto_ae

    .line 493
    :cond_a8
    if-ne v1, v9, :cond_ae

    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    sput-boolean v5, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocumentPresented:Z

    .line 494
    :cond_ae
    :goto_ae
    sget-wide v12, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->progressMs:J

    cmp-long v10, v3, v12

    const/4 v12, -0x1

    if-ltz v10, :cond_c5

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->positionNow()J

    move-result-wide v13

    sub-long v13, v3, v13

    invoke-static {v13, v14}, Ljava/lang/Math;->abs(J)J

    move-result-wide v13

    const-wide/16 v15, 0x1388

    cmp-long v10, v13, v15

    if-lez v10, :cond_cb

    .line 495
    :cond_c5
    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    sput v12, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeIndex:I

    sput-boolean v7, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->metadataFallback:Z

    .line 497
    :cond_cb
    if-ne v2, v7, :cond_cf

    move v10, v7

    goto :goto_d0

    :cond_cf
    move v10, v5

    :goto_d0
    invoke-static {v3, v4, v10}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->setPosition(JZ)V

    .line 498
    if-ne v2, v9, :cond_df

    .line 499
    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    sput v12, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeIndex:I

    sput-boolean v7, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->metadataFallback:Z

    .line 500
    sput-boolean v5, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocumentPresented:Z

    .line 503
    :cond_df
    monitor-exit v11
    :try_end_e0
    .catchall {:try_start_6b .. :try_end_e0} :catchall_ec

    .line 504
    if-ne v1, v8, :cond_e6

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->disconnect(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;)V

    return v7

    .line 505
    :cond_e6
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    return v7

    .line 488
    :cond_ea
    :goto_ea
    :try_start_ea
    monitor-exit v11

    return v5

    .line 503
    :catchall_ec
    move-exception v0

    monitor-exit v11
    :try_end_ee
    .catchall {:try_start_ea .. :try_end_ee} :catchall_ec

    throw v0

    .line 475
    :cond_ef
    :goto_ef
    return v5

    .line 471
    :catch_f0
    move-exception v0

    goto :goto_f3

    :catch_f2
    move-exception v0

    .line 472
    :goto_f3
    const/16 v1, 0x9

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->clearTrack(I)V

    const-string v1, "provider_track"

    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    return v5
.end method
