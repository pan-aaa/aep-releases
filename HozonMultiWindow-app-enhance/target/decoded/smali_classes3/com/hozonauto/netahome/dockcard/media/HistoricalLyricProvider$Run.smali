.class final Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;
.super Ljava/lang/Object;
.source "HistoricalLyricProvider.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Run"
.end annotation


# instance fields
.field busy:Z

.field final cancellation:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;

.field volatile cancelled:Z

.field closed:Z

.field delivery:Ljava/lang/Runnable;

.field diagnosticAttempts:I

.field diagnosticCache:I

.field diagnosticRequest:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

.field documentSent:Z

.field eventSequence:J

.field final key:Ljava/lang/String;

.field last:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

.field lastObservation:J

.field requestExpires:J

.field final requestTimeout:Ljava/lang/Runnable;

.field session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

.field volatile task:Ljava/util/concurrent/FutureTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/FutureTask<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

.field final track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)V
    .registers 5

    .line 115
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 98
    new-instance p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;

    invoke-direct {p1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->cancellation:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;

    .line 101
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->lastObservation:J

    .line 109
    new-instance p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$1;

    invoke-direct {p1, p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;)V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->requestTimeout:Ljava/lang/Runnable;

    .line 115
    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$100(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->key:Ljava/lang/String;

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticRequest:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    return-void
.end method


# virtual methods
.method cancelWork()V
    .registers 6

    .line 278
    monitor-enter p0

    .line 279
    const/4 v0, 0x1

    :try_start_2
    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->cancelled:Z

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->task:Ljava/util/concurrent/FutureTask;

    const/4 v2, 0x0

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->task:Ljava/util/concurrent/FutureTask;

    .line 280
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->delivery:Ljava/lang/Runnable;

    if-eqz v3, :cond_1a

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$200(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Landroid/os/Handler;

    move-result-object v3

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->delivery:Ljava/lang/Runnable;

    invoke-virtual {v3, v4}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->delivery:Ljava/lang/Runnable;

    .line 281
    :cond_1a
    monitor-exit p0
    :try_end_1b
    .catchall {:try_start_2 .. :try_end_1b} :catchall_38

    .line 282
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->cancellation:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->cancel()V

    .line 283
    if-eqz v1, :cond_37

    invoke-virtual {v1, v0}, Ljava/util/concurrent/FutureTask;->cancel(Z)Z

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$1100(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->remove(Ljava/lang/Runnable;)Z

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$1100(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->purge()V

    .line 284
    :cond_37
    return-void

    .line 281
    :catchall_38
    move-exception v0

    :try_start_39
    monitor-exit p0
    :try_end_3a
    .catchall {:try_start_39 .. :try_end_3a} :catchall_38

    throw v0
.end method

.method close()V
    .registers 4

    .line 287
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->closed:Z

    if-eqz v0, :cond_5

    return-void

    .line 288
    :cond_5
    const/16 v0, 0x9

    const-wide/16 v1, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticDelivery(IJ)V

    .line 289
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->closed:Z

    .line 290
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$300(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    move-result-object v0

    const/4 v1, 0x0

    if-ne v0, p0, :cond_1d

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$302(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    .line 291
    :cond_1d
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$200(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$200(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Landroid/os/Handler;

    move-result-object v0

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->requestTimeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->cancelWork()V

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->last:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    .line 292
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    .line 293
    if-eqz v0, :cond_3f

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->close()V

    .line 294
    :cond_3f
    return-void
.end method

.method diagnosticDelivery(IJ)V
    .registers 20

    .line 191
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticRequest:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v2, v2, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->generation:J

    iget v4, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticAttempts:I

    .line 192
    iget-object v5, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticRequest:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    if-nez v5, :cond_10

    const/4 v5, 0x0

    goto :goto_14

    :cond_10
    iget-object v5, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticRequest:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget v5, v5, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->lyricProvider:I

    :goto_14
    iget-boolean v6, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->documentSent:Z

    const-wide/16 v7, 0x1

    const-wide/16 v9, 0x0

    move-wide v12, v9

    if-eqz v6, :cond_1f

    move-wide v10, v7

    goto :goto_20

    :cond_1f
    move-wide v10, v12

    :goto_20
    iget-boolean v6, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->busy:Z

    if-eqz v6, :cond_25

    move-wide v12, v7

    .line 191
    :cond_25
    const/16 v6, 0x8

    const-wide/16 v14, 0x0

    move/from16 v7, p1

    move-wide/from16 v8, p2

    invoke-static/range {v1 .. v15}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->lyrics(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JIIIIJJJJ)V

    .line 193
    return-void
.end method

.method live()Z
    .registers 3

    .line 125
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->closed:Z

    if-nez v0, :cond_24

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->cancelled:Z

    if-nez v0, :cond_24

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$300(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    move-result-object v0

    if-ne v0, p0, :cond_24

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    iget-boolean v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->closed:Z

    if-nez v0, :cond_24

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-ne v0, v1, :cond_24

    const/4 v0, 0x1

    goto :goto_25

    :cond_24
    const/4 v0, 0x0

    :goto_25
    return v0
.end method

.method observe()Z
    .registers 13

    .line 130
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->live()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_e

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticRequest:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v0, v2, v2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->pauseBoundary(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;II)V

    return v1

    .line 131
    :cond_e
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$400(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$PlaybackReader;

    move-result-object v0

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-interface {v0, v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$PlaybackReader;->read(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    move-result-object v0

    .line 132
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    .line 133
    invoke-virtual {p0, v0, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->sampleRejection(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;J)I

    move-result v5

    .line 134
    const/16 v6, 0x10

    if-eqz v5, :cond_31

    .line 135
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticRequest:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v0, v2, v5}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->pauseBoundary(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;II)V

    .line 136
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticRequest:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v6, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return v1

    .line 138
    :cond_31
    iget-wide v7, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->observedElapsedMs:J

    sub-long/2addr v3, v7

    const-wide/16 v7, 0x1388

    cmp-long v3, v3, v7

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v7, 0x2

    if-lez v3, :cond_6b

    .line 139
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->last:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    if-eq v0, v3, :cond_47

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticRequest:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v0, v7, v2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->pauseBoundary(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;II)V

    goto :goto_65

    .line 140
    :cond_47
    iget-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->documentSent:Z

    if-nez v2, :cond_51

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticRequest:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v0, v7, v7}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->pauseBoundary(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;II)V

    goto :goto_65

    .line 141
    :cond_51
    iget v2, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->state:I

    if-eq v2, v7, :cond_5b

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticRequest:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v0, v7, v4}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->pauseBoundary(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;II)V

    goto :goto_65

    .line 142
    :cond_5b
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    invoke-static {v2, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->retireHistoricalPause(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;)Z

    move-result v0

    if-eqz v0, :cond_65

    .line 145
    iput-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    .line 147
    :cond_65
    :goto_65
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticRequest:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v6, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return v1

    .line 149
    :cond_6b
    iget-wide v8, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->sequence:J

    iget-wide v10, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->lastObservation:J

    cmp-long v3, v8, v10

    if-nez v3, :cond_79

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->last:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    if-ne v0, v3, :cond_78

    move v1, v2

    :cond_78
    return v1

    .line 150
    :cond_79
    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->last:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide v8, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->sequence:J

    iput-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->lastObservation:J

    .line 151
    invoke-virtual {p0, v7, v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->send(ILjava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_86

    return v1

    .line 152
    :cond_86
    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->state:I

    if-eq v0, v4, :cond_8b

    move v1, v2

    :cond_8b
    return v1
.end method

.method open()V
    .registers 4

    .line 119
    const/4 v0, 0x1

    const-string v1, "historical.metadata.search"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol;->connect(ILjava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    .line 120
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->track()Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-ne v0, v1, :cond_2f

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->observe()Z

    move-result v0

    if-nez v0, :cond_1a

    goto :goto_2f

    .line 121
    :cond_1a
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->request()V

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->live()Z

    move-result v0

    if-eqz v0, :cond_2e

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$200(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 122
    :cond_2e
    return-void

    .line 120
    :cond_2f
    :goto_2f
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->close()V

    return-void
.end method

.method request()V
    .registers 21

    .line 206
    move-object/from16 v1, p0

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->live()Z

    move-result v0

    if-eqz v0, :cond_102

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->busy:Z

    if-nez v0, :cond_102

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->documentSent:Z

    if-eqz v0, :cond_12

    goto/16 :goto_102

    .line 207
    :cond_12
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->key:Ljava/lang/String;

    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$500(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 208
    const/16 v2, 0xf

    const/4 v3, 0x1

    if-eqz v0, :cond_59

    .line 209
    iput v3, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticCache:I

    .line 210
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticRequest:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v2, v4}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 211
    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticRequest:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v6, v2, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->generation:J

    iget v8, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticAttempts:I

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$600(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Ljava/util/LinkedHashMap;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->size()I

    move-result v2

    int-to-long v14, v2

    const-wide/16 v16, 0x0

    const-wide/16 v18, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x6

    const/4 v11, 0x1

    const-wide/16 v12, 0x1

    invoke-static/range {v5 .. v19}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->lyrics(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JIIIIJJJJ)V

    .line 212
    invoke-virtual {v1, v3, v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->send(ILjava/lang/String;)Z

    move-result v0

    iput-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->documentSent:Z

    .line 213
    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->documentSent:Z

    if-eqz v0, :cond_55

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$700(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;)V

    goto :goto_58

    :cond_55
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->close()V

    .line 214
    :goto_58
    return-void

    .line 216
    :cond_59
    const/4 v0, 0x2

    iput v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticCache:I

    .line 217
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$800(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)J

    move-result-wide v6

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->serviceRetryAt()J

    move-result-wide v8

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    cmp-long v0, v4, v6

    if-gez v0, :cond_73

    return-void

    .line 218
    :cond_73
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->request(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v4

    .line 219
    iput-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticRequest:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 220
    iget v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticAttempts:I

    const v5, 0x7fffffff

    if-ne v0, v5, :cond_85

    iget v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticAttempts:I

    goto :goto_8a

    :cond_85
    iget v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticAttempts:I

    add-int/2addr v0, v3

    iput v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticAttempts:I

    :goto_8a
    move v7, v0

    .line 221
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v5, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->generation:J

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$600(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Ljava/util/LinkedHashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->size()I

    move-result v0

    int-to-long v13, v0

    const-wide/16 v15, 0x0

    const-wide/16 v17, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x6

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    invoke-static/range {v4 .. v18}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->lyrics(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JIIIIJJJJ)V

    .line 222
    const/4 v0, 0x5

    invoke-static {v0, v4}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 223
    iput-boolean v3, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->busy:Z

    .line 224
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    const-wide/16 v8, 0x7530

    add-long/2addr v5, v8

    iput-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->requestExpires:J

    .line 225
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$200(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Landroid/os/Handler;

    move-result-object v0

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->requestTimeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v5, v8, v9}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 226
    new-instance v0, Ljava/util/concurrent/FutureTask;

    new-instance v5, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    invoke-direct {v5, v1, v4, v7}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;-><init>(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;I)V

    invoke-direct {v0, v5}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 265
    monitor-enter p0

    .line 266
    :try_start_cb
    iget-boolean v5, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->cancelled:Z

    const/4 v6, 0x0

    if-eqz v5, :cond_d7

    iput-boolean v6, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->busy:Z

    invoke-virtual {v0, v3}, Ljava/util/concurrent/FutureTask;->cancel(Z)Z

    monitor-exit p0

    return-void

    .line 267
    :cond_d7
    iput-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->task:Ljava/util/concurrent/FutureTask;

    .line 268
    monitor-exit p0
    :try_end_da
    .catchall {:try_start_cb .. :try_end_da} :catchall_ff

    .line 269
    :try_start_da
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$1100(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_e3
    .catch Ljava/lang/RuntimeException; {:try_start_da .. :try_end_e3} :catch_e4

    .line 273
    goto :goto_fe

    .line 270
    :catch_e4
    move-exception v0

    .line 271
    const/4 v3, 0x6

    invoke-static {v3, v2, v4}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 272
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$200(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Landroid/os/Handler;

    move-result-object v2

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->requestTimeout:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v2, 0x0

    iput-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->task:Ljava/util/concurrent/FutureTask;

    iput-boolean v6, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->busy:Z

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v2, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$000(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;Ljava/lang/Exception;)V

    .line 274
    :goto_fe
    return-void

    .line 268
    :catchall_ff
    move-exception v0

    :try_start_100
    monitor-exit p0
    :try_end_101
    .catchall {:try_start_100 .. :try_end_101} :catchall_ff

    throw v0

    .line 206
    :cond_102
    :goto_102
    return-void
.end method

.method public run()V
    .registers 4

    .line 197
    :try_start_0
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->observe()Z

    move-result v0

    if-nez v0, :cond_a

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->close()V

    return-void

    .line 198
    :cond_a
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->documentSent:Z

    if-nez v0, :cond_15

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->busy:Z

    if-nez v0, :cond_15

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->request()V

    .line 199
    :cond_15
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->live()Z

    move-result v0

    if-eqz v0, :cond_26

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$200(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_26
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_26} :catch_27

    .line 202
    :cond_26
    goto :goto_30

    .line 200
    :catch_27
    move-exception v0

    .line 201
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->close()V

    const-string v1, "historical_poll"

    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 203
    :goto_30
    return-void
.end method

.method sampleRejection(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;J)I
    .registers 14

    .line 157
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->live()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_8

    return v1

    .line 158
    :cond_8
    if-eqz p1, :cond_6f

    iget-object v0, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eq v0, v2, :cond_11

    goto :goto_6f

    .line 160
    :cond_11
    iget-wide v2, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->sequence:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    const/4 v2, 0x3

    if-lez v0, :cond_6e

    iget-wide v6, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->sequence:J

    iget-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->lastObservation:J

    cmp-long v0, v6, v8

    if-gez v0, :cond_23

    goto :goto_6e

    .line 162
    :cond_23
    iget-wide v6, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->observedElapsedMs:J

    cmp-long v0, v6, v4

    if-ltz v0, :cond_6c

    iget-wide v6, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->observedElapsedMs:J

    cmp-long p2, p2, v6

    if-gez p2, :cond_30

    goto :goto_6c

    .line 164
    :cond_30
    iget p2, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->state:I

    if-lt p2, v1, :cond_6a

    iget p2, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->state:I

    if-le p2, v2, :cond_39

    goto :goto_6a

    .line 166
    :cond_39
    iget-wide p2, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->positionMs:J

    cmp-long p2, p2, v4

    if-ltz p2, :cond_68

    iget-wide p2, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->positionMs:J

    const-wide/32 v0, 0x7fffffff

    cmp-long p2, p2, v0

    if-lez p2, :cond_49

    goto :goto_68

    .line 168
    :cond_49
    iget-wide p2, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->positionMs:J

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    cmp-long p2, p2, v0

    if-lez p2, :cond_55

    const/4 p1, 0x7

    return p1

    .line 169
    :cond_55
    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->last:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    if-eqz p2, :cond_66

    iget-wide p1, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->observedElapsedMs:J

    iget-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->last:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide v0, p3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->observedElapsedMs:J

    cmp-long p1, p1, v0

    if-gez p1, :cond_66

    const/16 p1, 0x8

    return p1

    .line 170
    :cond_66
    const/4 p1, 0x0

    return p1

    .line 167
    :cond_68
    :goto_68
    const/4 p1, 0x6

    return p1

    .line 165
    :cond_6a
    :goto_6a
    const/4 p1, 0x5

    return p1

    .line 163
    :cond_6c
    :goto_6c
    const/4 p1, 0x4

    return p1

    .line 161
    :cond_6e
    :goto_6e
    return v2

    .line 159
    :cond_6f
    :goto_6f
    const/4 p1, 0x2

    return p1
.end method

.method send(ILjava/lang/String;)Z
    .registers 20

    .line 174
    move-object/from16 v0, p0

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->live()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_7e

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->last:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    if-eqz v1, :cond_7e

    iget-wide v3, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->eventSequence:J

    const-wide v5, 0x7fffffffffffffffL

    cmp-long v1, v3, v5

    if-nez v1, :cond_19

    goto :goto_7e

    .line 175
    :cond_19
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    .line 176
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->last:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->observedElapsedMs:J

    sub-long/2addr v3, v5

    .line 177
    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-ltz v1, :cond_7d

    const-wide/16 v5, 0x1388

    cmp-long v1, v3, v5

    if-lez v1, :cond_2f

    goto :goto_7d

    .line 178
    :cond_2f
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->last:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide v1, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->positionMs:J

    .line 179
    iget-object v5, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->last:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget v5, v5, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->state:I

    const/4 v14, 0x1

    if-ne v5, v14, :cond_3b

    add-long/2addr v1, v3

    .line 180
    :cond_3b
    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v3, v3, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v11

    .line 182
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v4, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->eventSequence:J

    const-wide/16 v6, 0x1

    add-long/2addr v4, v6

    iput-wide v4, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->eventSequence:J

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->last:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide v8, v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->observedElapsedMs:J

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->last:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget v10, v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->state:I

    const/4 v2, 0x1

    move-wide v15, v6

    move-wide v6, v8

    const-string v8, "ms"

    move/from16 v9, p1

    move-object/from16 v13, p2

    invoke-virtual/range {v1 .. v13}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->submit(ILcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;JJLjava/lang/String;IIJLjava/lang/String;)Z

    move-result v1

    .line 184
    if-ne v9, v14, :cond_71

    if-eqz v1, :cond_6a

    .line 185
    const/16 v2, 0x8

    goto :goto_6c

    :cond_6a
    const/16 v2, 0x9

    :goto_6c
    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticRequest:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 184
    invoke-static {v2, v3}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 186
    :cond_71
    if-ne v9, v14, :cond_7c

    if-eqz v1, :cond_76

    goto :goto_77

    :cond_76
    const/4 v14, 0x7

    :goto_77
    const-wide/16 v2, 0x1

    invoke-virtual {v0, v14, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticDelivery(IJ)V

    .line 187
    :cond_7c
    return v1

    .line 177
    :cond_7d
    :goto_7d
    return v2

    .line 174
    :cond_7e
    :goto_7e
    return v2
.end method
