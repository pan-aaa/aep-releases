.class final Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;
.super Ljava/lang/Object;
.source "ExternalLyrics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Request"
.end annotation


# instance fields
.field attempt:I

.field final binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

.field final cancellation:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;

.field volatile closed:Z

.field final deadline:J

.field delivery:Ljava/lang/Runnable;

.field displayed:Z

.field document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

.field frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

.field healthStatus:I

.field presented:Z

.field provider:I

.field retryAt:J

.field sessionInput:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

.field task:Ljava/util/concurrent/FutureTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/FutureTask<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field

.field final trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

.field final track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V
    .registers 4

    .line 359
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;-><init>(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)V

    .line 360
    return-void
.end method

.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)V
    .registers 8

    .line 361
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 346
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->cancellation:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;

    .line 348
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/16 v2, 0x7530

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->deadline:J

    .line 356
    const/4 v0, 0x1

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->healthStatus:I

    .line 362
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->sessionInput:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    .line 363
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-nez p3, :cond_25

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->request(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p1

    goto :goto_29

    :cond_25
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p1

    :goto_29
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 364
    const/4 p1, 0x7

    if-nez p3, :cond_30

    const/4 p2, 0x0

    goto :goto_31

    :cond_30
    move p2, p1

    :goto_31
    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->provider:I

    .line 365
    if-eqz p3, :cond_3d

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    if-eqz p2, :cond_3d

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iput p1, p2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->lyricProvider:I

    .line 366
    :cond_3d
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->healthChanged()V

    .line 367
    return-void
.end method


# virtual methods
.method accept(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;)V
    .registers 20

    .line 370
    move-object/from16 v2, p0

    move-object/from16 v0, p1

    iput-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    .line 371
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    iget-object v1, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    iget-object v3, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-object v4, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget-object v4, v4, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v5, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-direct/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;-><init>(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    iput-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    .line 372
    iget-object v3, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    const/4 v9, -0x1

    const/4 v10, 0x0

    const/16 v4, 0x34

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    invoke-virtual/range {v3 .. v10}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->event(IIIJIZ)V

    .line 373
    const/4 v0, 0x3

    iput v0, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->healthStatus:I

    .line 374
    iget-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->sessionInput:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    if-eqz v0, :cond_35

    iget-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v1, "\u7b49\u5f85\u5361\u5185\u663e\u793a"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->sessionLyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    goto :goto_49

    .line 375
    :cond_35
    iget-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v1, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->plain()Z

    move-result v1

    if-eqz v1, :cond_44

    const-string v1, "\u6587\u5b57\u6b4c\u8bcd\u5df2\u5339\u914d\uff0c\u6682\u65e0\u6cd5\u540c\u6b65"

    goto :goto_46

    :cond_44
    const-string v1, "\u5df2\u5339\u914d\uff0c\u7b49\u5f85\u5361\u5185\u663e\u793a"

    :goto_46
    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    .line 376
    :goto_49
    iget-object v3, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v4, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->generation:J

    iget v6, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->attempt:I

    iget v7, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->provider:I

    iget-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->serial()J

    move-result-wide v10

    const-wide/16 v14, 0x0

    const-wide/16 v16, 0x0

    const/16 v8, 0x8

    const/4 v9, 0x1

    const-wide/16 v12, 0x1

    invoke-static/range {v3 .. v17}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->lyrics(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JIIIIJJJJ)V

    .line 377
    const/4 v0, 0x1

    iget-object v1, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v3, 0x8

    invoke-static {v3, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 378
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->refreshExternal()V

    .line 379
    return-void
.end method

.method declared-synchronized close()V
    .registers 20

    move-object/from16 v1, p0

    monitor-enter p0

    .line 458
    :try_start_3
    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->closed:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_74

    if-eqz v0, :cond_9

    monitor-exit p0

    return-void

    .line 459
    :cond_9
    :try_start_9
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v3, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->generation:J

    iget v5, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->attempt:I

    iget v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->provider:I

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    const-wide/16 v7, 0x0

    if-nez v0, :cond_1b

    move-wide v9, v7

    goto :goto_21

    :cond_1b
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->serial()J

    move-result-wide v9

    :goto_21
    iget v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->healthStatus:I

    int-to-long v11, v0

    const-wide/16 v13, 0x0

    const-wide/16 v15, 0x0

    move-wide/from16 v17, v7

    const/16 v7, 0x8

    const/16 v8, 0x10

    invoke-static/range {v2 .. v16}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->lyrics(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JIIIIJJJJ)V

    .line 460
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    if-eqz v0, :cond_3c

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->retire(J)V

    .line 461
    :cond_3c
    const/4 v0, 0x4

    iput v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->healthStatus:I

    .line 462
    const/4 v0, 0x1

    iput-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->closed:Z

    const/4 v2, 0x0

    iput-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    iput-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->sessionInput:Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->cancellation:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->cancel()V

    .line 463
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->task:Ljava/util/concurrent/FutureTask;

    if-eqz v2, :cond_55

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->task:Ljava/util/concurrent/FutureTask;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/FutureTask;->cancel(Z)Z

    :cond_55
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->delivery:Ljava/lang/Runnable;

    if-eqz v0, :cond_62

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$200()Landroid/os/Handler;

    move-result-object v0

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->delivery:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 464
    :cond_62
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$800()Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->purge()V

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v2, 0x17

    const/16 v3, 0x10

    invoke-static {v2, v3, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V
    :try_end_72
    .catchall {:try_start_9 .. :try_end_72} :catchall_74

    .line 465
    monitor-exit p0

    return-void

    .line 457
    :catchall_74
    move-exception v0

    :try_start_75
    monitor-exit p0
    :try_end_76
    .catchall {:try_start_75 .. :try_end_76} :catchall_74

    throw v0
.end method

.method failed(Z)V
    .registers 4

    .line 446
    const-wide/16 v0, 0x0

    invoke-virtual {p0, p1, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->failed(ZJ)V

    .line 447
    return-void
.end method

.method failed(ZJ)V
    .registers 24

    .line 449
    move-object/from16 v0, p0

    const/4 v1, 0x2

    iput v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->healthStatus:I

    .line 450
    if-nez p1, :cond_c

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    const/4 v3, 0x1

    iput-boolean v3, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->deterministicHeld:Z

    .line 451
    :cond_c
    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->live()Z

    move-result v2

    const-wide/16 v3, 0x0

    if-eqz v2, :cond_47

    if-eqz p1, :cond_47

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-nez v2, :cond_47

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget v2, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retriesForSong:I

    if-ge v2, v1, :cond_47

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->searchAttempts:I

    const/4 v2, 0x3

    if-ge v1, v2, :cond_47

    .line 452
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-object v5, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget v5, v5, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retriesForSong:I

    if-nez v5, :cond_34

    const-wide/16 v5, 0x3a98

    goto :goto_37

    :cond_34
    const-wide/32 v5, 0xea60

    :goto_37
    add-long/2addr v1, v5

    .line 453
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceRetryAt()J

    move-result-wide v5

    move-wide/from16 v7, p2

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    .line 452
    invoke-static {v1, v2, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    goto :goto_48

    .line 453
    :cond_47
    move-wide v1, v3

    :goto_48
    iput-wide v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->retryAt:J

    .line 454
    iget-object v5, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v6, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->generation:J

    iget v8, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->attempt:I

    iget v9, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->provider:I

    iget-wide v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->retryAt:J

    cmp-long v1, v1, v3

    if-lez v1, :cond_5c

    const/4 v1, 0x0

    goto :goto_5d

    :cond_5c
    const/4 v1, 0x7

    :goto_5d
    move v11, v1

    .line 455
    if-eqz p1, :cond_64

    const-wide/16 v1, 0x1

    move-wide v12, v1

    goto :goto_65

    :cond_64
    move-wide v12, v3

    :goto_65
    iget-wide v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->retryAt:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v14

    sub-long/2addr v1, v14

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v14

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->searchAttempts:I

    int-to-long v1, v1

    .line 454
    const/4 v10, 0x5

    const-wide/16 v18, 0x3

    move-wide/from16 v16, v1

    invoke-static/range {v5 .. v19}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->lyrics(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JIIIIJJJJ)V

    .line 456
    return-void
.end method

.method live()Z
    .registers 2

    .line 368
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->closed:Z

    if-nez v0, :cond_14

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->valid()Z

    move-result v0

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->request:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    if-ne v0, p0, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    return v0
.end method

.method start()V
    .registers 20

    .line 381
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->searchAttempts:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    iput v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->searchAttempts:I

    iput v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->attempt:I

    .line 382
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    if-eqz v0, :cond_16

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->attempt:I

    iput v2, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->lyricAttempt:I

    .line 383
    :cond_16
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v5, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->generation:J

    iget v7, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->attempt:I

    const-wide/16 v15, 0x0

    const-wide/16 v17, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x6

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const-wide/16 v13, 0x0

    invoke-static/range {v4 .. v18}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->lyrics(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JIIIIJJJJ)V

    .line 384
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v2, "\u68c0\u7d22\u4e2d\uff08\u7ecf\u9a8c\u5339\u914d\uff09"

    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    .line 385
    const/4 v0, 0x5

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/4 v4, 0x0

    invoke-static {v0, v4, v2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 386
    new-instance v0, Ljava/util/concurrent/FutureTask;

    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    invoke-direct {v2, v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;)V

    invoke-direct {v0, v2}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    iput-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->task:Ljava/util/concurrent/FutureTask;

    .line 434
    const/4 v2, 0x6

    :try_start_49
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$800()Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object v0

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->task:Ljava/util/concurrent/FutureTask;

    invoke-virtual {v0, v5}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_52
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_49 .. :try_end_52} :catch_68
    .catch Ljava/lang/RuntimeException; {:try_start_49 .. :try_end_52} :catch_53

    .line 443
    :goto_52
    goto :goto_88

    .line 439
    :catch_53
    move-exception v0

    .line 440
    invoke-virtual {v1, v4}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->failed(Z)V

    .line 441
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v3, "\u68c0\u7d22\u672a\u5b8c\u6210\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    invoke-static {v0, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    .line 442
    const/16 v0, 0xf

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v2, v0, v3}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    goto :goto_88

    .line 435
    :catch_68
    move-exception v0

    .line 436
    invoke-virtual {v1, v3}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->failed(Z)V

    .line 437
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->retryAt:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-lez v3, :cond_7b

    const-string v3, "\u8bf7\u6c42\u961f\u5217\u5fd9\uff0c\u7a0d\u540e\u81ea\u52a8\u91cd\u8bd5"

    goto :goto_7d

    :cond_7b
    const-string v3, "\u8bf7\u6c42\u961f\u5217\u5fd9\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    :goto_7d
    invoke-static {v0, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    .line 438
    const/16 v0, 0x17

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v2, v0, v3}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    goto :goto_52

    .line 444
    :goto_88
    return-void
.end method
