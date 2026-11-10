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

.field final synthetic val$attempt:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 193
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->val$attempt:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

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

    .line 193
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->call()Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/lang/Void;
    .registers 7

    .line 195
    nop

    .line 196
    nop

    .line 198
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

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->val$attempt:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-virtual {v1, v2, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->fetch(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    move-result-object v1
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_19} :catch_27
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_19} :catch_25

    .line 199
    :try_start_19
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->val$attempt:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/4 v3, 0x7

    invoke-static {v3, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V
    :try_end_1f
    .catch Ljava/io/IOException; {:try_start_19 .. :try_end_1f} :catch_23
    .catch Ljava/lang/RuntimeException; {:try_start_19 .. :try_end_1f} :catch_21

    .line 205
    const/4 v2, 0x0

    goto :goto_3a

    .line 201
    :catch_21
    move-exception v2

    goto :goto_29

    :catch_23
    move-exception v2

    goto :goto_29

    :catch_25
    move-exception v2

    goto :goto_28

    :catch_27
    move-exception v2

    :goto_28
    move-object v1, v0

    .line 202
    :goto_29
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->val$attempt:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/4 v4, 0x6

    invoke-static {v4, v3}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 203
    nop

    .line 204
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->failureReason(Ljava/lang/Exception;)I

    move-result v2

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->val$attempt:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 203
    invoke-static {v4, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    const/4 v2, 0x1

    .line 206
    :goto_3a
    nop

    .line 207
    nop

    .line 208
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    monitor-enter v3

    .line 209
    :try_start_3f
    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-boolean v4, v4, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->cancelled:Z

    if-eqz v4, :cond_50

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->val$attempt:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v2, 0x16

    const/16 v4, 0x10

    invoke-static {v2, v4, v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    monitor-exit v3

    return-object v0

    .line 210
    :cond_50
    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    new-instance v5, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;

    invoke-direct {v5, p0, v2, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;ZLcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;)V

    iput-object v5, v4, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->delivery:Ljava/lang/Runnable;

    .line 226
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$200(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Landroid/os/Handler;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->delivery:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 227
    monitor-exit v3

    .line 228
    return-object v0

    .line 227
    :catchall_6a
    move-exception v0

    monitor-exit v3
    :try_end_6c
    .catchall {:try_start_3f .. :try_end_6c} :catchall_6a

    throw v0
.end method
