.class public final Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;
.super Ljava/lang/Object;
.source "HistoricalLyricProvider.java"

# interfaces
.implements Lcom/hozonauto/netahome/dockcard/media/NativeLyricAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;,
        Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$PlaybackReader;,
        Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Cached;,
        Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;
    }
.end annotation


# static fields
.field private static final CACHE_CHARS:I = 0x80000

.field private static final CACHE_ENTRIES:I = 0x10

.field private static final CACHE_TTL_MS:J = 0x1b7740L

.field private static final MAX_AGE_MS:J = 0x1388L

.field private static final POLL_MS:J = 0x3e8L

.field private static final RETRY_DELAYS_MS:[J


# instance fields
.field private final cache:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Cached;",
            ">;"
        }
    .end annotation
.end field

.field private cachedChars:I

.field private final client:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;

.field private volatile current:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

.field private failures:I

.field private final main:Landroid/os/Handler;

.field private final playback:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$PlaybackReader;

.field private retryAfter:J

.field private retryKey:Ljava/lang/String;

.field private final worker:Ljava/util/concurrent/ThreadPoolExecutor;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 31
    const/4 v0, 0x5

    new-array v0, v0, [J

    fill-array-data v0, :array_a

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->RETRY_DELAYS_MS:[J

    return-void

    nop

    :array_a
    .array-data 8
        0xbb8
        0x1388
        0x1f40
        0x2710
        0x3a98
    .end array-data
.end method

.method public constructor <init>(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$PlaybackReader;)V
    .registers 12

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->main:Landroid/os/Handler;

    .line 34
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->client:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;

    .line 35
    new-instance v1, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/ArrayBlockingQueue;

    const/4 v0, 0x1

    invoke-direct {v7, v0}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    new-instance v8, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$1;

    invoke-direct {v8, p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)V

    new-instance v9, Ljava/util/concurrent/ThreadPoolExecutor$AbortPolicy;

    invoke-direct {v9}, Ljava/util/concurrent/ThreadPoolExecutor$AbortPolicy;-><init>()V

    const/4 v2, 0x1

    const/4 v3, 0x1

    const-wide/16 v4, 0x1e

    invoke-direct/range {v1 .. v9}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;Ljava/util/concurrent/RejectedExecutionHandler;)V

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->worker:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 41
    new-instance v1, Ljava/util/LinkedHashMap;

    const/16 v2, 0x10

    const/high16 v3, 0x3f400000    # 0.75f

    invoke-direct {v1, v2, v3, v0}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->cache:Ljava/util/LinkedHashMap;

    .line 48
    if-eqz p1, :cond_47

    .line 49
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->playback:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$PlaybackReader;

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->worker:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    .line 50
    return-void

    .line 48
    :cond_47
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Captured historical playback required"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic access$000(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;Ljava/lang/Exception;)V
    .registers 3

    .line 18
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->backoff(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;Ljava/lang/Exception;)V

    return-void
.end method

.method static synthetic access$100(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Ljava/lang/String;
    .registers 1

    .line 18
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->cacheKey(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1000(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 18
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->put(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1100(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Ljava/util/concurrent/ThreadPoolExecutor;
    .registers 1

    .line 18
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->worker:Ljava/util/concurrent/ThreadPoolExecutor;

    return-object p0
.end method

.method static synthetic access$200(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Landroid/os/Handler;
    .registers 1

    .line 18
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$300(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;
    .registers 1

    .line 18
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->current:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    return-object p0
.end method

.method static synthetic access$302(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;
    .registers 2

    .line 18
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->current:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    return-object p1
.end method

.method static synthetic access$400(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$PlaybackReader;
    .registers 1

    .line 18
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->playback:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$PlaybackReader;

    return-object p0
.end method

.method static synthetic access$500(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 18
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->cached(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Ljava/util/LinkedHashMap;
    .registers 1

    .line 18
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->cache:Ljava/util/LinkedHashMap;

    return-object p0
.end method

.method static synthetic access$700(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;)V
    .registers 2

    .line 18
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->clearRetry(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;)V

    return-void
.end method

.method static synthetic access$800(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)J
    .registers 3

    .line 18
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->retryAfter:J

    return-wide v0
.end method

.method static synthetic access$900(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;
    .registers 1

    .line 18
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->client:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;

    return-object p0
.end method

.method private backoff(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;Ljava/lang/Exception;)V
    .registers 22

    .line 329
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->live()Z

    move-result v2

    if-eqz v2, :cond_56

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->key:Ljava/lang/String;

    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->retryKey:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_56

    invoke-static/range {p2 .. p2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->isServiceFailure(Ljava/lang/Exception;)Z

    move-result v2

    if-eqz v2, :cond_1b

    goto :goto_56

    .line 330
    :cond_1b
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->RETRY_DELAYS_MS:[J

    array-length v2, v2

    iget v3, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->failures:I

    add-int/lit8 v3, v3, 0x1

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    iput v2, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->failures:I

    .line 331
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->RETRY_DELAYS_MS:[J

    iget v5, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->failures:I

    add-int/lit8 v5, v5, -0x1

    aget-wide v4, v4, v5

    add-long/2addr v2, v4

    iput-wide v2, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->retryAfter:J

    .line 332
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticRequest:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v5, v2, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->generation:J

    iget v7, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticAttempts:I

    iget-wide v1, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->retryAfter:J

    .line 333
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    sub-long v13, v1, v8

    iget v1, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->failures:I

    int-to-long v1, v1

    .line 332
    const/4 v8, 0x0

    const/4 v9, 0x5

    const/4 v10, 0x0

    const-wide/16 v11, 0x1

    const-wide/16 v17, 0x0

    move-wide v15, v1

    invoke-static/range {v4 .. v18}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->lyrics(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JIIIIJJJJ)V

    .line 334
    return-void

    .line 329
    :cond_56
    :goto_56
    return-void
.end method

.method private static cacheKey(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Ljava/lang/String;
    .registers 4

    .line 298
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->id:Ljava/lang/String;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->part(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->title:Ljava/lang/String;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->part(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->artist:Ljava/lang/String;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->part(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->album:Ljava/lang/String;

    .line 299
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->part(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 298
    return-object p0
.end method

.method private cached(Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    .line 304
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 305
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->cache:Ljava/util/LinkedHashMap;

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 306
    :goto_e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_40

    .line 307
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Cached;

    .line 308
    iget-wide v4, v3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Cached;->created:J

    cmp-long v4, v0, v4

    if-ltz v4, :cond_31

    iget-wide v4, v3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Cached;->created:J

    sub-long v4, v0, v4

    const-wide/32 v6, 0x1b7740

    cmp-long v4, v4, v6

    if-lez v4, :cond_3f

    :cond_31
    iget v4, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->cachedChars:I

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Cached;->lrc:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v4, v3

    iput v4, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->cachedChars:I

    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    .line 309
    :cond_3f
    goto :goto_e

    .line 310
    :cond_40
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->cache:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Cached;

    if-nez p1, :cond_4c

    const/4 p1, 0x0

    goto :goto_4e

    :cond_4c
    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Cached;->lrc:Ljava/lang/String;

    :goto_4e
    return-object p1
.end method

.method private clearRetry(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;)V
    .registers 4

    .line 324
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->live()Z

    move-result v0

    if-eqz v0, :cond_19

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->key:Ljava/lang/String;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->retryKey:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_11

    goto :goto_19

    .line 325
    :cond_11
    const/4 p1, 0x0

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->failures:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->retryAfter:J

    .line 326
    return-void

    .line 324
    :cond_19
    :goto_19
    return-void
.end method

.method private static part(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 301
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private put(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 314
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->cache:Ljava/util/LinkedHashMap;

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Cached;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-direct {v1, p2, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Cached;-><init>(Ljava/lang/String;J)V

    invoke-virtual {v0, p1, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Cached;

    .line 315
    if-eqz p1, :cond_1e

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->cachedChars:I

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Cached;->lrc:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    sub-int/2addr v0, p1

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->cachedChars:I

    .line 316
    :cond_1e
    iget p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->cachedChars:I

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    add-int/2addr p1, p2

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->cachedChars:I

    .line 317
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->cache:Ljava/util/LinkedHashMap;

    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 318
    :goto_31
    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->cache:Ljava/util/LinkedHashMap;

    invoke-virtual {p2}, Ljava/util/LinkedHashMap;->size()I

    move-result p2

    const/16 v0, 0x10

    if-gt p2, v0, :cond_41

    iget p2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->cachedChars:I

    const/high16 v0, 0x80000

    if-le p2, v0, :cond_62

    :cond_41
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_62

    .line 319
    iget p2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->cachedChars:I

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Cached;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Cached;->lrc:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr p2, v0

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->cachedChars:I

    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    goto :goto_31

    .line 321
    :cond_62
    return-void
.end method


# virtual methods
.method public cancelPending()V
    .registers 2

    .line 75
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->current:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    .line 76
    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->cancelWork()V

    .line 77
    :cond_7
    return-void
.end method

.method healthState(Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;)V
    .registers 9

    .line 86
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->current:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    .line 87
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->cache:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->size()I

    move-result v1

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->bucket(I)I

    move-result v1

    iput v1, p1, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->cacheEntries:I

    .line 88
    if-nez v0, :cond_12

    const/4 v1, 0x0

    goto :goto_14

    :cond_12
    iget v1, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticCache:I

    :goto_14
    iput v1, p1, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->cacheState:I

    .line 89
    if-nez v0, :cond_1a

    const/4 v1, 0x1

    goto :goto_46

    :cond_1a
    iget-boolean v1, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->closed:Z

    if-nez v1, :cond_45

    iget-boolean v1, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->cancelled:Z

    if-eqz v1, :cond_23

    goto :goto_45

    :cond_23
    iget-boolean v1, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->documentSent:Z

    if-eqz v1, :cond_29

    const/4 v1, 0x4

    goto :goto_46

    .line 90
    :cond_29
    iget-boolean v1, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->busy:Z

    if-eqz v1, :cond_2f

    const/4 v1, 0x2

    goto :goto_46

    :cond_2f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->retryAfter:J

    .line 91
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceRetryAt()J

    move-result-wide v5

    .line 90
    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    cmp-long v1, v1, v3

    if-gez v1, :cond_43

    .line 91
    const/4 v1, 0x5

    goto :goto_46

    :cond_43
    const/4 v1, 0x6

    goto :goto_46

    .line 89
    :cond_45
    :goto_45
    const/4 v1, 0x7

    .line 91
    :goto_46
    iput v1, p1, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->requestState:I

    .line 92
    if-eqz v0, :cond_4e

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticRequest:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iput-object v0, p1, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 93
    :cond_4e
    return-void
.end method

.method public runningFor(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Z
    .registers 4

    .line 80
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol;->requireLocalMain()V

    .line 81
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->current:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    if-eqz v0, :cond_13

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-ne v1, p1, :cond_13

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->live()Z

    move-result p1

    if-eqz p1, :cond_13

    const/4 p1, 0x1

    goto :goto_14

    :cond_13
    const/4 p1, 0x0

    :goto_14
    return p1
.end method

.method public start(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V
    .registers 5

    .line 53
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol;->requireLocalMain()V

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->stop()V

    .line 54
    if-eqz p1, :cond_48

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->eligible(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_48

    .line 57
    :cond_f
    const/4 v0, 0x3

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 58
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->lyricIdentity(Landroid/content/Context;)V

    .line 59
    new-instance p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    invoke-direct {p1, p0, p2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;-><init>(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V

    .line 61
    iget-object p2, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->key:Ljava/lang/String;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->retryKey:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_38

    iget-object p2, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->key:Ljava/lang/String;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->retryKey:Ljava/lang/String;

    const/4 p2, 0x0

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->failures:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->retryAfter:J

    .line 62
    :cond_38
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->current:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    .line 63
    :try_start_3a
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->open()V
    :try_end_3d
    .catch Ljava/lang/RuntimeException; {:try_start_3a .. :try_end_3d} :catch_3e

    .line 64
    goto :goto_47

    :catch_3e
    move-exception p2

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->close()V

    const-string p1, "historical_start"

    invoke-static {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 65
    :goto_47
    return-void

    .line 55
    :cond_48
    :goto_48
    const/4 p1, 0x4

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return-void
.end method

.method public stop()V
    .registers 3

    .line 68
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol;->requireLocalMain()V

    .line 69
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->current:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->current:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    .line 70
    if-eqz v0, :cond_d

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->close()V

    .line 71
    :cond_d
    return-void
.end method
