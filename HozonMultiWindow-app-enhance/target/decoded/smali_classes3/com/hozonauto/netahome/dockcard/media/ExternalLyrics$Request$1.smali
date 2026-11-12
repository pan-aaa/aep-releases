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

    .line 201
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

    .line 201
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->call()Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/lang/Void;
    .registers 8

    .line 203
    nop

    .line 204
    const/4 v0, 0x0

    :try_start_2
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;-><init>()V

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->cancellation:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v4, v4, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-virtual {v1, v2, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->fetch(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    move-result-object v1
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_17} :catch_1d
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_17} :catch_1b

    .line 205
    const/4 v2, 0x0

    move v3, v2

    move-object v2, v0

    goto :goto_28

    :catch_1b
    move-exception v1

    goto :goto_1e

    :catch_1d
    move-exception v1

    :goto_1e
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$600(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->failureReason(Ljava/lang/Exception;)I

    move-result v1

    move v3, v1

    move-object v1, v0

    .line 206
    :goto_28
    nop

    .line 207
    nop

    .line 208
    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    monitor-enter v4

    .line 209
    :try_start_2d
    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-boolean v5, v5, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->closed:Z

    if-eqz v5, :cond_35

    monitor-exit v4

    return-object v0

    .line 210
    :cond_35
    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;

    invoke-direct {v6, p0, v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;Ljava/lang/String;I)V

    iput-object v6, v5, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->delivery:Ljava/lang/Runnable;

    .line 238
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->access$200()Landroid/os/Handler;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->delivery:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 239
    monitor-exit v4

    .line 240
    return-object v0

    .line 239
    :catchall_4b
    move-exception v0

    monitor-exit v4
    :try_end_4d
    .catchall {:try_start_2d .. :try_end_4d} :catchall_4b

    throw v0
.end method
