.class Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;
.super Ljava/lang/Object;
.source "HistoricalLyricProvider.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->request()V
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
.field final synthetic this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;)V
    .registers 2

    .line 169
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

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

    .line 169
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->call()Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/lang/Void;
    .registers 7

    .line 171
    nop

    .line 172
    nop

    .line 174
    const/4 v0, 0x0

    :try_start_3
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$700(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->cancellation:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;

    invoke-virtual {v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->fetch(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    move-result-object v1
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_17} :catch_23
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_17} :catch_21

    .line 175
    const/4 v2, 0x7

    :try_start_18
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(I)V
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_1b} :catch_1f
    .catch Ljava/lang/RuntimeException; {:try_start_18 .. :try_end_1b} :catch_1d

    .line 179
    const/4 v2, 0x0

    goto :goto_2a

    .line 177
    :catch_1d
    move-exception v2

    goto :goto_25

    :catch_1f
    move-exception v2

    goto :goto_25

    :catch_21
    move-exception v1

    goto :goto_24

    :catch_23
    move-exception v1

    :goto_24
    move-object v1, v0

    .line 178
    :goto_25
    const/4 v2, 0x6

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(I)V

    const/4 v2, 0x1

    .line 180
    :goto_2a
    nop

    .line 181
    nop

    .line 182
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    monitor-enter v3

    .line 183
    :try_start_2f
    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-boolean v4, v4, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->cancelled:Z

    if-eqz v4, :cond_37

    monitor-exit v3

    return-object v0

    .line 184
    :cond_37
    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    new-instance v5, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;

    invoke-direct {v5, p0, v2, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;ZLcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;)V

    iput-object v5, v4, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->delivery:Ljava/lang/Runnable;

    .line 200
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$200(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Landroid/os/Handler;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->delivery:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 201
    monitor-exit v3

    .line 202
    return-object v0

    .line 201
    :catchall_51
    move-exception v0

    monitor-exit v3
    :try_end_53
    .catchall {:try_start_2f .. :try_end_53} :catchall_51

    throw v0
.end method
