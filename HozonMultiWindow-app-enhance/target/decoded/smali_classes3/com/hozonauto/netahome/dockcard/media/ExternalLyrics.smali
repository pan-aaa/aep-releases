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

    .line 25
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->MAIN:Landroid/os/Handler;

    .line 26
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

    .line 34
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->WORK:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/media/MediaMetadata;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 24
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->text(Landroid/media/MediaMetadata;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100()Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;
    .registers 1

    .line 24
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->current:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    return-object v0
.end method

.method static synthetic access$200()Landroid/os/Handler;
    .registers 1

    .line 24
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$300(Landroid/media/session/PlaybackState;JJ)J
    .registers 5

    .line 24
    invoke-static {p0, p1, p2, p3, p4}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->position(Landroid/media/session/PlaybackState;JJ)J

    move-result-wide p0

    return-wide p0
.end method

.method static synthetic access$400(Landroid/media/session/PlaybackState;JJ)Z
    .registers 5

    .line 24
    invoke-static {p0, p1, p2, p3, p4}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->validState(Landroid/media/session/PlaybackState;JJ)Z

    move-result p0

    return p0
.end method

.method static synthetic access$504()J
    .registers 4

    .line 24
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->generations:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->generations:J

    return-wide v0
.end method

.method static synthetic access$600(Ljava/lang/Exception;)Ljava/lang/String;
    .registers 1

    .line 24
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->failure(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(Ljava/lang/Exception;)Z
    .registers 1

    .line 24
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->transientFailure(Ljava/lang/Exception;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$800()Ljava/util/concurrent/ThreadPoolExecutor;
    .registers 1

    .line 24
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->WORK:Ljava/util/concurrent/ThreadPoolExecutor;

    return-object v0
.end method

.method public static beforeCommand(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;I)V
    .registers 6

    .line 83
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol;->requireLocalMain()V

    .line 84
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->current:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    .line 85
    if-eqz v0, :cond_2c

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-ne v1, p0, :cond_2c

    const/4 v1, 0x3

    if-lt p1, v1, :cond_2c

    const/4 v1, 0x5

    if-le p1, v1, :cond_12

    goto :goto_2c

    .line 86
    :cond_12
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitUpdate:J

    .line 87
    if-ne p1, v1, :cond_1c

    const/4 p1, 0x0

    goto :goto_1e

    :cond_1c
    iget-object p1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    :goto_1e
    iput-object p1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitSong:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    .line 88
    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->cancel()V

    const-string p1, "\u7b49\u5f85\u64ad\u653e\u5668\u786e\u8ba4\u65b0\u66f2\u76ee\uff0f\u8fdb\u5ea6"

    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    .line 89
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->refreshExternal()V

    .line 90
    return-void

    .line 85
    :cond_2c
    :goto_2c
    return-void
.end method

.method public static close(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V
    .registers 2

    .line 77
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol;->requireLocalMain()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->current:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    if-eqz v0, :cond_10

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->current:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-ne v0, p0, :cond_10

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->stop()V

    .line 78
    :cond_10
    return-void
.end method

.method public static diagnosticTrackEpoch(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)J
    .registers 5

    .line 39
    const-wide/16 v0, 0x0

    :try_start_2
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->current:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    if-eqz v2, :cond_c

    iget-object v3, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-ne v3, p0, :cond_c

    iget-wide v0, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->diagnosticTrackEpoch:J
    :try_end_c
    .catchall {:try_start_2 .. :try_end_c} :catchall_d

    :cond_c
    return-wide v0

    .line 40
    :catchall_d
    move-exception p0

    return-wide v0
.end method

.method public static extrasChanged(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaController;Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;)V
    .registers 5

    .line 49
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0, p3}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->observe(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaController;ZLcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;)V

    .line 50
    return-void
.end method

.method private static failure(Ljava/lang/Exception;)Ljava/lang/String;
    .registers 2

    .line 482
    instance-of v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;

    if-eqz v0, :cond_1c

    .line 483
    move-object v0, p0

    check-cast v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;->diagnosticReason:I

    packed-switch v0, :pswitch_data_72

    goto :goto_1c

    .line 488
    :pswitch_d
    const-string p0, "\u7248\u672c\u65f6\u957f\u672a\u5339\u914d\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    return-object p0

    .line 487
    :pswitch_10
    const-string p0, "\u6b4c\u624b\u672a\u5339\u914d\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    return-object p0

    .line 486
    :pswitch_13
    const-string p0, "\u5019\u9009\u4fe1\u606f\u4e0d\u5b8c\u6574\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    return-object p0

    .line 485
    :pswitch_16
    const-string p0, "\u66f2\u540d\u672a\u5339\u914d\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    return-object p0

    .line 484
    :pswitch_19
    const-string p0, "\u68c0\u7d22\u65e0\u5019\u9009\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    return-object p0

    .line 492
    :cond_1c
    :goto_1c
    instance-of v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    if-eqz v0, :cond_38

    .line 493
    move-object v0, p0

    check-cast v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$FetchFailure;->kind:I

    packed-switch v0, :pswitch_data_80

    goto :goto_38

    .line 498
    :pswitch_29
    const-string p0, "\u6b4c\u8bcd\u670d\u52a1\u7e41\u5fd9\uff0c\u7a0d\u540e\u91cd\u8bd5"

    return-object p0

    .line 497
    :pswitch_2c
    const-string p0, "\u6b4c\u8bcd\u670d\u52a1\u8fd4\u56de\u4e1a\u52a1\u9519\u8bef\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    return-object p0

    .line 496
    :pswitch_2f
    const-string p0, "\u6b4c\u8bcd\u683c\u5f0f\u4e0d\u53ef\u7528\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    return-object p0

    .line 495
    :pswitch_32
    const-string p0, "\u4e0a\u6e38\u6682\u672a\u6536\u5f55\u6b4c\u8bcd\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    return-object p0

    .line 494
    :pswitch_35
    const-string p0, "\u8be5\u66f2\u65e0\u6b4c\u8bcd\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    return-object p0

    .line 502
    :cond_38
    :goto_38
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    .line 503
    const-string v0, "candidate_mismatch"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6f

    const-string v0, "search_empty"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4d

    goto :goto_6f

    .line 504
    :cond_4d
    const-string v0, "ambiguous_candidate"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_58

    const-string p0, "\u5019\u9009\u4e0d\u552f\u4e00\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    return-object p0

    .line 505
    :cond_58
    const-string v0, "no_lyrics"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6c

    const-string v0, "invalid_lrc"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_69

    goto :goto_6c

    .line 506
    :cond_69
    const-string p0, "\u68c0\u7d22\u672a\u5b8c\u6210\uff0c\u91cd\u65b0\u9009\u62e9\u53ef\u91cd\u8bd5"

    return-object p0

    .line 505
    :cond_6c
    :goto_6c
    const-string p0, "\u6ca1\u6709\u53ef\u7528\u65f6\u95f4\u8f74\u6b4c\u8bcd\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    return-object p0

    .line 503
    :cond_6f
    :goto_6f
    const-string p0, "\u66f2\u540d\uff0f\u6b4c\u624b\uff0f\u65f6\u957f\u672a\u5339\u914d\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    return-object p0

    :pswitch_data_72
    .packed-switch 0x1d
        :pswitch_19
        :pswitch_16
        :pswitch_13
        :pswitch_10
        :pswitch_d
    .end packed-switch

    :pswitch_data_80
    .packed-switch 0x2
        :pswitch_35
        :pswitch_32
        :pswitch_2f
        :pswitch_2c
        :pswitch_29
    .end packed-switch
.end method

.method static frameDrawn(JLcom/hozonauto/netahome/dockcard/media/LyricFrame;)V
    .registers 7

    .line 584
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->current:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    if-nez v0, :cond_6

    const/4 v1, 0x0

    goto :goto_8

    :cond_6
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    .line 585
    :goto_8
    if-eqz v0, :cond_55

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v2

    if-eqz v2, :cond_55

    if-eqz v1, :cond_55

    iget-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->closed:Z

    if-nez v2, :cond_55

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-eqz v2, :cond_55

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    .line 586
    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->plain()Z

    move-result v2

    if-nez v2, :cond_55

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    if-ne v2, p2, :cond_55

    iget-boolean p2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->presented:Z

    if-eqz p2, :cond_55

    iget-object p2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v2, p2, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->generation:J

    cmp-long p0, v2, p0

    if-nez p0, :cond_55

    iget-boolean p0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->displayed:Z

    if-nez p0, :cond_55

    .line 588
    const/4 p0, 0x1

    iput-boolean p0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->displayed:Z

    .line 589
    iget-object p1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->sessionInput:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    if-eqz p1, :cond_47

    iget-object p1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string p2, "\u5361\u5185\u5df2\u663e\u793a"

    invoke-static {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->sessionLyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    goto :goto_4e

    .line 590
    :cond_47
    iget-object p1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string p2, "\u5361\u5185\u5df2\u663e\u793a\uff08\u7ecf\u9a8c\u5339\u914d\uff09"

    invoke-static {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    .line 591
    :goto_4e
    const/16 p1, 0x11

    iget-object p2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {p1, p0, p2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 593
    :cond_55
    return-void
.end method

.method private static healthGate(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;J)I
    .registers 14

    .line 510
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->awaitUpdate:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_b

    const/16 p0, 0xb

    return p0

    .line 511
    :cond_b
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    if-nez v0, :cond_12

    const/16 p0, 0xc

    return p0

    .line 512
    :cond_12
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    const/4 v1, 0x2

    if-nez p0, :cond_18

    return v1

    .line 513
    :cond_18
    iget-wide v4, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;->duration:J

    .line 514
    cmp-long v0, v4, v2

    const/4 v6, 0x6

    if-lez v0, :cond_9f

    const-wide/32 v7, 0x7fffffff

    cmp-long v0, v4, v7

    if-lez v0, :cond_28

    goto/16 :goto_9f

    .line 515
    :cond_28
    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getState()I

    move-result v0

    .line 516
    const/4 v7, 0x1

    const/4 v8, 0x3

    if-ne v0, v7, :cond_31

    return v8

    .line 517
    :cond_31
    if-ne v0, v6, :cond_35

    const/4 p0, 0x4

    return p0

    .line 518
    :cond_35
    if-eq v0, v1, :cond_3b

    if-eq v0, v8, :cond_3b

    const/4 p0, 0x5

    return p0

    .line 519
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

    .line 520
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

    .line 521
    :cond_5d
    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getPlaybackSpeed()F

    move-result v1

    .line 522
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

    .line 523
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

    .line 524
    :cond_96
    return v7

    .line 522
    :cond_97
    :goto_97
    const/16 p0, 0x9

    return p0

    .line 520
    :cond_9a
    :goto_9a
    const/16 p0, 0x8

    return p0

    .line 519
    :cond_9d
    :goto_9d
    const/4 p0, 0x7

    return p0

    .line 514
    :cond_9f
    :goto_9f
    return v6
.end method

.method static healthState(Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;)V
    .registers 14

    .line 527
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->current:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    .line 528
    const/4 v1, 0x2

    iput v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->route:I

    const/4 v2, 0x4

    iput v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->cacheState:I

    .line 529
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

    .line 530
    if-eqz v0, :cond_e1

    iget-boolean v5, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->closed:Z

    if-nez v5, :cond_e1

    iget-object v5, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v5

    if-nez v5, :cond_30

    goto/16 :goto_e1

    .line 533
    :cond_30
    iget-object v5, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->song:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Song;

    iget-object v6, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    .line 534
    if-nez v6, :cond_39

    iget-object v7, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    goto :goto_3b

    :cond_39
    iget-object v7, v6, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    :goto_3b
    iput-object v7, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 535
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

    .line 536
    iget-object v5, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    .line 537
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    invoke-static {v0, v9, v10}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->healthGate(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;J)I

    move-result v11

    iput v11, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->playbackGate:I

    .line 538
    if-nez v5, :cond_78

    move v12, v4

    goto :goto_98

    :cond_78
    invoke-virtual {v5}, Landroid/media/session/PlaybackState;->getState()I

    move-result v11

    if-ne v11, v3, :cond_80

    move v12, v3

    goto :goto_98

    .line 539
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

    .line 540
    :cond_90
    invoke-virtual {v5}, Landroid/media/session/PlaybackState;->getState()I

    move-result v11

    const/4 v12, 0x6

    if-ne v11, v12, :cond_98

    const/4 v12, 0x5

    :cond_98
    :goto_98
    iput v12, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->playback:I

    .line 541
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

    .line 542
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

    .line 543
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

    .line 544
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

    .line 545
    :cond_e0
    return-void

    .line 531
    :cond_e1
    :goto_e1
    iput v4, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->metadata:I

    iput v4, p0, Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;->requestState:I

    return-void
.end method

.method public static metadata(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaController;Landroid/media/MediaMetadata;)Landroid/media/MediaMetadata;
    .registers 5

    .line 63
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol;->requireLocalMain()V

    .line 64
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->current:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    .line 66
    if-eqz v0, :cond_35

    :try_start_7
    iget-boolean v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->closed:Z

    if-nez v1, :cond_35

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-ne v1, p0, :cond_35

    if-nez p1, :cond_12

    goto :goto_35

    .line 67
    :cond_12
    iget-object p0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2a

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->valid()Z

    move-result p0

    if-nez p0, :cond_25

    goto :goto_2a

    .line 70
    :cond_25
    invoke-virtual {v0, p2}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->metadata(Landroid/media/MediaMetadata;)Landroid/media/MediaMetadata;

    move-result-object p0

    return-object p0

    .line 68
    :cond_2a
    :goto_2a
    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearProjection()V
    :try_end_2d
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_2d} :catch_2e

    return-object p2

    .line 71
    :catch_2e
    move-exception p0

    .line 72
    if-eqz v0, :cond_34

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->clearProjection()V

    .line 73
    :cond_34
    return-object p2

    .line 66
    :cond_35
    :goto_35
    return-object p2
.end method

.method public static observe(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaController;Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;)V
    .registers 5

    .line 45
    const/4 v0, 0x1

    invoke-static {p0, p1, p2, v0, p3}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->observe(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaController;ZLcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;)V

    .line 46
    return-void
.end method

.method private static observe(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaController;ZLcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;)V
    .registers 7

    .line 52
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol;->requireLocalMain()V

    .line 53
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_50

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->external()Z

    move-result v0

    if-eqz v0, :cond_50

    if-nez p2, :cond_12

    goto :goto_50

    .line 54
    :cond_12
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->lyricIdentity(Landroid/content/Context;)V

    .line 55
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->current:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    if-eqz v0, :cond_37

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->current:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget-boolean v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->closed:Z

    if-nez v0, :cond_37

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->current:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-ne v0, p1, :cond_37

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->current:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {p2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_45

    .line 56
    :cond_37
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->stop()V

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v0, p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;-><init>(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaController;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->current:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    .line 58
    :cond_45
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->current:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iput-object p4, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->followLink:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;

    .line 59
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->current:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    const/4 p1, 0x1

    invoke-virtual {p0, p3, p1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refresh(ZZ)V

    .line 60
    return-void

    .line 53
    :cond_50
    :goto_50
    return-void
.end method

.method private static position(Landroid/media/session/PlaybackState;JJ)J
    .registers 11

    .line 337
    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v0

    long-to-double v0, v0

    .line 338
    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getState()I

    move-result v2

    const/4 v3, 0x3

    const-wide/16 v4, 0x0

    if-ne v2, v3, :cond_1f

    .line 339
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

    .line 340
    :cond_1f
    double-to-long p0, v0

    invoke-static {p3, p4, p0, p1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    invoke-static {v4, v5, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    return-wide p0
.end method

.method static present(Lcom/hozonauto/netahome/dockcard/media/LyricHost;)V
    .registers 24

    .line 547
    move-object/from16 v0, p0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->current:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    const/4 v2, 0x0

    if-nez v1, :cond_9

    move-object v13, v2

    goto :goto_c

    :cond_9
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    move-object v13, v3

    .line 548
    :goto_c
    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_1e

    iget-boolean v5, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->closed:Z

    if-nez v5, :cond_1e

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v5

    if-eqz v5, :cond_1e

    move v5, v3

    goto :goto_1f

    :cond_1e
    move v5, v4

    .line 549
    :goto_1f
    if-eqz v5, :cond_13a

    if-eqz v13, :cond_13a

    iget-boolean v6, v13, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->closed:Z

    if-nez v6, :cond_13a

    iget-object v6, v13, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-eqz v6, :cond_13a

    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    if-nez v6, :cond_31

    goto/16 :goto_13a

    .line 555
    :cond_31
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    .line 556
    iget-object v2, v13, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    iget-object v7, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->frameBudget:Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;

    invoke-virtual {v2, v7}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->budget(Lcom/hozonauto/netahome/dockcard/media/LyricFrame$Budget;)V

    .line 557
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    iget-object v7, v13, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v7, v7, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    invoke-static {v2, v5, v6, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->validState(Landroid/media/session/PlaybackState;JJ)Z

    move-result v2

    if-nez v2, :cond_6d

    .line 558
    iget-object v1, v13, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    if-eqz v1, :cond_63

    iget-object v1, v13, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->stopMotion()V

    .line 559
    iget-object v2, v13, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision()J

    move-result-wide v6

    const/4 v8, -0x1

    const/4 v9, 0x0

    const/16 v3, 0x35

    const/16 v4, 0x8

    const/4 v5, 0x3

    invoke-virtual/range {v2 .. v9}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->event(IIIJIZ)V

    .line 560
    :cond_63
    iget-object v1, v13, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    const/16 v2, 0x8

    const-string v3, "\u7b49\u5f85\u64ad\u653e\u5668\u66f4\u65b0\u8fdb\u5ea6"

    invoke-virtual {v0, v3, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->presentStatus(Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;I)V

    return-void

    .line 562
    :cond_6d
    iget-object v2, v13, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->plain()Z

    move-result v2

    if-eqz v2, :cond_99

    .line 563
    iget-object v1, v13, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->stopMotion()V

    .line 564
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    iget-object v2, v13, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-virtual {v1, v2}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setDiagnosticTrace(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 565
    iget-object v1, v13, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    iget-object v2, v13, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v8, v2, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->generation:J

    iget-object v11, v13, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-object v12, v13, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v10, 0x1

    invoke-virtual/range {v0 .. v12}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->present(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;IJJZJZLcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/LyricFrame;)Z

    move-result v0

    iput-boolean v0, v13, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->presented:Z

    .line 567
    return-void

    .line 569
    :cond_99
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    iget-object v7, v13, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v7, v7, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    invoke-static {v2, v5, v6, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->position(Landroid/media/session/PlaybackState;JJ)J

    move-result-wide v7

    .line 570
    iget-object v2, v13, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v2, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->indexAt(J)I

    move-result v2

    .line 571
    iget-object v14, v13, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    invoke-virtual {v9}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v15

    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    invoke-virtual {v9}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v9

    sub-long v19, v5, v9

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    .line 572
    invoke-virtual {v5}, Landroid/media/session/PlaybackState;->getPlaybackSpeed()F

    move-result v21

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    invoke-virtual {v5}, Landroid/media/session/PlaybackState;->getState()I

    move-result v5

    const/4 v6, 0x3

    if-ne v5, v6, :cond_cb

    move/from16 v22, v3

    goto :goto_cd

    :cond_cb
    move/from16 v22, v4

    .line 571
    :goto_cd
    move-wide/from16 v17, v7

    invoke-virtual/range {v14 .. v22}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->clock(JJJFZ)V

    .line 573
    iget-object v14, v13, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    .line 574
    if-gez v2, :cond_d9

    move/from16 v17, v4

    goto :goto_f1

    :cond_d9
    iget-object v5, v13, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v5}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_ef

    const/4 v5, 0x2

    move/from16 v17, v5

    goto :goto_f1

    :cond_ef
    move/from16 v17, v3

    :goto_f1
    iget-object v5, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    .line 575
    invoke-virtual {v5}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->healthRevision()J

    move-result-wide v18

    .line 573
    const/16 v15, 0x35

    const/16 v16, 0x2

    const/16 v21, 0x0

    move/from16 v20, v2

    invoke-virtual/range {v14 .. v21}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->event(IIIJIZ)V

    .line 577
    iget-object v5, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->view:Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;

    iget-object v9, v13, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-virtual {v5, v9}, Lcom/hozonauto/netahome/dockcard/media/SmallLyricView;->setDiagnosticTrace(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 578
    iget-object v5, v13, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    iget-object v9, v13, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    iget-object v10, v13, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v10, v10, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    invoke-virtual {v9, v2, v10, v11}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lineDuration(IJ)J

    move-result-wide v9

    iget-object v11, v13, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    .line 579
    invoke-virtual {v11, v2, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->elapsedInLine(IJ)J

    move-result-wide v7

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->playback:Landroid/media/session/PlaybackState;

    invoke-virtual {v1}, Landroid/media/session/PlaybackState;->getState()I

    move-result v1

    if-ne v1, v6, :cond_124

    goto :goto_125

    :cond_124
    move v3, v4

    :goto_125
    iget-object v1, v13, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v11, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->generation:J

    move-object v1, v5

    move-wide v5, v7

    move v7, v3

    move-wide v3, v9

    move-wide v8, v11

    iget-object v11, v13, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-object v12, v13, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    .line 578
    const/4 v10, 0x1

    invoke-virtual/range {v0 .. v12}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->present(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;IJJZJZLcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/LyricFrame;)Z

    move-result v0

    iput-boolean v0, v13, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->presented:Z

    .line 581
    return-void

    .line 551
    :cond_13a
    :goto_13a
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyricStatus(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Ljava/lang/String;

    move-result-object v1

    .line 552
    if-eqz v5, :cond_14c

    if-eqz v13, :cond_14c

    iget-boolean v3, v13, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->closed:Z

    if-nez v3, :cond_14c

    iget-object v2, v13, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    .line 551
    :cond_14c
    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->presentStatus(Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V

    .line 553
    return-void
.end method

.method static stop()V
    .registers 2

    .line 80
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->current:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    if-eqz v0, :cond_c

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->current:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    const/4 v1, 0x0

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->current:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->close()V

    .line 81
    :cond_c
    return-void
.end method

.method private static text(Landroid/media/MediaMetadata;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 115
    invoke-virtual {p0, p1}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p0

    .line 116
    if-nez p0, :cond_9

    const-string p0, ""

    return-object p0

    .line 117
    :cond_9
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result p1

    const/16 v0, 0x200

    if-gt p1, v0, :cond_16

    .line 118
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 117
    :cond_16
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "metadata_bound"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static transientFailure(Ljava/lang/Exception;)Z
    .registers 5

    .line 470
    instance-of v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$MatchFailure;

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    return v1

    .line 471
    :cond_6
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 472
    const-string v2, "cancelled"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_13

    return v1

    .line 473
    :cond_13
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->isServiceFailure(Ljava/lang/Exception;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1b

    return v3

    .line 474
    :cond_1b
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->isTransportFailure(Ljava/lang/Exception;)Z

    move-result v2

    if-eqz v2, :cond_22

    return v3

    .line 475
    :cond_22
    instance-of v2, p0, Ljava/net/SocketTimeoutException;

    if-nez v2, :cond_40

    instance-of v2, p0, Ljava/net/SocketException;

    if-nez v2, :cond_40

    instance-of v2, p0, Ljava/net/UnknownHostException;

    if-nez v2, :cond_40

    instance-of v2, p0, Ljava/io/InterruptedIOException;

    if-nez v2, :cond_40

    instance-of p0, p0, Ljava/io/IOException;

    if-eqz p0, :cond_3f

    .line 479
    const-string p0, "deadline"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3f

    goto :goto_40

    :cond_3f
    goto :goto_41

    :cond_40
    :goto_40
    move v1, v3

    .line 475
    :goto_41
    return v1
.end method

.method private static validState(Landroid/media/session/PlaybackState;JJ)Z
    .registers 13

    .line 326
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

    .line 327
    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v3

    cmp-long v3, v3, p3

    if-gtz v3, :cond_75

    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v3

    cmp-long v1, v3, v1

    if-lez v1, :cond_75

    .line 328
    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v1

    cmp-long v1, v1, p1

    if-lez v1, :cond_31

    goto :goto_75

    .line 329
    :cond_31
    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getState()I

    move-result v1

    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getPlaybackSpeed()F

    move-result v2

    .line 330
    const/4 v3, 0x3

    if-ne v1, v3, :cond_53

    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v4

    long-to-double v4, v4

    .line 331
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

    .line 332
    :cond_53
    const/4 p0, 0x2

    if-eq v1, p0, :cond_58

    if-ne v1, v3, :cond_73

    .line 333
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

    .line 332
    :goto_74
    return v0

    .line 328
    :cond_75
    :goto_75
    return v0
.end method
