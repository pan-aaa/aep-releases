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

    .line 79
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$4;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$4;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->EXPIRY:Ljava/lang/Runnable;

    .line 82
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$5;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$5;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->APPLY_STATE:Ljava/lang/Runnable;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static acceptNative(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;I)V
    .registers 8

    .line 318
    if-nez p0, :cond_6

    .line 320
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    return-void

    .line 322
    :cond_6
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 323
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

    .line 324
    :goto_1f
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 325
    sget v4, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeIndex:I

    if-ne v4, p1, :cond_33

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_55

    .line 326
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

    .line 327
    :cond_4d
    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeLineAtMs:J

    .line 328
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->positionNow()J

    move-result-wide v2

    sput-wide v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeLineProgressMs:J

    .line 330
    :cond_55
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    sput p1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeIndex:I

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeAtMs:J

    .line 331
    const/4 p0, 0x0

    sput-boolean p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->metadataFallback:Z

    .line 332
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    .line 333
    return-void
.end method

.method public static acceptNativeMetadataPause(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)V
    .registers 10

    .line 222
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->mainThread()Z

    move-result v0

    const/16 v1, 0xa

    const/16 v2, 0x26

    if-eqz v0, :cond_18c

    if-eqz p0, :cond_18c

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v0, :cond_18c

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$1900(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    move-result-object v3

    if-ne v0, v3, :cond_18c

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    .line 223
    invoke-virtual {v0}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_18c

    .line 224
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2000(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_18c

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->permitsAnonymousOem()Z

    move-result v0

    if-eqz v0, :cond_18c

    .line 225
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2100(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)J

    move-result-wide v3

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-nez v0, :cond_18c

    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalAwaitProgress:Z

    if-eqz v0, :cond_46

    goto/16 :goto_18c

    .line 230
    :cond_46
    :try_start_46
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2300(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)J

    move-result-wide v5

    sub-long/2addr v3, v5

    .line 231
    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-ltz v0, :cond_172

    const-wide/16 v7, 0x1388

    cmp-long v0, v3, v7

    if-gtz v0, :cond_172

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->source()I

    move-result v0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2400(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v3

    iget v3, v3, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-eq v0, v3, :cond_69

    goto/16 :goto_172

    .line 234
    :cond_69
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->refreshTrack()V

    .line 235
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2400(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v0

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->media(I)Ljava/lang/Object;

    move-result-object v0

    .line 236
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eqz v3, :cond_168

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2400(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v3

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-virtual {v3, v4}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->sameSong(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Z

    move-result v3

    if-eqz v3, :cond_168

    if-eqz v0, :cond_168

    .line 237
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2400(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v3

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2400(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v4

    iget v4, v4, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    invoke-static {v4, v0, v5, v6}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->track(ILjava/lang/Object;J)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->sameSong(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Z

    move-result v3

    if-eqz v3, :cond_168

    const-string v3, "getProgress"

    .line 238
    invoke-static {v0, v3}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->longValue()J

    move-result-wide v3

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2500(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)J

    move-result-wide v5

    cmp-long v3, v3, v5

    if-nez v3, :cond_168

    const-string v3, "isPlaying"

    .line 239
    invoke-static {v0, v3}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-nez v3, :cond_168

    const-string v3, "getNewPlayState"

    .line 240
    invoke-static {v0, v3}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v3, 0x2

    if-eq v0, v3, :cond_cf

    goto/16 :goto_168

    .line 243
    :cond_cf
    const-class v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;

    monitor-enter v0
    :try_end_d2
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_46 .. :try_end_d2} :catch_17c
    .catch Ljava/lang/RuntimeException; {:try_start_46 .. :try_end_d2} :catch_17a

    .line 244
    :try_start_d2
    sget-wide v4, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2100(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)J

    move-result-wide v6

    cmp-long v4, v4, v6

    if-nez v4, :cond_15c

    sget-wide v4, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v6

    cmp-long v4, v4, v6

    if-nez v4, :cond_15c

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    .line 245
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$1900(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    move-result-object v5

    if-ne v4, v5, :cond_15c

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2000(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v4

    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v4

    if-eqz v4, :cond_15c

    sget-boolean v4, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalAwaitProgress:Z

    if-eqz v4, :cond_ff

    goto :goto_15c

    .line 249
    :cond_ff
    const/4 v1, 0x1

    sput-boolean v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->explicitPlayback:Z

    .line 250
    const/4 v4, 0x0

    sput-object v4, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPause:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    sput-object v4, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPauseSelection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 251
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2500(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)J

    move-result-wide v4

    const/4 v6, 0x0

    invoke-static {v4, v5, v6}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->setPosition(JZ)V

    .line 252
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2300(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)J

    move-result-wide v4

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2500(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)J

    move-result-wide v7

    invoke-static {v4, v5, v7, v8, v6}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->captureHistorical(JJZ)V

    .line 253
    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    if-eqz v4, :cond_157

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-object v4, v4, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-ne v4, v5, :cond_157

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget v4, v4, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->state:I

    if-ne v4, v3, :cond_157

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide v3, v3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->observedElapsedMs:J

    .line 255
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2300(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)J

    move-result-wide v5

    cmp-long v3, v3, v5

    if-nez v3, :cond_157

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide v3, v3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->positionMs:J

    .line 256
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2500(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)J

    move-result-wide v5

    cmp-long v3, v3, v5

    if-nez v3, :cond_157

    .line 257
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    sput-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPause:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2000(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v3

    sput-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPauseSelection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 258
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v3

    invoke-static {v2, v1, v3}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->repair(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 260
    :cond_157
    monitor-exit v0
    :try_end_158
    .catchall {:try_start_d2 .. :try_end_158} :catchall_165

    .line 261
    :try_start_158
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V
    :try_end_15b
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_158 .. :try_end_15b} :catch_17c
    .catch Ljava/lang/RuntimeException; {:try_start_158 .. :try_end_15b} :catch_17a

    .line 265
    goto :goto_18b

    .line 247
    :cond_15c
    :goto_15c
    :try_start_15c
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2200(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v3

    invoke-static {v2, v1, v3}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->repair(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    monitor-exit v0

    return-void

    .line 260
    :catchall_165
    move-exception v1

    monitor-exit v0
    :try_end_167
    .catchall {:try_start_15c .. :try_end_167} :catchall_165

    :try_start_167
    throw v1

    .line 241
    :cond_168
    :goto_168
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2200(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v0

    const/16 v1, 0x11

    invoke-static {v2, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->repair(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return-void

    .line 232
    :cond_172
    :goto_172
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2200(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v0

    invoke-static {v2, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->repair(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V
    :try_end_179
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_167 .. :try_end_179} :catch_17c
    .catch Ljava/lang/RuntimeException; {:try_start_167 .. :try_end_179} :catch_17a

    return-void

    .line 262
    :catch_17a
    move-exception v0

    goto :goto_17d

    :catch_17c
    move-exception v0

    .line 263
    :goto_17d
    const/16 v1, 0xf

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2200(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p0

    invoke-static {v2, v1, p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->repair(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 264
    const-string p0, "metadata_pause_apply"

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 266
    :goto_18b
    return-void

    .line 226
    :cond_18c
    :goto_18c
    if-eqz p0, :cond_195

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->access$2200(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p0

    invoke-static {v2, v1, p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->repair(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 227
    :cond_195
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

.method static synthetic access$1000()Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;
    .registers 1

    .line 12
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->retainedPause()Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1100(J)Z
    .registers 2

    .line 12
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pausedDocumentAt(J)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1202(Z)Z
    .registers 1

    .line 12
    sput-boolean p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->explicitPlayback:Z

    return p0
.end method

.method static synthetic access$1300(I)V
    .registers 1

    .line 12
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->invalidatePausedDisplay(I)V

    return-void
.end method

.method static synthetic access$1402(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;
    .registers 1

    .line 12
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPause:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    return-object p0
.end method

.method static synthetic access$1502(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;
    .registers 1

    .line 12
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPauseSelection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    return-object p0
.end method

.method static synthetic access$1600(JZ)V
    .registers 3

    .line 12
    invoke-static {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->setPosition(JZ)V

    return-void
.end method

.method static synthetic access$1700(JJZ)V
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

.method static synthetic access$2602(J)J
    .registers 2

    .line 12
    sput-wide p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalProgressReceiptMs:J

    return-wide p0
.end method

.method static synthetic access$2700()J
    .registers 2

    .line 12
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->positionNow()J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic access$2800()Lcom/hozonauto/netahome/dockcard/media/LyricDocument;
    .registers 1

    .line 12
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    return-object v0
.end method

.method static synthetic access$2900()J
    .registers 2

    .line 12
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->progressMs:J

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

    .line 138
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->mainThread()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 139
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

    .line 140
    :cond_15
    nop

    .line 141
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->bind(Ljava/lang/Object;)V

    .line 142
    return-void

    .line 140
    :catch_1a
    move-exception p0

    const-string v0, "host_attach"

    invoke-static {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static beforeHostUpdate(Ljava/lang/Object;)V
    .registers 2

    .line 134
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

    .line 135
    :cond_19
    return-void
.end method

.method public static bind(Ljava/lang/Object;)V
    .registers 2

    .line 119
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->mainThread()Z

    move-result v0

    if-eqz v0, :cond_4a

    if-eqz p0, :cond_4a

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_4a

    .line 120
    :cond_f
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->startup()V

    .line 122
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

    .line 123
    :cond_25
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-nez v0, :cond_30

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    .line 124
    :cond_30
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->refreshTrack()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V
    :try_end_36
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_12 .. :try_end_36} :catch_37
    .catch Ljava/lang/RuntimeException; {:try_start_12 .. :try_end_36} :catch_37

    .line 129
    goto :goto_49

    .line 125
    :catch_37
    move-exception p0

    .line 126
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v0, :cond_41

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->release(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 127
    :cond_41
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->failed()V

    .line 128
    const-string v0, "bind"

    invoke-static {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 130
    :goto_49
    return-void

    .line 119
    :cond_4a
    :goto_4a
    return-void
.end method

.method private static captureHistorical(JJZ)V
    .registers 15

    .line 694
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

    .line 697
    :cond_3d
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    sget-wide v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalObservation:J

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    sput-wide v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalObservation:J

    .line 698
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

    .line 699
    return-void

    .line 696
    :cond_56
    :goto_56
    return-void
.end method

.method public static captureNativeMetadataPause(Ljava/lang/Object;JLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;
    .registers 20

    .line 197
    move-object/from16 v0, p0

    move-object/from16 v3, p3

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    .line 198
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4

    const-wide/16 v6, 0x1

    add-long v8, v4, v6

    .line 199
    const/4 v11, 0x0

    if-eqz v2, :cond_cb

    if-eqz v0, :cond_cb

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v1

    if-eqz v1, :cond_cb

    .line 200
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->permitsAnonymousOem()Z

    move-result v1

    if-nez v1, :cond_23

    goto/16 :goto_cb

    .line 202
    :cond_23
    :try_start_23
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sub-long v4, v4, p1

    .line 203
    const-string v1, "getSourceType"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 204
    const/4 v10, 0x1

    if-lt v1, v10, :cond_c1

    const/16 v10, 0xa

    if-gt v1, v10, :cond_c1

    iget v10, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    if-eqz v10, :cond_44

    iget v10, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    if-ne v10, v1, :cond_c1

    :cond_44
    const-wide/16 v12, 0x0

    cmp-long v10, v4, v12

    if-ltz v10, :cond_c1

    const-wide/16 v14, 0x1388

    cmp-long v4, v4, v14

    if-gtz v4, :cond_c1

    const-string v4, "isPlayState"

    .line 206
    invoke-static {v0, v4}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-nez v4, :cond_c1

    const-string v4, "getNewPlayState"

    .line 207
    invoke-static {v0, v4}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v5, 0x2

    if-eq v4, v5, :cond_6e

    goto :goto_c1

    .line 208
    :cond_6e
    invoke-static {v1, v0, v12, v13}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->track(ILjava/lang/Object;J)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v1

    .line 209
    const-string v4, "getProgress"

    invoke-static {v0, v4}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->longValue()J

    move-result-wide v4

    .line 210
    if-eqz v1, :cond_c0

    cmp-long v10, v4, v12

    if-ltz v10, :cond_c0

    iget-wide v14, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    cmp-long v10, v14, v12

    if-lez v10, :cond_90

    iget-wide v14, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    cmp-long v10, v4, v14

    if-gtz v10, :cond_c0

    :cond_90
    const-string v10, "getDuration"

    .line 211
    invoke-static {v0, v10}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->longValue()J

    move-result-wide v14

    cmp-long v0, v14, v12

    if-ltz v0, :cond_c0

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    .line 212
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v12

    add-long/2addr v12, v6

    cmp-long v0, v8, v12

    if-eqz v0, :cond_ac

    goto :goto_c0

    .line 213
    :cond_ac
    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v0

    const/16 v6, 0x26

    const/4 v7, 0x0

    invoke-static {v6, v7, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->repair(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 214
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;

    const/4 v10, 0x0

    move-wide v6, v4

    move-wide/from16 v4, p1

    invoke-direct/range {v0 .. v10}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;-><init>(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/LyricHost;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JJJLcom/hozonauto/netahome/dockcard/media/McLyricEngine$1;)V
    :try_end_bf
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_23 .. :try_end_bf} :catch_c4
    .catch Ljava/lang/RuntimeException; {:try_start_23 .. :try_end_bf} :catch_c2

    return-object v0

    .line 212
    :cond_c0
    :goto_c0
    return-object v11

    .line 207
    :cond_c1
    :goto_c1
    return-object v11

    .line 215
    :catch_c2
    move-exception v0

    goto :goto_c5

    :catch_c4
    move-exception v0

    .line 216
    :goto_c5
    const-string v1, "metadata_pause_capture"

    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v11

    .line 200
    :cond_cb
    :goto_cb
    return-object v11
.end method

.method private static clearTrack(I)V
    .registers 6

    .line 401
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v0, :cond_12

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    iput p0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->lastClear:I

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->health:Lcom/hozonauto/netahome/dockcard/media/LyricHealth;

    const/16 v0, 0x10

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->display:I

    .line 402
    :cond_12
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    const/4 v0, 0x0

    if-eqz p0, :cond_22

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p0

    const/16 v1, 0x17

    invoke-static {v1, v0, p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 403
    :cond_22
    sget-wide v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->generation:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    sput-wide v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->generation:J

    .line 404
    const/4 p0, 0x0

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    const-wide/16 v1, -0x1

    sput-wide v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    sput-wide v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalAttempt:J

    .line 405
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    const/4 v1, -0x1

    sput v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeIndex:I

    .line 406
    sput-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocumentPresented:Z

    const/16 v1, 0x11

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->invalidatePausedDisplay(I)V

    .line 407
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPause:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPauseSelection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 408
    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->progressMs:J

    sput-wide v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->positionAtMs:J

    sput-wide v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeAtMs:J

    sput-wide v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeLineAtMs:J

    .line 409
    sput-wide v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeLineProgressMs:J

    const-wide/16 v1, 0x1f40

    sput-wide v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeDurationMs:J

    sput-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    .line 410
    sput-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->explicitPlayback:Z

    const/4 v0, 0x1

    sput-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->metadataFallback:Z

    .line 411
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    if-eqz v1, :cond_65

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    iput-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->closed:Z

    .line 412
    :cond_65
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    .line 413
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->HISTORICAL:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->stop()V

    .line 414
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->EXPIRY:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 415
    const-class v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;

    monitor-enter v0

    .line 416
    :try_start_76
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pendingState:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;

    .line 417
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->APPLY_STATE:Ljava/lang/Runnable;

    invoke-virtual {p0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->APPLY_NATIVE:Ljava/lang/Runnable;

    invoke-virtual {p0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 418
    monitor-exit v0
    :try_end_89
    .catchall {:try_start_76 .. :try_end_89} :catchall_9a

    .line 419
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz p0, :cond_99

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->restore()V

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->clear()V

    .line 420
    :cond_99
    return-void

    .line 418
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

    .line 438
    :try_start_0
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v0, :cond_7

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->refreshTrack()V
    :try_end_7
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_7} :catch_62

    .line 439
    :cond_7
    nop

    .line 440
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v0, :cond_5a

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_5a

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eqz v0, :cond_5a

    .line 442
    const-class v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;

    monitor-enter v0

    .line 443
    :try_start_1d
    sget-wide v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    cmp-long v1, v1, v3

    if-nez v1, :cond_4f

    .line 444
    const/16 v1, 0x10

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->invalidatePausedDisplay(I)V

    const/4 v1, 0x0

    sput-boolean v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocumentPresented:Z

    .line 445
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    if-eqz v1, :cond_3d

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->closed:Z

    const/4 v1, 0x0

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    .line 446
    :cond_3d
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    sget-wide v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    invoke-direct {v1, p0, v2, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;-><init>(Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;J)V

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    .line 447
    monitor-exit v0
    :try_end_49
    .catchall {:try_start_1d .. :try_end_49} :catchall_57

    .line 448
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->scheduleExpiry()V

    .line 449
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    return-object p0

    .line 443
    :cond_4f
    :try_start_4f
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v1, "Ingress changed"

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 447
    :catchall_57
    move-exception p0

    monitor-exit v0
    :try_end_59
    .catchall {:try_start_4f .. :try_end_59} :catchall_57

    throw p0

    .line 441
    :cond_5a
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "No attached current track"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 439
    :catch_62
    move-exception p0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Unavailable host track"

    invoke-direct {v0, v1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method static diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 8

    .line 731
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 732
    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->lastDiagnosticMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1388

    cmp-long v2, v2, v4

    if-gez v2, :cond_f

    return-void

    .line 733
    :cond_f
    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->lastDiagnosticMs:J

    .line 735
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

    .line 736
    return-void
.end method

.method static disconnect(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;)V
    .registers 3

    .line 492
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->closed:Z

    .line 493
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    const/16 v1, 0x10

    if-ne p0, v0, :cond_1b

    .line 494
    const/4 p0, 0x0

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    const/4 p0, 0x0

    sput-boolean p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocumentPresented:Z

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->invalidatePausedDisplay(I)V

    .line 495
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->restorePlayback()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    goto :goto_2e

    .line 496
    :cond_1b
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pausedDisplay:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;

    if-eqz v0, :cond_2e

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pausedDisplay:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;->owner:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    if-ne v0, p0, :cond_2e

    .line 497
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->invalidatePausedDisplay(I)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->restorePlayback()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    .line 499
    :cond_2e
    :goto_2e
    return-void
.end method

.method private static displayDocument()Lcom/hozonauto/netahome/dockcard/media/LyricDocument;
    .registers 2

    .line 605
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->retainedPause()Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;

    move-result-object v0

    .line 606
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-eqz v1, :cond_b

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    goto :goto_18

    :cond_b
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-eqz v1, :cond_12

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    goto :goto_18

    .line 607
    :cond_12
    if-nez v0, :cond_16

    const/4 v0, 0x0

    goto :goto_18

    :cond_16
    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    .line 606
    :goto_18
    return-object v0
.end method

.method private static documentPositionNow()J
    .registers 6

    .line 712
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->positionNow()J

    move-result-wide v0

    .line 714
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

    .line 715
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

    .line 702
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

    .line 703
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_65

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    if-eqz v0, :cond_65

    .line 704
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->retainedPause()Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;

    move-result-object v0

    if-nez v0, :cond_65

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->HISTORICAL:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    .line 705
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

    .line 707
    :cond_4b
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->sequence:J

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalAttempt:J

    .line 708
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->HISTORICAL:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->start(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V

    .line 709
    return-void

    .line 706
    :cond_65
    :goto_65
    return-void
.end method

.method public static guardProgressTask(Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .registers 8

    .line 270
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    .line 271
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    .line 272
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    .line 273
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$6;

    move-object v4, p0

    invoke-direct/range {v0 .. v6}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$6;-><init>(JLcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Ljava/lang/Runnable;J)V

    return-object v0
.end method

.method static healthChanged()V
    .registers 1

    .line 616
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

    .line 618
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->diagnosticState(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)[J

    move-result-object v0

    .line 619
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

    .line 620
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->externalSelected()Z

    move-result v0

    if-eqz v0, :cond_22

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->healthState(Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;)V

    return-void

    .line 621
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

    .line 622
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    .line 623
    if-nez v0, :cond_38

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->current()Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v4

    goto :goto_3c

    :cond_38
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v4

    :goto_3c
    iput-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 624
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->readiness(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)I

    move-result v4

    iput v4, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->metadata:I

    .line 625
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

    .line 626
    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalAwaitProgress:Z

    if-eqz v0, :cond_57

    const/4 v1, 0x6

    goto :goto_68

    :cond_57
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    if-nez v0, :cond_5c

    goto :goto_68

    .line 627
    :cond_5c
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->observedElapsedMs:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    invoke-static {v0, v1, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->age(JJ)I

    move-result v1

    :goto_68
    iput v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->sampleAge:I

    .line 628
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->HISTORICAL:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-virtual {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->healthState(Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;)V

    .line 629
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->displayDocument()Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    move-result-object v0

    .line 630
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

    .line 631
    :cond_8b
    return-void
.end method

.method private static invalidatePausedDisplay(I)V
    .registers 3

    .line 586
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pausedDisplay:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;

    .line 587
    if-eqz v0, :cond_b

    const/16 v1, 0x28

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v1, p0, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->repair(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 588
    :cond_b
    const/4 p0, 0x0

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pausedDisplay:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;

    .line 589
    return-void
.end method

.method private static mainThread()Z
    .registers 2

    .line 728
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

    .line 292
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->mainThread()Z

    move-result v0

    if-eqz v0, :cond_24

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-nez v0, :cond_b

    goto :goto_24

    .line 294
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

    .line 297
    :cond_17
    goto :goto_23

    .line 295
    :catch_18
    move-exception p0

    .line 296
    const/16 v0, 0x9

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->clearTrack(I)V

    const-string v0, "metadata"

    invoke-static {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 298
    :goto_23
    return-void

    .line 292
    :cond_24
    :goto_24
    return-void
.end method

.method public static onMetadataRemoved(I)V
    .registers 2

    .line 301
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

    .line 302
    :cond_17
    return-void
.end method

.method public static declared-synchronized onNativeIngress()V
    .registers 3

    const-class v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;

    monitor-enter v0

    .line 174
    :try_start_3
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 175
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->HISTORICAL:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->cancelPending()V

    .line 176
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->MAIN:Landroid/os/Handler;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INVALIDATE:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->MAIN:Landroid/os/Handler;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INVALIDATE:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_1d

    .line 177
    monitor-exit v0

    return-void

    .line 173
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

    .line 361
    const/4 v0, 0x0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->source(I)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v1

    const/16 v2, 0x1a

    invoke-static {v2, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 362
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    .line 363
    if-eqz v0, :cond_30

    iget v1, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-eq v1, p0, :cond_13

    goto :goto_30

    .line 364
    :cond_13
    const-class v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;

    monitor-enter v1

    .line 365
    :try_start_16
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;

    invoke-direct {v2, v0, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;-><init>(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;IZ)V

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pendingState:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;

    .line 366
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->MAIN:Landroid/os/Handler;

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->APPLY_STATE:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 367
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->MAIN:Landroid/os/Handler;

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->APPLY_STATE:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 368
    monitor-exit v1

    .line 369
    return-void

    .line 368
    :catchall_2d
    move-exception p0

    monitor-exit v1
    :try_end_2f
    .catchall {:try_start_16 .. :try_end_2f} :catchall_2d

    throw p0

    .line 363
    :cond_30
    :goto_30
    return-void
.end method

.method public static onProgress(I)V
    .registers 18

    .line 336
    move/from16 v0, p0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->mainThread()Z

    move-result v1

    if-eqz v1, :cond_9b

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v1, :cond_9b

    if-gez v0, :cond_10

    goto/16 :goto_9b

    .line 338
    :cond_10
    :try_start_10
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->refreshTrack()V

    .line 339
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-nez v1, :cond_18

    return-void

    .line 340
    :cond_18
    sget-wide v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalProgressReceiptMs:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-ltz v1, :cond_23

    .line 341
    sget-wide v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalProgressReceiptMs:J

    goto :goto_27

    :cond_23
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 342
    :goto_27
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    sub-long/2addr v5, v1

    .line 343
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->retainedPause()Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;

    move-result-object v7

    .line 344
    sget-boolean v8, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    const-wide/16 v9, 0x1388

    if-nez v8, :cond_46

    cmp-long v8, v5, v3

    if-ltz v8, :cond_3e

    cmp-long v8, v5, v9

    if-lez v8, :cond_46

    :cond_3e
    int-to-long v11, v0

    invoke-static {v11, v12}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pausedDocumentAt(J)Z

    move-result v8

    if-eqz v8, :cond_46

    return-void

    .line 345
    :cond_46
    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    .line 347
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->positionNow()J

    move-result-wide v11

    .line 348
    int-to-long v13, v0

    sget-wide v15, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->progressMs:J

    cmp-long v0, v13, v15

    if-ltz v0, :cond_5f

    sub-long v11, v13, v11

    invoke-static {v11, v12}, Ljava/lang/Math;->abs(J)J

    move-result-wide v11

    cmp-long v0, v11, v9

    if-lez v0, :cond_68

    .line 349
    :cond_5f
    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    const/4 v0, -0x1

    sput v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeIndex:I

    .line 350
    const/4 v0, 0x1

    sput-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->metadataFallback:Z

    .line 352
    :cond_68
    const/4 v0, 0x0

    sput-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalAwaitProgress:Z

    .line 353
    if-eqz v7, :cond_7b

    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    if-nez v0, :cond_7b

    iget-wide v7, v7, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;->progressMs:J

    cmp-long v0, v13, v7

    if-nez v0, :cond_7b

    cmp-long v0, v5, v9

    if-lez v0, :cond_80

    :cond_7b
    const/16 v0, 0x10

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->invalidatePausedDisplay(I)V

    .line 354
    :cond_80
    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    if-eqz v0, :cond_85

    move-wide v3, v5

    :cond_85
    add-long/2addr v3, v13

    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    invoke-static {v3, v4, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->setPosition(JZ)V

    .line 355
    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    invoke-static {v1, v2, v13, v14, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->captureHistorical(JJZ)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V
    :try_end_93
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_10 .. :try_end_93} :catch_94
    .catch Ljava/lang/RuntimeException; {:try_start_10 .. :try_end_93} :catch_94

    .line 356
    goto :goto_9a

    :catch_94
    move-exception v0

    const-string v1, "progress"

    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 357
    :goto_9a
    return-void

    .line 336
    :cond_9b
    :goto_9b
    return-void
.end method

.method public static onSeek(II)V
    .registers 4

    .line 306
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->mainThread()Z

    move-result v0

    if-eqz v0, :cond_3a

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eqz v0, :cond_3a

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-ne v0, p0, :cond_3a

    if-gez p1, :cond_13

    goto :goto_3a

    .line 307
    :cond_13
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->HISTORICAL:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->cancelPending()V

    .line 308
    sget-boolean p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    .line 309
    const/4 v0, 0x1

    sput-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalAwaitProgress:Z

    .line 310
    const/4 v0, 0x5

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->clearTrack(I)V

    .line 311
    :try_start_26
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->refreshTrack()V
    :try_end_29
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_26 .. :try_end_29} :catch_2c
    .catch Ljava/lang/RuntimeException; {:try_start_26 .. :try_end_29} :catch_2a

    .line 312
    goto :goto_32

    :catch_2a
    move-exception v0

    goto :goto_2d

    :catch_2c
    move-exception v0

    :goto_2d
    const-string v1, "historical_seek"

    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 314
    :goto_32
    int-to-long v0, p1

    invoke-static {v0, v1, p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->setPosition(JZ)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    .line 315
    return-void

    .line 306
    :cond_3a
    :goto_3a
    return-void
.end method

.method public static onSourceChanged(I)V
    .registers 2

    .line 146
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->mainThread()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 147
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

    .line 148
    :cond_18
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    .line 149
    return-void
.end method

.method private static pauseDocumentAvailable()Z
    .registers 7

    .line 579
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-eqz v0, :cond_48

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->timed()Z

    move-result v0

    if-eqz v0, :cond_48

    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocumentPresented:Z

    if-nez v0, :cond_46

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-nez v0, :cond_46

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    if-eqz v0, :cond_48

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    iget-boolean v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->closed:Z

    if-nez v0, :cond_48

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-ne v0, v1, :cond_48

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    iget-wide v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->ingress:J

    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_48

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v0, :cond_48

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    .line 582
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->documentPositionNow()J

    move-result-wide v5

    invoke-virtual/range {v1 .. v6}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->retainsRestDocument(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;J)Z

    move-result v0

    if-eqz v0, :cond_48

    :cond_46
    const/4 v0, 0x1

    goto :goto_49

    :cond_48
    const/4 v0, 0x0

    .line 579
    :goto_49
    return v0
.end method

.method private static pauseRetirementRejection(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;J)I
    .registers 10

    .line 524
    if-eqz p0, :cond_102

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    if-ne p0, v0, :cond_102

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->closed:Z

    if-nez v0, :cond_102

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->provider:Ljava/lang/String;

    .line 527
    const-string v1, "historical.metadata.search"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    goto/16 :goto_102

    .line 528
    :cond_16
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    const/4 v1, 0x2

    if-eqz v0, :cond_101

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    .line 529
    invoke-virtual {v0}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_101

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-nez v0, :cond_2b

    goto/16 :goto_101

    .line 531
    :cond_2b
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eq v0, v2, :cond_33

    const/4 p0, 0x3

    return p0

    .line 532
    :cond_33
    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->ingress:J

    sget-wide v4, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    cmp-long v0, v2, v4

    if-nez v0, :cond_ff

    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    .line 533
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-eqz v0, :cond_49

    goto/16 :goto_ff

    .line 534
    :cond_49
    if-eqz p1, :cond_fd

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalSample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    if-ne p1, v0, :cond_fd

    iget-object v0, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eq v0, v2, :cond_57

    goto/16 :goto_fd

    .line 537
    :cond_57
    iget v0, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->state:I

    if-eq v0, v1, :cond_5d

    const/4 p0, 0x6

    return p0

    .line 538
    :cond_5d
    iget-wide v2, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->positionMs:J

    sget-wide v4, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->progressMs:J

    cmp-long v0, v2, v4

    if-eqz v0, :cond_67

    const/4 p0, 0x7

    return p0

    .line 539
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

    .line 541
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

    .line 543
    :cond_8a
    sget-boolean p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    if-eqz p0, :cond_91

    const/16 p0, 0xa

    return p0

    .line 544
    :cond_91
    sget-boolean p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->explicitPlayback:Z

    if-nez p0, :cond_98

    const/16 p0, 0xb

    return p0

    .line 545
    :cond_98
    sget-boolean p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalAwaitProgress:Z

    if-eqz p0, :cond_9f

    const/16 p0, 0xc

    return p0

    .line 546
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

    .line 549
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

    .line 551
    :cond_c7
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPauseSelection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result p0

    if-eqz p0, :cond_ee

    .line 552
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->permitsAnonymousOem()Z

    move-result p0

    if-nez p0, :cond_d6

    goto :goto_ee

    .line 553
    :cond_d6
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPause:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->positionMs:J

    iget-wide p0, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->positionMs:J

    cmp-long p0, p2, p0

    if-eqz p0, :cond_e3

    const/16 p0, 0x10

    return p0

    .line 554
    :cond_e3
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pauseDocumentAvailable()Z

    move-result p0

    if-nez p0, :cond_ec

    const/16 p0, 0x11

    return p0

    .line 555
    :cond_ec
    const/4 p0, 0x0

    return p0

    .line 552
    :cond_ee
    :goto_ee
    const/16 p0, 0xf

    return p0

    .line 550
    :cond_f1
    :goto_f1
    const/16 p0, 0xe

    return p0

    .line 548
    :cond_f4
    :goto_f4
    const/16 p0, 0xd

    return p0

    .line 542
    :cond_f7
    :goto_f7
    const/16 p0, 0x9

    return p0

    .line 540
    :cond_fa
    :goto_fa
    const/16 p0, 0x8

    return p0

    .line 536
    :cond_fd
    :goto_fd
    const/4 p0, 0x5

    return p0

    .line 533
    :cond_ff
    :goto_ff
    const/4 p0, 0x4

    return p0

    .line 530
    :cond_101
    :goto_101
    return v1

    .line 527
    :cond_102
    :goto_102
    const/4 p0, 0x1

    return p0
.end method

.method private static pausedDocumentAt(J)Z
    .registers 9

    .line 560
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->retainedPause()Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;

    move-result-object v0

    .line 561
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

    .line 562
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

    .line 563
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

    .line 566
    const-string v3, "historical.metadata.search"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_cb

    .line 567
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

    .line 570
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

    .line 562
    :goto_cc
    return v1
.end method

.method private static positionNow()J
    .registers 9

    .line 423
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->progressMs:J

    .line 424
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

    .line 425
    :cond_14
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    .line 426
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

    .line 153
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->current()Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v0

    .line 155
    const/4 v1, 0x0

    :try_start_5
    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 156
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->permitsAnonymousOem()Z

    move-result v1

    const/4 v2, 0x2

    if-nez v1, :cond_13

    .line 157
    invoke-static {v2, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return-void

    .line 159
    :cond_13
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    .line 160
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    .line 161
    invoke-static {p1, p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->window(Ljava/util/List;I)Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    move-result-object p1

    .line 163
    if-nez p1, :cond_25

    invoke-static {v2, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return-void

    .line 164
    :cond_25
    const-class v6, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;

    monitor-enter v6
    :try_end_28
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_28} :catch_46

    .line 165
    :try_start_28
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;

    move v5, p0

    move-wide v2, v3

    move-object v4, p1

    invoke-direct/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;-><init>(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;JLcom/hozonauto/netahome/dockcard/media/LyricDocument;I)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pendingNative:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;

    .line 166
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->MAIN:Landroid/os/Handler;

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->APPLY_NATIVE:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 167
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->MAIN:Landroid/os/Handler;

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->APPLY_NATIVE:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 168
    monitor-exit v6

    .line 169
    goto :goto_4d

    .line 168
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

    .line 169
    :catch_46
    move-exception v0

    move-object p0, v0

    const-string p1, "native_input"

    invoke-static {p1, p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 170
    :goto_4d
    return-void
.end method

.method public static refreshExternal()V
    .registers 1

    .line 679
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

    .line 372
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->externalSelected()Z

    move-result v0

    if-eqz v0, :cond_10

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eqz v0, :cond_f

    const/16 v0, 0x8

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->clearTrack(I)V

    :cond_f
    return-void

    .line 373
    :cond_10
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    .line 374
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->source()I

    move-result v3

    .line 375
    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->media(I)Ljava/lang/Object;

    move-result-object v2

    .line 376
    if-nez v2, :cond_22

    const/4 v4, 0x0

    goto :goto_2b

    :cond_22
    sget-wide v4, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->generation:J

    const-wide/16 v6, 0x1

    add-long/2addr v4, v6

    invoke-static {v3, v2, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->track(ILjava/lang/Object;J)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v4

    .line 377
    :goto_2b
    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    cmp-long v5, v0, v5

    if-eqz v5, :cond_36

    return-void

    .line 378
    :cond_36
    if-nez v4, :cond_41

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eqz v0, :cond_40

    const/4 v0, 0x6

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->clearTrack(I)V

    :cond_40
    return-void

    .line 379
    :cond_41
    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-virtual {v4, v5}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->sameSong(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Z

    move-result v5

    if-eqz v5, :cond_71

    sget-wide v5, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    cmp-long v5, v5, v0

    if-eqz v5, :cond_50

    goto :goto_71

    .line 394
    :cond_50
    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->explicitPlayback:Z

    if-nez v0, :cond_70

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    if-nez v0, :cond_70

    .line 395
    const-string v0, "isPlaying"

    invoke-static {v2, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 396
    sget-boolean v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    if-eq v0, v1, :cond_d1

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->positionNow()J

    move-result-wide v1

    invoke-static {v1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->setPosition(JZ)V

    goto :goto_d1

    .line 394
    :cond_70
    :goto_70
    goto :goto_d1

    .line 380
    :cond_71
    :goto_71
    const/4 v5, 0x7

    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->clearTrack(I)V

    .line 381
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    .line 382
    const-string v5, "getProgress"

    invoke-static {v2, v5}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->longValue()J

    move-result-wide v14

    .line 383
    const-string v5, "isPlaying"

    invoke-static {v2, v5}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    .line 384
    const-class v16, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;

    monitor-enter v16

    .line 385
    :try_start_94
    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    cmp-long v5, v0, v5

    if-eqz v5, :cond_a0

    monitor-exit v16

    return-void

    .line 386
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

    .line 388
    sput-wide v18, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    .line 389
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->healthChanged()V

    .line 390
    monitor-exit v16
    :try_end_c6
    .catchall {:try_start_94 .. :try_end_c6} :catchall_d2

    .line 391
    invoke-static {v14, v15, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->setPosition(JZ)V

    .line 393
    sget-boolean v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->historicalAwaitProgress:Z

    if-nez v1, :cond_70

    invoke-static {v12, v13, v14, v15, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->captureHistorical(JJZ)V

    goto :goto_70

    .line 398
    :cond_d1
    :goto_d1
    return-void

    .line 390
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

    .line 719
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->release(Lcom/hozonauto/netahome/dockcard/media/LyricHost;Z)V

    .line 720
    return-void
.end method

.method static release(Lcom/hozonauto/netahome/dockcard/media/LyricHost;Z)V
    .registers 3

    .line 723
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eq v0, p0, :cond_5

    return-void

    .line 724
    :cond_5
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->stop()V

    .line 725
    const/16 v0, 0xa

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->clearTrack(I)V

    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->dispose(Z)V

    .line 726
    return-void
.end method

.method static render()V
    .registers 35

    .line 633
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->mainThread()Z

    move-result v0

    if-eqz v0, :cond_1ab

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-nez v0, :cond_c

    goto/16 :goto_1ab

    .line 634
    :cond_c
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->externalSelected()Z

    move-result v0

    if-eqz v0, :cond_26

    .line 635
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eqz v0, :cond_1b

    const/16 v0, 0x8

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->clearTrack(I)V

    .line 636
    :cond_1b
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->present(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V

    .line 637
    const/16 v0, 0xe

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(I)V

    .line 638
    return-void

    .line 640
    :cond_26
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->stop()V

    .line 641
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

    .line 642
    :cond_3d
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->ensureHistoricalProvider()V

    .line 643
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 644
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

    .line 645
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    iput-boolean v1, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->closed:Z

    sput-object v5, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    sput-object v5, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    .line 646
    sput-boolean v4, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocumentPresented:Z

    .line 647
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->restorePlayback()V

    .line 649
    :cond_63
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    const/4 v6, -0x1

    if-eqz v0, :cond_78

    sget-wide v7, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeAtMs:J

    sub-long v7, v2, v7

    const-wide/16 v9, 0x7530

    cmp-long v0, v7, v9

    if-ltz v0, :cond_78

    .line 650
    sput-object v5, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    sput v6, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeIndex:I

    sput-boolean v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->metadataFallback:Z

    .line 652
    :cond_78
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->retainedPause()Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;

    move-result-object v0

    .line 653
    if-nez v0, :cond_83

    .line 654
    const/16 v7, 0xa

    invoke-static {v7}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->invalidatePausedDisplay(I)V

    .line 656
    :cond_83
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->displayDocument()Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    move-result-object v7

    .line 657
    if-eqz v0, :cond_90

    iget-object v8, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-ne v7, v8, :cond_90

    iget-wide v8, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;->positionMs:J

    goto :goto_94

    :cond_90
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->documentPositionNow()J

    move-result-wide v8

    :goto_94
    move-wide v13, v8

    .line 658
    if-nez v7, :cond_99

    move v8, v6

    goto :goto_a4

    :cond_99
    sget-object v8, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-ne v7, v8, :cond_a0

    sget v8, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeIndex:I

    goto :goto_a4

    :cond_a0
    invoke-virtual {v7, v13, v14}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->indexAt(J)I

    move-result v8

    .line 659
    :goto_a4
    sget-object v9, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    const-wide/16 v10, 0x0

    if-ne v7, v9, :cond_b0

    sget-wide v15, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeDurationMs:J

    move-wide/from16 v23, v15

    move-wide v15, v2

    goto :goto_ca

    .line 660
    :cond_b0
    if-nez v7, :cond_b8

    const-wide/16 v15, 0x1f40

    move-wide/from16 v23, v15

    move-wide v15, v2

    goto :goto_ca

    :cond_b8
    sget-object v9, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-nez v9, :cond_bf

    move-wide v15, v2

    move-wide v1, v10

    goto :goto_c4

    :cond_bf
    sget-object v9, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-wide v15, v2

    iget-wide v1, v9, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    :goto_c4
    invoke-virtual {v7, v8, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lineDuration(IJ)J

    move-result-wide v1

    move-wide/from16 v23, v1

    .line 661
    :goto_ca
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-ne v7, v1, :cond_dd

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->positionNow()J

    move-result-wide v1

    sget-wide v17, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeLineProgressMs:J

    sub-long v1, v1, v17

    invoke-static {v10, v11, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    move-wide/from16 v25, v1

    goto :goto_e8

    .line 662
    :cond_dd
    if-nez v7, :cond_e2

    move-wide/from16 v25, v10

    goto :goto_e8

    :cond_e2
    invoke-virtual {v7, v8, v13, v14}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->elapsedInLine(IJ)J

    move-result-wide v1

    move-wide/from16 v25, v1

    .line 663
    :goto_e8
    const-class v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;

    monitor-enter v1

    .line 664
    :try_start_eb
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eqz v2, :cond_fd

    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->trackIngress:J

    sget-object v9, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v9}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v17

    cmp-long v2, v2, v17

    if-nez v2, :cond_fd

    const/4 v2, 0x1

    goto :goto_fe

    :cond_fd
    move v2, v4

    .line 665
    :goto_fe
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v2, :cond_104

    move-object v9, v7

    goto :goto_105

    :cond_104
    move-object v9, v5

    .line 666
    :goto_105
    sget-object v12, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-ne v7, v12, :cond_10b

    move-object v0, v7

    goto :goto_114

    :cond_10b
    if-eqz v0, :cond_112

    iget-object v12, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-ne v7, v12, :cond_112

    goto :goto_114

    :cond_112
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    :goto_114
    sget-object v12, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    .line 665
    invoke-virtual {v3, v9, v0, v12}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->frame(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    move-result-object v32

    .line 667
    move-wide v9, v10

    sget-wide v11, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->progressMs:J

    sget-wide v17, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->positionAtMs:J

    cmp-long v0, v17, v9

    if-gtz v0, :cond_127

    const-wide/16 v9, -0x1

    :goto_125
    move-wide v15, v9

    goto :goto_12c

    :cond_127
    sget-wide v9, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->positionAtMs:J

    sub-long v9, v15, v9

    goto :goto_125

    :goto_12c
    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    if-eqz v0, :cond_133

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_134

    :cond_133
    const/4 v0, 0x0

    :goto_134
    move/from16 v17, v0

    sget-boolean v18, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    move-object/from16 v10, v32

    invoke-virtual/range {v10 .. v18}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->clock(JJJFZ)V

    .line 668
    if-eqz v2, :cond_141

    const/4 v0, 0x2

    goto :goto_142

    :cond_141
    const/4 v0, 0x7

    :goto_142
    move/from16 v29, v0

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    .line 669
    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision()J

    move-result-wide v9

    if-eqz v2, :cond_151

    move/from16 v33, v8

    goto :goto_153

    :cond_151
    move/from16 v33, v6

    .line 668
    :goto_153
    const/16 v28, 0x35

    const/16 v30, 0x0

    const/16 v34, 0x0

    move-object/from16 v27, v32

    move-wide/from16 v31, v9

    invoke-virtual/range {v27 .. v34}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->event(IIIJIZ)V

    move-object/from16 v32, v27

    .line 670
    sget-object v20, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v2, :cond_169

    move-object/from16 v21, v7

    goto :goto_16b

    :cond_169
    move-object/from16 v21, v5

    :goto_16b
    if-eqz v2, :cond_170

    move/from16 v22, v8

    goto :goto_172

    :cond_170
    move/from16 v22, v6

    :goto_172
    sget-boolean v27, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    sget-wide v28, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->generation:J

    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->metadataFallback:Z

    if-nez v0, :cond_180

    if-nez v2, :cond_17d

    goto :goto_180

    :cond_17d
    move/from16 v30, v4

    goto :goto_182

    :cond_180
    :goto_180
    const/16 v30, 0x1

    :goto_182
    sget-object v31, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-virtual/range {v20 .. v32}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->present(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;IJJZJZLcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/LyricFrame;)Z

    move-result v0

    .line 672
    if-eqz v0, :cond_19f

    if-eqz v2, :cond_19f

    if-eqz v7, :cond_19f

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-ne v7, v0, :cond_19f

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    if-eqz v0, :cond_19f

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    iget-boolean v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->closed:Z

    if-nez v0, :cond_19f

    const/16 v19, 0x1

    goto :goto_1a1

    :cond_19f
    move/from16 v19, v4

    :goto_1a1
    sput-boolean v19, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocumentPresented:Z

    .line 674
    monitor-exit v1
    :try_end_1a4
    .catchall {:try_start_eb .. :try_end_1a4} :catchall_1a8

    .line 675
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->scheduleExpiry()V

    .line 676
    return-void

    .line 674
    :catchall_1a8
    move-exception v0

    :try_start_1a9
    monitor-exit v1
    :try_end_1aa
    .catchall {:try_start_1a9 .. :try_end_1aa} :catchall_1a8

    throw v0

    .line 633
    :cond_1ab
    :goto_1ab
    return-void
.end method

.method private static restorePlayback()V
    .registers 2

    .line 611
    :try_start_0
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v0, :cond_7

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->refreshTrack()V
    :try_end_7
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_7} :catch_8
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_7} :catch_8

    .line 612
    :cond_7
    goto :goto_13

    :catch_8
    move-exception v0

    const/16 v1, 0x9

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->clearTrack(I)V

    const-string v1, "playback_restore"

    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 613
    :goto_13
    return-void
.end method

.method private static retainedPause()Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;
    .registers 5

    .line 592
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pausedDisplay:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;

    .line 601
    if-eqz v0, :cond_86

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-ne v1, v2, :cond_86

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v1, :cond_86

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    .line 593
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

    .line 594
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

    .line 600
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v1

    if-eqz v1, :cond_86

    .line 601
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->permitsAnonymousOem()Z

    move-result v1

    if-eqz v1, :cond_86

    goto :goto_87

    :cond_86
    const/4 v0, 0x0

    .line 593
    :goto_87
    return-object v0
.end method

.method static retireHistoricalPause(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;)Z
    .registers 12

    .line 503
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol;->requireLocalMain()V

    .line 504
    const-class v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;

    monitor-enter v1

    .line 505
    :try_start_6
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 506
    invoke-static {p0, p1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pauseRetirementRejection(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;J)I

    move-result v0

    .line 507
    if-nez p0, :cond_13

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    goto :goto_15

    :cond_13
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    :goto_15
    invoke-static {v2, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->pauseRetirementBoundary(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;I)V

    .line 508
    const/16 v2, 0x27

    const/4 v3, 0x0

    if-eqz v0, :cond_41

    .line 509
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

    .line 511
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPauseSelection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p0

    const/4 p1, 0x7

    invoke-static {v2, p1, p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->repair(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 512
    :cond_3f
    monitor-exit v1

    return v3

    .line 514
    :cond_41
    new-instance v4, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;

    sget-object v7, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPauseSelection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->documentPositionNow()J

    move-result-wide v8

    move-object v5, p0

    move-object v6, p1

    invoke-direct/range {v4 .. v9}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;-><init>(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    sput-object v4, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->pausedDisplay:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;

    .line 515
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p0

    const/4 p1, 0x1

    invoke-static {v2, p1, p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->repair(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 516
    iput-boolean p1, v5, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->closed:Z

    const/4 p0, 0x0

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    sput-boolean v3, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocumentPresented:Z

    .line 517
    monitor-exit v1
    :try_end_64
    .catchall {:try_start_6 .. :try_end_64} :catchall_68

    .line 518
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    .line 519
    return p1

    .line 517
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

    .line 682
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->EXPIRY:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 683
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 684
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

    .line 685
    :goto_21
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-eqz v2, :cond_2e

    sget-wide v7, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeAtMs:J

    const-wide/16 v9, 0x7530

    add-long/2addr v7, v9

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    .line 686
    :cond_2e
    sget-boolean v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    if-eqz v2, :cond_4d

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-nez v2, :cond_4d

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-eqz v2, :cond_4d

    .line 687
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->documentPositionNow()J

    move-result-wide v7

    invoke-virtual {v2, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->nextChangeDelay(J)J

    move-result-wide v7

    .line 688
    cmp-long v2, v7, v3

    if-eqz v2, :cond_4d

    add-long/2addr v7, v0

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    .line 690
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

    .line 691
    :cond_63
    return-void
.end method

.method private static setPosition(JZ)V
    .registers 9

    .line 430
    const-wide/16 v0, 0x0

    if-nez p2, :cond_e

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    sget-wide v4, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->progressMs:J

    cmp-long v2, v2, v4

    if-eqz v2, :cond_13

    .line 431
    :cond_e
    const/16 v2, 0x10

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->invalidatePausedDisplay(I)V

    .line 433
    :cond_13
    if-eqz p2, :cond_1a

    const/4 v2, 0x0

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPause:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->confirmedPauseSelection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 434
    :cond_1a
    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    sput-wide p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->progressMs:J

    sput-boolean p2, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->playing:Z

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p0

    sput-wide p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->positionAtMs:J

    .line 435
    return-void
.end method

.method static submit(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;JIIJLjava/lang/String;)Z
    .registers 26

    .line 454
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
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_9 .. :try_end_10} :catch_e3
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_10} :catch_e1

    .line 457
    :cond_10
    nop

    .line 458
    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    if-eqz v6, :cond_e0

    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    iget-object v6, v6, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v6}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v6

    if-eqz v6, :cond_e0

    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    if-ne v0, v6, :cond_e0

    iget-boolean v6, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->closed:Z

    if-nez v6, :cond_e0

    iget-object v6, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    sget-object v7, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-ne v6, v7, :cond_e0

    iget-wide v6, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->ingress:J

    sget-object v8, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    .line 459
    invoke-virtual {v8}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v8

    cmp-long v6, v6, v8

    if-eqz v6, :cond_3b

    goto/16 :goto_e0

    .line 460
    :cond_3b
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    iget-wide v8, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->lastReceivedMs:J

    sub-long/2addr v6, v8

    const-wide/16 v8, 0x3a98

    cmp-long v6, v6, v8

    if-ltz v6, :cond_4c

    .line 461
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->disconnect(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;)V

    return v5

    .line 463
    :cond_4c
    nop

    .line 464
    const/4 v6, 0x0

    const/4 v7, 0x1

    if-ne v1, v7, :cond_58

    .line 465
    invoke-static/range {p7 .. p7}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->parse(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    move-result-object v10

    .line 466
    if-nez v10, :cond_59

    return v5

    .line 464
    :cond_58
    move-object v10, v6

    .line 468
    :cond_59
    const-class v11, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;

    monitor-enter v11

    .line 469
    :try_start_5c
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    .line 470
    sget-object v14, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    if-ne v0, v14, :cond_db

    iget-boolean v14, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->closed:Z

    if-nez v14, :cond_db

    iget-object v14, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    sget-object v15, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-ne v14, v15, :cond_db

    iget-wide v14, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->ingress:J

    sget-object v16, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->INGRESS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual/range {v16 .. v16}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v16

    cmp-long v14, v14, v16

    if-nez v14, :cond_db

    iget-wide v14, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->lastReceivedMs:J

    sub-long v14, v12, v14

    cmp-long v8, v14, v8

    if-ltz v8, :cond_83

    goto :goto_db

    .line 472
    :cond_83
    move-wide/from16 v8, p1

    iput-wide v8, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->lastSequence:J

    iput-wide v12, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->lastReceivedMs:J

    .line 473
    const/4 v8, 0x4

    if-eq v1, v8, :cond_d0

    .line 474
    const/16 v9, 0x10

    invoke-static {v9}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->invalidatePausedDisplay(I)V

    .line 475
    const/4 v9, 0x3

    if-ne v1, v7, :cond_99

    sput-object v10, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    sput-boolean v5, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocumentPresented:Z

    goto :goto_9f

    .line 476
    :cond_99
    if-ne v1, v9, :cond_9f

    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    sput-boolean v5, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocumentPresented:Z

    .line 477
    :cond_9f
    :goto_9f
    sget-wide v12, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->progressMs:J

    cmp-long v10, v3, v12

    const/4 v12, -0x1

    if-ltz v10, :cond_b6

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->positionNow()J

    move-result-wide v13

    sub-long v13, v3, v13

    invoke-static {v13, v14}, Ljava/lang/Math;->abs(J)J

    move-result-wide v13

    const-wide/16 v15, 0x1388

    cmp-long v10, v13, v15

    if-lez v10, :cond_bc

    .line 478
    :cond_b6
    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    sput v12, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeIndex:I

    sput-boolean v7, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->metadataFallback:Z

    .line 480
    :cond_bc
    if-ne v2, v7, :cond_c0

    move v10, v7

    goto :goto_c1

    :cond_c0
    move v10, v5

    :goto_c1
    invoke-static {v3, v4, v10}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->setPosition(JZ)V

    .line 481
    if-ne v2, v9, :cond_d0

    .line 482
    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeWindow:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    sput v12, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->nativeIndex:I

    sput-boolean v7, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->metadataFallback:Z

    .line 483
    sput-boolean v5, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->providerDocumentPresented:Z

    .line 486
    :cond_d0
    monitor-exit v11
    :try_end_d1
    .catchall {:try_start_5c .. :try_end_d1} :catchall_dd

    .line 487
    if-ne v1, v8, :cond_d7

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->disconnect(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;)V

    return v7

    .line 488
    :cond_d7
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    return v7

    .line 471
    :cond_db
    :goto_db
    :try_start_db
    monitor-exit v11

    return v5

    .line 486
    :catchall_dd
    move-exception v0

    monitor-exit v11
    :try_end_df
    .catchall {:try_start_db .. :try_end_df} :catchall_dd

    throw v0

    .line 459
    :cond_e0
    :goto_e0
    return v5

    .line 455
    :catch_e1
    move-exception v0

    goto :goto_e4

    :catch_e3
    move-exception v0

    .line 456
    :goto_e4
    const/16 v1, 0x9

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->clearTrack(I)V

    const-string v1, "provider_track"

    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    return v5
.end method
