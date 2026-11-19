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

    .line 260
    monitor-enter p0

    .line 261
    const/4 v0, 0x1

    :try_start_2
    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->cancelled:Z

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->task:Ljava/util/concurrent/FutureTask;

    const/4 v2, 0x0

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->task:Ljava/util/concurrent/FutureTask;

    .line 262
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->delivery:Ljava/lang/Runnable;

    if-eqz v3, :cond_1a

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$200(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Landroid/os/Handler;

    move-result-object v3

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->delivery:Ljava/lang/Runnable;

    invoke-virtual {v3, v4}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->delivery:Ljava/lang/Runnable;

    .line 263
    :cond_1a
    monitor-exit p0
    :try_end_1b
    .catchall {:try_start_2 .. :try_end_1b} :catchall_38

    .line 264
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->cancellation:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->cancel()V

    .line 265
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

    .line 266
    :cond_37
    return-void

    .line 263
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

    .line 269
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->closed:Z

    if-eqz v0, :cond_5

    return-void

    .line 270
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->closed:Z

    .line 271
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$300(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    move-result-object v0

    const/4 v1, 0x0

    if-ne v0, p0, :cond_16

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$302(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    .line 272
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

    .line 273
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    .line 274
    if-eqz v0, :cond_38

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->close()V

    .line 275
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

    const/4 v2, 0x1

    if-nez v0, :cond_e

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticRequest:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v0, v2, v2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->pauseBoundary(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;II)V

    return v1

    .line 123
    :cond_e
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$400(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$PlaybackReader;

    move-result-object v0

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-interface {v0, v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$PlaybackReader;->read(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    move-result-object v0

    .line 124
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    .line 125
    invoke-virtual {p0, v0, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->sampleRejection(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;J)I

    move-result v5

    .line 126
    const/16 v6, 0x10

    if-eqz v5, :cond_31

    .line 127
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticRequest:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v0, v2, v5}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->pauseBoundary(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;II)V

    .line 128
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticRequest:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v6, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return v1

    .line 130
    :cond_31
    iget-wide v7, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->observedElapsedMs:J

    sub-long/2addr v3, v7

    const-wide/16 v7, 0x1388

    cmp-long v3, v3, v7

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v7, 0x2

    if-lez v3, :cond_6b

    .line 131
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->last:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    if-eq v0, v3, :cond_47

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticRequest:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v0, v7, v2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->pauseBoundary(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;II)V

    goto :goto_65

    .line 132
    :cond_47
    iget-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->documentSent:Z

    if-nez v2, :cond_51

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticRequest:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v0, v7, v7}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->pauseBoundary(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;II)V

    goto :goto_65

    .line 133
    :cond_51
    iget v2, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->state:I

    if-eq v2, v7, :cond_5b

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticRequest:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v0, v7, v4}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->pauseBoundary(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;II)V

    goto :goto_65

    .line 134
    :cond_5b
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    invoke-static {v2, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->retireHistoricalPause(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;)Z

    move-result v0

    if-eqz v0, :cond_65

    .line 137
    iput-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->session:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    .line 139
    :cond_65
    :goto_65
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticRequest:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v6, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return v1

    .line 141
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

    .line 142
    :cond_79
    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->last:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide v8, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->sequence:J

    iput-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->lastObservation:J

    .line 143
    invoke-virtual {p0, v7, v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->send(ILjava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_86

    return v1

    .line 144
    :cond_86
    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->state:I

    if-eq v0, v4, :cond_8b

    move v1, v2

    :cond_8b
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

    .line 192
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->live()Z

    move-result v0

    if-eqz v0, :cond_a8

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->busy:Z

    if-nez v0, :cond_a8

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->documentSent:Z

    if-eqz v0, :cond_10

    goto/16 :goto_a8

    .line 193
    :cond_10
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->key:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$500(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 194
    const/16 v1, 0xf

    const/4 v2, 0x1

    if-eqz v0, :cond_32

    .line 195
    iput v2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticCache:I

    .line 196
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticRequest:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v1, v3}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 197
    invoke-virtual {p0, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->send(ILjava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->documentSent:Z

    .line 198
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->documentSent:Z

    if-nez v0, :cond_31

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->close()V

    .line 199
    :cond_31
    return-void

    .line 201
    :cond_32
    const/4 v0, 0x2

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticCache:I

    .line 202
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$600(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-gez v0, :cond_44

    return-void

    .line 203
    :cond_44
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->request(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v0

    .line 204
    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticRequest:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 205
    const/4 v3, 0x5

    invoke-static {v3, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 206
    iput-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->busy:Z

    .line 207
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    const-wide/16 v5, 0x4650

    add-long/2addr v3, v5

    iput-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->requestExpires:J

    .line 208
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$200(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Landroid/os/Handler;

    move-result-object v3

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->requestTimeout:Ljava/lang/Runnable;

    invoke-virtual {v3, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 209
    new-instance v3, Ljava/util/concurrent/FutureTask;

    new-instance v4, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    invoke-direct {v4, p0, v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;-><init>(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    invoke-direct {v3, v4}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 247
    monitor-enter p0

    .line 248
    :try_start_71
    iget-boolean v4, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->cancelled:Z

    const/4 v5, 0x0

    if-eqz v4, :cond_7d

    iput-boolean v5, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->busy:Z

    invoke-virtual {v3, v2}, Ljava/util/concurrent/FutureTask;->cancel(Z)Z

    monitor-exit p0

    return-void

    .line 249
    :cond_7d
    iput-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->task:Ljava/util/concurrent/FutureTask;

    .line 250
    monitor-exit p0
    :try_end_80
    .catchall {:try_start_71 .. :try_end_80} :catchall_a5

    .line 251
    :try_start_80
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$1000(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_89
    .catch Ljava/lang/RuntimeException; {:try_start_80 .. :try_end_89} :catch_8a

    .line 255
    goto :goto_a4

    .line 252
    :catch_8a
    move-exception v2

    .line 253
    const/4 v2, 0x6

    invoke-static {v2, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 254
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

    .line 256
    :goto_a4
    return-void

    .line 250
    :catchall_a5
    move-exception v0

    :try_start_a6
    monitor-exit p0
    :try_end_a7
    .catchall {:try_start_a6 .. :try_end_a7} :catchall_a5

    throw v0

    .line 192
    :cond_a8
    :goto_a8
    return-void
.end method

.method public run()V
    .registers 4

    .line 183
    :try_start_0
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->observe()Z

    move-result v0

    if-nez v0, :cond_a

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->close()V

    return-void

    .line 184
    :cond_a
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->documentSent:Z

    if-nez v0, :cond_15

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->busy:Z

    if-nez v0, :cond_15

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->request()V

    .line 185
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

    .line 188
    :cond_26
    goto :goto_30

    .line 186
    :catch_27
    move-exception v0

    .line 187
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->close()V

    const-string v1, "historical_poll"

    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 189
    :goto_30
    return-void
.end method

.method sampleRejection(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;J)I
    .registers 14

    .line 149
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->live()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_8

    return v1

    .line 150
    :cond_8
    if-eqz p1, :cond_6f

    iget-object v0, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eq v0, v2, :cond_11

    goto :goto_6f

    .line 152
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

    .line 154
    :cond_23
    iget-wide v6, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->observedElapsedMs:J

    cmp-long v0, v6, v4

    if-ltz v0, :cond_6c

    iget-wide v6, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->observedElapsedMs:J

    cmp-long p2, p2, v6

    if-gez p2, :cond_30

    goto :goto_6c

    .line 156
    :cond_30
    iget p2, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->state:I

    if-lt p2, v1, :cond_6a

    iget p2, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->state:I

    if-le p2, v2, :cond_39

    goto :goto_6a

    .line 158
    :cond_39
    iget-wide p2, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->positionMs:J

    cmp-long p2, p2, v4

    if-ltz p2, :cond_68

    iget-wide p2, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->positionMs:J

    const-wide/32 v0, 0x7fffffff

    cmp-long p2, p2, v0

    if-lez p2, :cond_49

    goto :goto_68

    .line 160
    :cond_49
    iget-wide p2, p1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->positionMs:J

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    cmp-long p2, p2, v0

    if-lez p2, :cond_55

    const/4 p1, 0x7

    return p1

    .line 161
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

    .line 162
    :cond_66
    const/4 p1, 0x0

    return p1

    .line 159
    :cond_68
    :goto_68
    const/4 p1, 0x6

    return p1

    .line 157
    :cond_6a
    :goto_6a
    const/4 p1, 0x5

    return p1

    .line 155
    :cond_6c
    :goto_6c
    const/4 p1, 0x4

    return p1

    .line 153
    :cond_6e
    :goto_6e
    return v2

    .line 151
    :cond_6f
    :goto_6f
    const/4 p1, 0x2

    return p1
.end method

.method send(ILjava/lang/String;)Z
    .registers 23

    .line 166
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

    .line 167
    :cond_19
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    .line 168
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->last:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->observedElapsedMs:J

    sub-long/2addr v3, v5

    .line 169
    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-ltz v1, :cond_73

    const-wide/16 v5, 0x1388

    cmp-long v1, v3, v5

    if-lez v1, :cond_2f

    goto :goto_73

    .line 170
    :cond_2f
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->last:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-wide v1, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->positionMs:J

    .line 171
    iget-object v5, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->last:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget v5, v5, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->state:I

    const/4 v6, 0x1

    if-ne v5, v6, :cond_3b

    add-long/2addr v1, v3

    .line 172
    :cond_3b
    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v3, v3, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v17

    .line 174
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

    .line 176
    if-ne v15, v6, :cond_72

    if-eqz v1, :cond_6b

    .line 177
    const/16 v2, 0x8

    goto :goto_6d

    :cond_6b
    const/16 v2, 0x9

    :goto_6d
    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticRequest:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 176
    invoke-static {v2, v3}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 178
    :cond_72
    return v1

    .line 169
    :cond_73
    :goto_73
    return v2

    .line 166
    :cond_74
    :goto_74
    return v2
.end method
