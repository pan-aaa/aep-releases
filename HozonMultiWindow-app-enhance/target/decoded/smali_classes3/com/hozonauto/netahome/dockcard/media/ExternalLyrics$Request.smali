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

.field retryAt:J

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
    .registers 7

    .line 204
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 193
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->cancellation:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;

    .line 195
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/16 v2, 0x4650

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->deadline:J

    .line 203
    const/4 v0, 0x1

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->healthStatus:I

    .line 205
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->request(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 206
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->healthChanged()V

    .line 207
    return-void
.end method


# virtual methods
.method declared-synchronized close()V
    .registers 4

    monitor-enter p0

    .line 272
    :try_start_1
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->retire(J)V

    .line 273
    :cond_c
    const/4 v0, 0x4

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->healthStatus:I

    .line 274
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->closed:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->cancellation:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->cancel()V

    .line 275
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->task:Ljava/util/concurrent/FutureTask;

    if-eqz v1, :cond_23

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->task:Ljava/util/concurrent/FutureTask;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/FutureTask;->cancel(Z)Z

    :cond_23
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->delivery:Ljava/lang/Runnable;

    if-eqz v0, :cond_30

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$200()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->delivery:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 276
    :cond_30
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$800()Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->purge()V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v1, 0x17

    const/16 v2, 0x10

    invoke-static {v1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V
    :try_end_40
    .catchall {:try_start_1 .. :try_end_40} :catchall_42

    .line 277
    monitor-exit p0

    return-void

    .line 271
    :catchall_42
    move-exception v0

    :try_start_43
    monitor-exit p0
    :try_end_44
    .catchall {:try_start_43 .. :try_end_44} :catchall_42

    throw v0
.end method

.method failed(Z)V
    .registers 6

    .line 267
    const/4 v0, 0x2

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->healthStatus:I

    .line 268
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->live()Z

    move-result v1

    if-eqz v1, :cond_27

    if-eqz p1, :cond_27

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-nez p1, :cond_27

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retriesForSong:I

    if-ge p1, v0, :cond_27

    .line 269
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retriesForSong:I

    if-nez p1, :cond_22

    const-wide/16 v2, 0x3a98

    goto :goto_25

    :cond_22
    const-wide/32 v2, 0xea60

    :goto_25
    add-long/2addr v0, v2

    goto :goto_29

    :cond_27
    const-wide/16 v0, 0x0

    :goto_29
    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->retryAt:J

    .line 270
    return-void
.end method

.method live()Z
    .registers 2

    .line 208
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
    .registers 7

    .line 210
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v1, "\u68c0\u7d22\u4e2d\uff08\u7ecf\u9a8c\u5339\u914d\uff09"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    .line 211
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/4 v1, 0x5

    const/4 v2, 0x0

    invoke-static {v1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 212
    new-instance v0, Ljava/util/concurrent/FutureTask;

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    invoke-direct {v1, p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;)V

    invoke-direct {v0, v1}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->task:Ljava/util/concurrent/FutureTask;

    .line 255
    const/4 v0, 0x6

    :try_start_1d
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$800()Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object v1

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->task:Ljava/util/concurrent/FutureTask;

    invoke-virtual {v1, v3}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_26
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_1d .. :try_end_26} :catch_3c
    .catch Ljava/lang/RuntimeException; {:try_start_1d .. :try_end_26} :catch_27

    .line 264
    :goto_26
    goto :goto_5d

    .line 260
    :catch_27
    move-exception v1

    .line 261
    invoke-virtual {p0, v2}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->failed(Z)V

    .line 262
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v2, "\u68c0\u7d22\u672a\u5b8c\u6210\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    invoke-static {v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    .line 263
    const/16 v1, 0xf

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    goto :goto_5d

    .line 256
    :catch_3c
    move-exception v1

    .line 257
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->failed(Z)V

    .line 258
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->retryAt:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :cond_50

    const-string v2, "\u8bf7\u6c42\u961f\u5217\u5fd9\uff0c\u7a0d\u540e\u81ea\u52a8\u91cd\u8bd5"

    goto :goto_52

    :cond_50
    const-string v2, "\u8bf7\u6c42\u961f\u5217\u5fd9\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    :goto_52
    invoke-static {v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    .line 259
    const/16 v1, 0x17

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    goto :goto_26

    .line 265
    :goto_5d
    return-void
.end method
