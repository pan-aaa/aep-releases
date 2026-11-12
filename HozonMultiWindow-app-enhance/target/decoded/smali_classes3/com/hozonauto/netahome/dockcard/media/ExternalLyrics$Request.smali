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

    .line 193
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 183
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->cancellation:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;

    .line 185
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/16 v2, 0x4650

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->deadline:J

    .line 192
    const/4 v0, 0x1

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->healthStatus:I

    .line 194
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->request(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 195
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->healthChanged()V

    .line 196
    return-void
.end method


# virtual methods
.method declared-synchronized close()V
    .registers 4

    monitor-enter p0

    .line 251
    :try_start_1
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->retire(J)V

    .line 252
    :cond_c
    const/4 v0, 0x4

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->healthStatus:I

    .line 253
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->closed:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->cancellation:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;->cancel()V

    .line 254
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

    .line 255
    :cond_30
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$700()Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->purge()V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v1, 0x17

    const/16 v2, 0x10

    invoke-static {v1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V
    :try_end_40
    .catchall {:try_start_1 .. :try_end_40} :catchall_42

    .line 256
    monitor-exit p0

    return-void

    .line 250
    :catchall_42
    move-exception v0

    :try_start_43
    monitor-exit p0
    :try_end_44
    .catchall {:try_start_43 .. :try_end_44} :catchall_42

    throw v0
.end method

.method live()Z
    .registers 2

    .line 197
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
    .registers 4

    .line 199
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v1, "\u68c0\u7d22\u4e2d\uff08\u7ecf\u9a8c\u5339\u914d\uff09"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    .line 200
    const/4 v0, 0x0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/4 v2, 0x5

    invoke-static {v2, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 201
    new-instance v0, Ljava/util/concurrent/FutureTask;

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    invoke-direct {v1, p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;)V

    invoke-direct {v0, v1}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->task:Ljava/util/concurrent/FutureTask;

    .line 243
    :try_start_1c
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$700()Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->task:Ljava/util/concurrent/FutureTask;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_25
    .catch Ljava/lang/RuntimeException; {:try_start_1c .. :try_end_25} :catch_26

    .line 248
    goto :goto_3b

    .line 244
    :catch_26
    move-exception v0

    .line 245
    const/4 v0, 0x2

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->healthStatus:I

    .line 246
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v1, "\u8bf7\u6c42\u961f\u5217\u5fd9\uff0c\u91cd\u65b0\u9009\u62e9\u53ef\u91cd\u8bd5"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    .line 247
    const/16 v0, 0x17

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/4 v2, 0x6

    invoke-static {v2, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 249
    :goto_3b
    return-void
.end method
