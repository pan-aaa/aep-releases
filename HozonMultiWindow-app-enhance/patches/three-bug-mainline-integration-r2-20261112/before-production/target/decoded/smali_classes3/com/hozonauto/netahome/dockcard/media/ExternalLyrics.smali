.class public final Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;
.super Ljava/lang/Object;
.source "ExternalLyrics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;,
        Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;,
        Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;
    }
.end annotation


# static fields
.field private static final MAIN:Landroid/os/Handler;

.field private static final WORK:Ljava/util/concurrent/ThreadPoolExecutor;

.field private static current:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

.field private static generations:J


# direct methods
.method static constructor <clinit>()V
    .registers 11

    .line 24
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->MAIN:Landroid/os/Handler;

    .line 25
    new-instance v2, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v7, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v8, Ljava/util/concurrent/ArrayBlockingQueue;

    const/4 v0, 0x1

    invoke-direct {v8, v0}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    new-instance v9, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$1;

    invoke-direct {v9}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$1;-><init>()V

    new-instance v10, Ljava/util/concurrent/ThreadPoolExecutor$AbortPolicy;

    invoke-direct {v10}, Ljava/util/concurrent/ThreadPoolExecutor$AbortPolicy;-><init>()V

    const/4 v3, 0x1

    const/4 v4, 0x1

    const-wide/16 v5, 0x1e

    invoke-direct/range {v2 .. v10}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;Ljava/util/concurrent/RejectedExecutionHandler;)V

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->WORK:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 33
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->WORK:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/media/MediaMetadata;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 23
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->text(Landroid/media/MediaMetadata;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100()Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;
    .registers 1

    .line 23
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->current:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    return-object v0
.end method

.method static synthetic access$200()Landroid/os/Handler;
    .registers 1

    .line 23
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$300(Landroid/media/session/PlaybackState;JJ)J
    .registers 5

    .line 23
    invoke-static {p0, p1, p2, p3, p4}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->position(Landroid/media/session/PlaybackState;JJ)J

    move-result-wide p0

    return-wide p0
.end method

.method static synthetic access$400(Landroid/media/session/PlaybackState;JJ)Z
    .registers 5

    .line 23
    invoke-static {p0, p1, p2, p3, p4}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->validState(Landroid/media/session/PlaybackState;JJ)Z

    move-result p0

    return p0
.end method

.method static synthetic access$504()J
    .registers 4

    .line 23
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->generations:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->generations:J

    return-wide v0
.end method

.method static synthetic access$600(Ljava/lang/Exception;)Ljava/lang/String;
    .registers 1

    .line 23
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->failure(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700()Ljava/util/concurrent/ThreadPoolExecutor;
    .registers 1

    .line 23
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->WORK:Ljava/util/concurrent/ThreadPoolExecutor;

    return-object v0
.end method

.method public static beforeCommand(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;I)V
    .registers 6

    .line 52
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol;->requireLocalMain()V

    .line 53
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->current:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    .line 54
    if-eqz v0, :cond_2c

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-ne v1, p0, :cond_2c

    const/4 v1, 0x3

    if-lt p1, v1, :cond_2c

    const/4 v1, 0x5

    if-le p1, v1, :cond_12

    goto :goto_2c

    .line 55
    :cond_12
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitUpdate:J

    .line 56
    if-ne p1, v1, :cond_1c

    const/4 p1, 0x0

    goto :goto_1e

    :cond_1c
    iget-object p1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    :goto_1e
    iput-object p1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitSong:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    .line 57
    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->cancel()V

    const-string p1, "\u7b49\u5f85\u64ad\u653e\u5668\u786e\u8ba4\u65b0\u66f2\u76ee\uff0f\u8fdb\u5ea6"

    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    .line 58
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->refreshExternal()V

    .line 59
    return-void

    .line 54
    :cond_2c
    :goto_2c
    return-void
.end method

.method public static close(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V
    .registers 2

    .line 46
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol;->requireLocalMain()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->current:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    if-eqz v0, :cond_10

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->current:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-ne v0, p0, :cond_10

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->stop()V

    .line 47
    :cond_10
    return-void
.end method

.method private static failure(Ljava/lang/Exception;)Ljava/lang/String;
    .registers 2

    .line 255
    instance-of v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;

    if-eqz v0, :cond_1c

    .line 256
    move-object v0, p0

    check-cast v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;->diagnosticReason:I

    packed-switch v0, :pswitch_data_56

    goto :goto_1c

    .line 261
    :pswitch_d
    const-string p0, "\u7248\u672c\u65f6\u957f\u672a\u5339\u914d\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    return-object p0

    .line 260
    :pswitch_10
    const-string p0, "\u6b4c\u624b\u672a\u5339\u914d\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    return-object p0

    .line 259
    :pswitch_13
    const-string p0, "\u5019\u9009\u4fe1\u606f\u4e0d\u5b8c\u6574\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    return-object p0

    .line 258
    :pswitch_16
    const-string p0, "\u66f2\u540d\u672a\u5339\u914d\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    return-object p0

    .line 257
    :pswitch_19
    const-string p0, "\u68c0\u7d22\u65e0\u5019\u9009\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    return-object p0

    .line 265
    :cond_1c
    :goto_1c
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    .line 266
    const-string v0, "candidate_mismatch"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_53

    const-string v0, "search_empty"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    goto :goto_53

    .line 267
    :cond_31
    const-string v0, "ambiguous_candidate"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3c

    const-string p0, "\u5019\u9009\u4e0d\u552f\u4e00\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    return-object p0

    .line 268
    :cond_3c
    const-string v0, "no_lyrics"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_50

    const-string v0, "invalid_lrc"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4d

    goto :goto_50

    .line 269
    :cond_4d
    const-string p0, "\u68c0\u7d22\u672a\u5b8c\u6210\uff0c\u91cd\u65b0\u9009\u62e9\u53ef\u91cd\u8bd5"

    return-object p0

    .line 268
    :cond_50
    :goto_50
    const-string p0, "\u6ca1\u6709\u53ef\u7528\u65f6\u95f4\u8f74\u6b4c\u8bcd\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    return-object p0

    .line 266
    :cond_53
    :goto_53
    const-string p0, "\u66f2\u540d\uff0f\u6b4c\u624b\uff0f\u65f6\u957f\u672a\u5339\u914d\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    return-object p0

    :pswitch_data_56
    .packed-switch 0x1d
        :pswitch_19
        :pswitch_16
        :pswitch_13
        :pswitch_10
        :pswitch_d
    .end packed-switch
.end method

.method static frameDrawn(J)V
    .registers 6

    .line 332
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->current:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    if-nez v0, :cond_6

    const/4 v1, 0x0

    goto :goto_8

    :cond_6
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    .line 333
    :goto_8
    if-eqz v0, :cond_3d

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v2

    if-eqz v2, :cond_3d

    if-eqz v1, :cond_3d

    iget-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->closed:Z

    if-nez v2, :cond_3d

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-eqz v2, :cond_3d

    iget-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->presented:Z

    if-eqz v2, :cond_3d

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v2, v2, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->generation:J

    cmp-long p0, v2, p0

    if-nez p0, :cond_3d

    iget-boolean p0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->displayed:Z

    if-nez p0, :cond_3d

    .line 335
    const/4 p0, 0x1

    iput-boolean p0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->displayed:Z

    iget-object p1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v0, "\u5361\u5185\u5df2\u663e\u793a\uff08\u7ecf\u9a8c\u5339\u914d\uff09"

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    .line 336
    const/16 p1, 0x11

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {p1, p0, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 338
    :cond_3d
    return-void
.end method

.method private static healthGate(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;J)I
    .registers 14

    .line 273
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitUpdate:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_b

    const/16 p0, 0xb

    return p0

    .line 274
    :cond_b
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    if-nez v0, :cond_12

    const/16 p0, 0xc

    return p0

    .line 275
    :cond_12
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    const/4 v1, 0x2

    if-nez p0, :cond_18

    return v1

    .line 276
    :cond_18
    iget-wide v4, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->duration:J

    .line 277
    cmp-long v0, v4, v2

    const/4 v6, 0x6

    if-lez v0, :cond_9f

    const-wide/32 v7, 0x7fffffff

    cmp-long v0, v4, v7

    if-lez v0, :cond_28

    goto/16 :goto_9f

    .line 278
    :cond_28
    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getState()I

    move-result v0

    .line 279
    const/4 v7, 0x1

    const/4 v8, 0x3

    if-ne v0, v7, :cond_31

    return v8

    .line 280
    :cond_31
    if-ne v0, v6, :cond_35

    const/4 p0, 0x4

    return p0

    .line 281
    :cond_35
    if-eq v0, v1, :cond_3b

    if-eq v0, v8, :cond_3b

    const/4 p0, 0x5

    return p0

    .line 282
    :cond_3b
    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v9

    cmp-long v1, v9, v2

    if-ltz v1, :cond_9d

    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v9

    cmp-long v1, v9, v4

    if-lez v1, :cond_4c

    goto :goto_9d

    .line 283
    :cond_4c
    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v9

    cmp-long v1, v9, v2

    if-lez v1, :cond_9a

    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v1

    cmp-long v1, v1, p1

    if-lez v1, :cond_5d

    goto :goto_9a

    .line 284
    :cond_5d
    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getPlaybackSpeed()F

    move-result v1

    .line 285
    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-nez v2, :cond_97

    invoke-static {v1}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v2

    if-nez v2, :cond_97

    if-ne v0, v8, :cond_7b

    const/4 v2, 0x0

    cmpg-float v2, v1, v2

    if-lez v2, :cond_97

    const/high16 v2, 0x40800000    # 4.0f

    cmpl-float v2, v1, v2

    if-lez v2, :cond_7b

    goto :goto_97

    .line 286
    :cond_7b
    if-ne v0, v8, :cond_96

    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v2

    long-to-double v2, v2

    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v8

    sub-long/2addr p1, v8

    long-to-double p0, p1

    float-to-double v0, v1

    mul-double/2addr p0, v0

    add-double/2addr v2, p0

    const-wide/16 p0, 0x1388

    add-long/2addr v4, p0

    long-to-double p0, v4

    cmpl-double p0, v2, p0

    if-lez p0, :cond_96

    const/16 p0, 0xa

    return p0

    .line 287
    :cond_96
    return v7

    .line 285
    :cond_97
    :goto_97
    const/16 p0, 0x9

    return p0

    .line 283
    :cond_9a
    :goto_9a
    const/16 p0, 0x8

    return p0

    .line 282
    :cond_9d
    :goto_9d
    const/4 p0, 0x7

    return p0

    .line 277
    :cond_9f
    :goto_9f
    return v6
.end method

.method static healthState(Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;)V
    .registers 14

    .line 290
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->current:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    .line 291
    const/4 v1, 0x2

    iput v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->route:I

    const/4 v2, 0x4

    iput v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->cacheState:I

    .line 292
    const/4 v3, 0x3

    const/4 v4, 0x1

    if-eqz v0, :cond_1d

    iget-boolean v5, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->closed:Z

    if-eqz v5, :cond_11

    goto :goto_1d

    :cond_11
    iget-object v5, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v5

    if-eqz v5, :cond_1b

    move v5, v1

    goto :goto_1e

    :cond_1b
    move v5, v3

    goto :goto_1e

    :cond_1d
    :goto_1d
    move v5, v4

    :goto_1e
    iput v5, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->connectionState:I

    .line 293
    if-eqz v0, :cond_e1

    iget-boolean v5, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->closed:Z

    if-nez v5, :cond_e1

    iget-object v5, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v5

    if-nez v5, :cond_30

    goto/16 :goto_e1

    .line 296
    :cond_30
    iget-object v5, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    iget-object v6, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    .line 297
    if-nez v6, :cond_39

    iget-object v7, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    goto :goto_3b

    :cond_39
    iget-object v7, v6, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    :goto_3b
    iput-object v7, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 298
    const-wide/16 v7, 0x0

    if-nez v5, :cond_43

    move v5, v4

    goto :goto_66

    :cond_43
    iget-object v9, v5, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->title:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_65

    iget-object v9, v5, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->artist:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_65

    iget-wide v9, v5, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->duration:J

    cmp-long v9, v9, v7

    if-lez v9, :cond_65

    iget-wide v9, v5, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->duration:J

    const-wide/32 v11, 0x7fffffff

    cmp-long v5, v9, v11

    if-lez v5, :cond_63

    goto :goto_65

    :cond_63
    move v5, v3

    goto :goto_66

    :cond_65
    :goto_65
    move v5, v1

    :goto_66
    iput v5, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->metadata:I

    .line 299
    iget-object v5, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    .line 300
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    invoke-static {v0, v9, v10}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->healthGate(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;J)I

    move-result v11

    iput v11, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->playbackGate:I

    .line 301
    if-nez v5, :cond_78

    move v12, v4

    goto :goto_98

    :cond_78
    invoke-virtual {v5}, Landroid/media/session/PlaybackState;->getState()I

    move-result v11

    if-ne v11, v3, :cond_80

    move v12, v3

    goto :goto_98

    .line 302
    :cond_80
    invoke-virtual {v5}, Landroid/media/session/PlaybackState;->getState()I

    move-result v11

    if-ne v11, v1, :cond_88

    move v12, v1

    goto :goto_98

    :cond_88
    invoke-virtual {v5}, Landroid/media/session/PlaybackState;->getState()I

    move-result v11

    if-ne v11, v4, :cond_90

    move v12, v2

    goto :goto_98

    .line 303
    :cond_90
    invoke-virtual {v5}, Landroid/media/session/PlaybackState;->getState()I

    move-result v11

    const/4 v12, 0x6

    if-ne v11, v12, :cond_98

    const/4 v12, 0x5

    :cond_98
    :goto_98
    iput v12, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->playback:I

    .line 304
    if-nez v5, :cond_9e

    const/4 v5, 0x0

    goto :goto_a6

    :cond_9e
    invoke-virtual {v5}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v11

    invoke-static {v11, v12, v9, v10}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->age(JJ)I

    move-result v5

    :goto_a6
    iput v5, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->sampleAge:I

    .line 305
    iget-wide v9, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitUpdate:J

    cmp-long v0, v9, v7

    if-eqz v0, :cond_b1

    const/16 v1, 0x8

    goto :goto_c6

    :cond_b1
    if-nez v6, :cond_b5

    move v1, v4

    goto :goto_c6

    :cond_b5
    iget-boolean v0, v6, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->closed:Z

    if-eqz v0, :cond_bb

    const/4 v1, 0x7

    goto :goto_c6

    .line 306
    :cond_bb
    iget v0, v6, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->healthStatus:I

    if-ne v0, v1, :cond_c1

    move v1, v3

    goto :goto_c6

    :cond_c1
    iget-object v0, v6, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-eqz v0, :cond_c6

    move v1, v2

    :cond_c6
    :goto_c6
    iput v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->requestState:I

    .line 307
    if-eqz v6, :cond_e0

    iget-object v0, v6, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-eqz v0, :cond_e0

    iput v3, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->document:I

    iget-object v0, v6, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricHealth;->bucket(I)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->rows:I

    .line 308
    :cond_e0
    return-void

    .line 294
    :cond_e1
    :goto_e1
    iput v4, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->metadata:I

    iput v4, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->requestState:I

    return-void
.end method

.method public static observe(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaController;)V
    .registers 5

    .line 38
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol;->requireLocalMain()V

    .line 39
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_3e

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->external()Z

    move-result v0

    if-eqz v0, :cond_3e

    if-nez p2, :cond_12

    goto :goto_3e

    .line 40
    :cond_12
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->current:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    if-eqz v0, :cond_2a

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->current:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-ne v0, p1, :cond_2a

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->current:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {p2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_38

    .line 41
    :cond_2a
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->stop()V

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v0, p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;-><init>(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaController;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->current:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    .line 43
    :cond_38
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->current:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refresh()V

    .line 44
    return-void

    .line 39
    :cond_3e
    :goto_3e
    return-void
.end method

.method private static position(Landroid/media/session/PlaybackState;JJ)J
    .registers 11

    .line 175
    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v0

    long-to-double v0, v0

    .line 176
    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getState()I

    move-result v2

    const/4 v3, 0x3

    const-wide/16 v4, 0x0

    if-ne v2, v3, :cond_1f

    .line 177
    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v2

    sub-long/2addr p1, v2

    invoke-static {v4, v5, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    long-to-double p1, p1

    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getPlaybackSpeed()F

    move-result p0

    float-to-double v2, p0

    mul-double/2addr p1, v2

    add-double/2addr v0, p1

    .line 178
    :cond_1f
    double-to-long p0, v0

    invoke-static {p3, p4, p0, p1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    invoke-static {v4, v5, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    return-wide p0
.end method

.method static present(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V
    .registers 14

    .line 310
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->current:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    const/4 v2, 0x0

    if-nez v1, :cond_7

    move-object v12, v2

    goto :goto_a

    :cond_7
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    move-object v12, v3

    .line 311
    :goto_a
    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_1c

    iget-boolean v5, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->closed:Z

    if-nez v5, :cond_1c

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v5

    if-eqz v5, :cond_1c

    move v5, v3

    goto :goto_1d

    :cond_1c
    move v5, v4

    .line 312
    :goto_1d
    if-eqz v5, :cond_8d

    if-eqz v12, :cond_8d

    iget-boolean v6, v12, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->closed:Z

    if-nez v6, :cond_8d

    iget-object v6, v12, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-eqz v6, :cond_8d

    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    if-nez v6, :cond_2e

    goto :goto_8d

    .line 318
    :cond_2e
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    .line 319
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    iget-object v7, v12, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v7, v7, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    invoke-static {v2, v5, v6, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->validState(Landroid/media/session/PlaybackState;JJ)Z

    move-result v2

    if-nez v2, :cond_46

    .line 320
    const-string v1, "\u7b49\u5f85\u64ad\u653e\u5668\u66f4\u65b0\u8fdb\u5ea6"

    iget-object v2, v12, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-virtual {p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->presentStatus(Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V

    return-void

    .line 322
    :cond_46
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    iget-object v7, v12, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v7, v7, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    invoke-static {v2, v5, v6, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->position(Landroid/media/session/PlaybackState;JJ)J

    move-result-wide v5

    .line 323
    iget-object v2, v12, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v2, v5, v6}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->indexAt(J)I

    move-result v2

    .line 325
    iget-object v7, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    iget-object v8, v12, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-virtual {v7, v8}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setDiagnosticTrace(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 326
    iget-object v7, v12, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    iget-object v8, v12, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    iget-object v9, v12, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v9, v9, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    invoke-virtual {v8, v2, v9, v10}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lineDuration(IJ)J

    move-result-wide v8

    iget-object v10, v12, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    .line 327
    invoke-virtual {v10, v2, v5, v6}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->elapsedInLine(IJ)J

    move-result-wide v5

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    invoke-virtual {v1}, Landroid/media/session/PlaybackState;->getState()I

    move-result v1

    const/4 v10, 0x3

    if-ne v1, v10, :cond_79

    goto :goto_7a

    :cond_79
    move v3, v4

    :goto_7a
    iget-object v1, v12, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->generation:J

    move-object v1, v7

    move v7, v3

    move-wide v3, v8

    move-wide v8, v10

    iget-object v11, v12, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    .line 326
    const/4 v10, 0x1

    move-object v0, p0

    invoke-virtual/range {v0 .. v11}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->present(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;IJJZJZLcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Z

    move-result v0

    iput-boolean v0, v12, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->presented:Z

    .line 329
    return-void

    .line 314
    :cond_8d
    :goto_8d
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyricStatus(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Ljava/lang/String;

    move-result-object v1

    .line 315
    if-eqz v5, :cond_9f

    if-eqz v12, :cond_9f

    iget-boolean v3, v12, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->closed:Z

    if-nez v3, :cond_9f

    iget-object v2, v12, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    .line 314
    :cond_9f
    invoke-virtual {p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->presentStatus(Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V

    .line 316
    return-void
.end method

.method static stop()V
    .registers 2

    .line 49
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->current:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    if-eqz v0, :cond_c

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->current:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    const/4 v1, 0x0

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->current:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->close()V

    .line 50
    :cond_c
    return-void
.end method

.method private static text(Landroid/media/MediaMetadata;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 77
    invoke-virtual {p0, p1}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p0

    .line 78
    if-nez p0, :cond_9

    const-string p0, ""

    return-object p0

    .line 79
    :cond_9
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result p1

    const/16 v0, 0x200

    if-gt p1, v0, :cond_16

    .line 80
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 79
    :cond_16
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "metadata_bound"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static validState(Landroid/media/session/PlaybackState;JJ)Z
    .registers 13

    .line 164
    const/4 v0, 0x0

    if-eqz p0, :cond_75

    const-wide/16 v1, 0x0

    cmp-long v3, p3, v1

    if-lez v3, :cond_75

    const-wide/32 v3, 0x7fffffff

    cmp-long v3, p3, v3

    if-gtz v3, :cond_75

    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v3

    cmp-long v3, v3, v1

    if-ltz v3, :cond_75

    .line 165
    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v3

    cmp-long v3, v3, p3

    if-gtz v3, :cond_75

    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v3

    cmp-long v1, v3, v1

    if-lez v1, :cond_75

    .line 166
    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v1

    cmp-long v1, v1, p1

    if-lez v1, :cond_31

    goto :goto_75

    .line 167
    :cond_31
    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getState()I

    move-result v1

    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getPlaybackSpeed()F

    move-result v2

    .line 168
    const/4 v3, 0x3

    if-ne v1, v3, :cond_53

    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v4

    long-to-double v4, v4

    .line 169
    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v6

    sub-long/2addr p1, v6

    long-to-double p0, p1

    float-to-double v6, v2

    mul-double/2addr p0, v6

    add-double/2addr v4, p0

    const-wide/16 p0, 0x1388

    add-long/2addr p3, p0

    long-to-double p0, p3

    cmpl-double p0, v4, p0

    if-lez p0, :cond_53

    return v0

    .line 170
    :cond_53
    const/4 p0, 0x2

    if-eq v1, p0, :cond_58

    if-ne v1, v3, :cond_73

    .line 171
    :cond_58
    invoke-static {v2}, Ljava/lang/Float;->isNaN(F)Z

    move-result p0

    if-nez p0, :cond_73

    invoke-static {v2}, Ljava/lang/Float;->isInfinite(F)Z

    move-result p0

    if-nez p0, :cond_73

    if-ne v1, v3, :cond_71

    const/4 p0, 0x0

    cmpl-float p0, v2, p0

    if-lez p0, :cond_73

    const/high16 p0, 0x40800000    # 4.0f

    cmpg-float p0, v2, p0

    if-gtz p0, :cond_73

    :cond_71
    const/4 v0, 0x1

    goto :goto_74

    :cond_73
    nop

    .line 170
    :goto_74
    return v0

    .line 166
    :cond_75
    :goto_75
    return v0
.end method
