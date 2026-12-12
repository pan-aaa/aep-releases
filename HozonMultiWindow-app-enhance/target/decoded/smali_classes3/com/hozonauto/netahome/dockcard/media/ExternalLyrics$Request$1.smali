.class Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;
.super Ljava/lang/Object;
.source "ExternalLyrics.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;)V
    .registers 2

    .line 386
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 386
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->call()Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/lang/Void;
    .registers 26

    .line 388
    move-object/from16 v1, p0

    .line 389
    const/4 v8, 0x0

    :try_start_3
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;-><init>()V

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->cancellation:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v4, v4, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget v5, v5, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->attempt:I

    invoke-virtual {v0, v2, v3, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->fetch(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;I)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    move-result-object v0
    :try_end_1c
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_1c} :catch_27
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_1c} :catch_25

    .line 390
    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    move v7, v2

    move-wide v4, v3

    move-object v6, v8

    move-object v2, v0

    move v3, v7

    goto :goto_3d

    :catch_25
    move-exception v0

    goto :goto_28

    :catch_27
    move-exception v0

    :goto_28
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$600(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->failureReason(Ljava/lang/Exception;)I

    move-result v3

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$700(Ljava/lang/Exception;)Z

    move-result v4

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->retryNotBefore(Ljava/lang/Exception;)J

    move-result-wide v5

    move v7, v3

    move v3, v4

    move-wide v4, v5

    move-object v6, v2

    move-object v2, v8

    .line 391
    :goto_3d
    nop

    .line 392
    nop

    .line 393
    nop

    .line 394
    nop

    .line 395
    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    monitor-enter v9

    .line 396
    :try_start_44
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-boolean v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->closed:Z

    if-eqz v0, :cond_6d

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v10, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v11, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->generation:J

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget v13, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->attempt:I

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget v14, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->provider:I

    const-wide/16 v21, 0x0

    const-wide/16 v23, 0x0

    const/16 v15, 0x8

    const/16 v16, 0x10

    const-wide/16 v17, 0x0

    const-wide/16 v19, 0x0

    invoke-static/range {v10 .. v24}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->lyrics(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JIIIIJJJJ)V

    monitor-exit v9

    return-object v8

    .line 397
    :cond_6d
    iget-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;

    invoke-direct/range {v0 .. v7}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;ZJLjava/lang/String;I)V

    iput-object v0, v10, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->delivery:Ljava/lang/Runnable;

    .line 429
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$200()Landroid/os/Handler;

    move-result-object v0

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->delivery:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 430
    monitor-exit v9

    .line 431
    return-object v8

    .line 430
    :catchall_83
    move-exception v0

    monitor-exit v9
    :try_end_85
    .catchall {:try_start_44 .. :try_end_85} :catchall_83

    throw v0
.end method
