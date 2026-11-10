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

    .line 107
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 91
    new-instance p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;

    invoke-direct {p1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->cancellation:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;

    .line 94
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->lastObservation:J

    .line 101
    new-instance p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$1;

    invoke-direct {p1, p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;)V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->requestTimeout:Ljava/lang/Runnable;

    .line 107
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

    .line 244
    monitor-enter p0

    .line 245
    const/4 v0, 0x1

    :try_start_2
    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->cancelled:Z

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->task:Ljava/util/concurrent/FutureTask;

    const/4 v2, 0x0

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->task:Ljava/util/concurrent/FutureTask;

    .line 246
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->delivery:Ljava/lang/Runnable;

    if-eqz v3, :cond_1a

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$200(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Landroid/os/Handler;

    move-result-object v3

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->delivery:Ljava/lang/Runnable;

    invoke-virtual {v3, v4}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->delivery:Ljava/lang/Runnable;

    .line 247
    :cond_1a
    monitor-exit p0
    :try_end_1b
    .catchall {:try_start_2 .. :try_end_1b} :catchall_38

    .line 248
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->cancellation:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->cancel()V

    .line 249
    if-eqz v1, :cond_37

    invoke-virtual {v1, v0}, Ljava/util/concurrent/FutureTask;->cancel(Z)Z

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$1000(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->remove(Ljava/lang/Runnable;)Z

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$1000(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->purge()V

    .line 250
    :cond_37
    return-void

    .line 247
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

    .line 253
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->closed:Z

    if-eqz v0, :cond_5

    return-void

    .line 254
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->closed:Z

    .line 255
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$300(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    move-result-object v0

    const/4 v1, 0x0

    if-ne v0, p0, :cond_16

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$302(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    .line 256
    :cond_16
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

    .line 257
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    .line 258
    if-eqz v0, :cond_38

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->close()V

    .line 259
    :cond_38
    return-void
.end method

.method live()Z
    .registers 3

    .line 117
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

    .line 122
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->live()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 123
    :cond_8
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$400(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$PlaybackReader;

    move-result-object v0

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-interface {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$PlaybackReader;->read(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    move-result-object v0

    .line 124
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 125
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->live()Z

    move-result v4

    const/16 v5, 0x10

    if-eqz v4, :cond_be

    if-eqz v0, :cond_be

    iget-object v4, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-object v6, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-ne v4, v6, :cond_be

    iget-wide v6, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->sequence:J

    const-wide/16 v8, 0x0

    cmp-long v4, v6, v8

    if-lez v4, :cond_be

    iget-wide v6, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->sequence:J

    iget-wide v10, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->lastObservation:J

    cmp-long v4, v6, v10

    if-ltz v4, :cond_be

    iget-wide v6, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->observedElapsedMs:J

    cmp-long v4, v6, v8

    if-ltz v4, :cond_be

    iget-wide v6, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->observedElapsedMs:J

    cmp-long v4, v2, v6

    if-ltz v4, :cond_be

    iget v4, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->state:I

    const/4 v6, 0x1

    if-lt v4, v6, :cond_be

    iget v4, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->state:I

    const/4 v7, 0x3

    if-gt v4, v7, :cond_be

    iget-wide v10, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->positionMs:J

    cmp-long v4, v10, v8

    if-ltz v4, :cond_be

    iget-wide v8, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->positionMs:J

    const-wide/32 v10, 0x7fffffff

    cmp-long v4, v8, v10

    if-gtz v4, :cond_be

    iget-wide v8, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->positionMs:J

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v10, v4, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    cmp-long v4, v8, v10

    if-gtz v4, :cond_be

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->last:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    if-eqz v4, :cond_76

    iget-wide v8, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->observedElapsedMs:J

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->last:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide v10, v4, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->observedElapsedMs:J

    cmp-long v4, v8, v10

    if-gez v4, :cond_76

    goto :goto_be

    .line 134
    :cond_76
    iget-wide v8, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->observedElapsedMs:J

    sub-long/2addr v2, v8

    const-wide/16 v8, 0x1388

    cmp-long v2, v2, v8

    const/4 v3, 0x0

    const/4 v4, 0x2

    if-lez v2, :cond_9d

    .line 135
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->last:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    if-ne v0, v2, :cond_97

    iget-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->documentSent:Z

    if-eqz v2, :cond_97

    iget v2, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->state:I

    if-ne v2, v4, :cond_97

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    .line 136
    invoke-static {v2, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->retireHistoricalPause(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;)Z

    move-result v0

    if-eqz v0, :cond_97

    .line 139
    iput-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    .line 141
    :cond_97
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticRequest:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v5, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return v1

    .line 143
    :cond_9d
    iget-wide v8, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->sequence:J

    iget-wide v10, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->lastObservation:J

    cmp-long v2, v8, v10

    if-nez v2, :cond_ab

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->last:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    if-ne v0, v2, :cond_aa

    move v1, v6

    :cond_aa
    return v1

    .line 144
    :cond_ab
    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->last:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide v8, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->sequence:J

    iput-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->lastObservation:J

    .line 145
    invoke-virtual {p0, v4, v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->send(ILjava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_b8

    return v1

    .line 146
    :cond_b8
    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->state:I

    if-eq v0, v7, :cond_bd

    move v1, v6

    :cond_bd
    return v1

    .line 132
    :cond_be
    :goto_be
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticRequest:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v5, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return v1
.end method

.method open()V
    .registers 4

    .line 111
    const/4 v0, 0x1

    const-string v1, "historical.metadata.search"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol;->connect(ILjava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    .line 112
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->track()Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-ne v0, v1, :cond_2f

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->observe()Z

    move-result v0

    if-nez v0, :cond_1a

    goto :goto_2f

    .line 113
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

    .line 114
    :cond_2e
    return-void

    .line 112
    :cond_2f
    :goto_2f
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->close()V

    return-void
.end method

.method request()V
    .registers 8

    .line 176
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->live()Z

    move-result v0

    if-eqz v0, :cond_a8

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->busy:Z

    if-nez v0, :cond_a8

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->documentSent:Z

    if-eqz v0, :cond_10

    goto/16 :goto_a8

    .line 177
    :cond_10
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->key:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$500(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 178
    const/16 v1, 0xf

    const/4 v2, 0x1

    if-eqz v0, :cond_32

    .line 179
    iput v2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticCache:I

    .line 180
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticRequest:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v1, v3}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 181
    invoke-virtual {p0, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->send(ILjava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->documentSent:Z

    .line 182
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->documentSent:Z

    if-nez v0, :cond_31

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->close()V

    .line 183
    :cond_31
    return-void

    .line 185
    :cond_32
    const/4 v0, 0x2

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticCache:I

    .line 186
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$600(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-gez v0, :cond_44

    return-void

    .line 187
    :cond_44
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->request(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v0

    .line 188
    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticRequest:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 189
    const/4 v3, 0x5

    invoke-static {v3, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 190
    iput-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->busy:Z

    .line 191
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    const-wide/16 v5, 0x4650

    add-long/2addr v3, v5

    iput-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->requestExpires:J

    .line 192
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$200(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Landroid/os/Handler;

    move-result-object v3

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->requestTimeout:Ljava/lang/Runnable;

    invoke-virtual {v3, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 193
    new-instance v3, Ljava/util/concurrent/FutureTask;

    new-instance v4, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    invoke-direct {v4, p0, v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;-><init>(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    invoke-direct {v3, v4}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 231
    monitor-enter p0

    .line 232
    :try_start_71
    iget-boolean v4, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->cancelled:Z

    const/4 v5, 0x0

    if-eqz v4, :cond_7d

    iput-boolean v5, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->busy:Z

    invoke-virtual {v3, v2}, Ljava/util/concurrent/FutureTask;->cancel(Z)Z

    monitor-exit p0

    return-void

    .line 233
    :cond_7d
    iput-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->task:Ljava/util/concurrent/FutureTask;

    .line 234
    monitor-exit p0
    :try_end_80
    .catchall {:try_start_71 .. :try_end_80} :catchall_a5

    .line 235
    :try_start_80
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$1000(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_89
    .catch Ljava/lang/RuntimeException; {:try_start_80 .. :try_end_89} :catch_8a

    .line 239
    goto :goto_a4

    .line 236
    :catch_8a
    move-exception v2

    .line 237
    const/4 v2, 0x6

    invoke-static {v2, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 238
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$200(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->requestTimeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->task:Ljava/util/concurrent/FutureTask;

    iput-boolean v5, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->busy:Z

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$000(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)V

    .line 240
    :goto_a4
    return-void

    .line 234
    :catchall_a5
    move-exception v0

    :try_start_a6
    monitor-exit p0
    :try_end_a7
    .catchall {:try_start_a6 .. :try_end_a7} :catchall_a5

    throw v0

    .line 176
    :cond_a8
    :goto_a8
    return-void
.end method

.method public run()V
    .registers 4

    .line 167
    :try_start_0
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->observe()Z

    move-result v0

    if-nez v0, :cond_a

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->close()V

    return-void

    .line 168
    :cond_a
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->documentSent:Z

    if-nez v0, :cond_15

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->busy:Z

    if-nez v0, :cond_15

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->request()V

    .line 169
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

    .line 172
    :cond_26
    goto :goto_30

    .line 170
    :catch_27
    move-exception v0

    .line 171
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->close()V

    const-string v1, "historical_poll"

    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 173
    :goto_30
    return-void
.end method

.method send(ILjava/lang/String;)Z
    .registers 23

    .line 150
    move-object/from16 v0, p0

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->live()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_74

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->last:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    if-eqz v1, :cond_74

    iget-wide v3, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->eventSequence:J

    const-wide v5, 0x7fffffffffffffffL

    cmp-long v1, v3, v5

    if-nez v1, :cond_19

    goto :goto_74

    .line 151
    :cond_19
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    .line 152
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->last:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->observedElapsedMs:J

    sub-long/2addr v3, v5

    .line 153
    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-ltz v1, :cond_73

    const-wide/16 v5, 0x1388

    cmp-long v1, v3, v5

    if-lez v1, :cond_2f

    goto :goto_73

    .line 154
    :cond_2f
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->last:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide v1, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->positionMs:J

    .line 155
    iget-object v5, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->last:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget v5, v5, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->state:I

    const/4 v6, 0x1

    if-ne v5, v6, :cond_3b

    add-long/2addr v1, v3

    .line 156
    :cond_3b
    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v3, v3, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v17

    .line 158
    iget-object v7, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    iget-object v9, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v1, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->eventSequence:J

    const-wide/16 v3, 0x1

    add-long v10, v1, v3

    iput-wide v10, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->eventSequence:J

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->last:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide v12, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->observedElapsedMs:J

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->last:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget v1, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->state:I

    const/4 v8, 0x1

    const-string v14, "ms"

    move/from16 v15, p1

    move-object/from16 v19, p2

    move/from16 v16, v1

    invoke-virtual/range {v7 .. v19}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->submit(ILcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;JJLjava/lang/String;IIJLjava/lang/String;)Z

    move-result v1

    .line 160
    if-ne v15, v6, :cond_72

    if-eqz v1, :cond_6b

    .line 161
    const/16 v2, 0x8

    goto :goto_6d

    :cond_6b
    const/16 v2, 0x9

    :goto_6d
    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticRequest:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 160
    invoke-static {v2, v3}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 162
    :cond_72
    return v1

    .line 153
    :cond_73
    :goto_73
    return v2

    .line 150
    :cond_74
    :goto_74
    return v2
.end method
