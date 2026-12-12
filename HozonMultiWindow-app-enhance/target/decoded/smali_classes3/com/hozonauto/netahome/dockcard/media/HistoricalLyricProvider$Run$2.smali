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

.field final synthetic val$number:I


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 226
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->val$attempt:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iput p3, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->val$number:I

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

    .line 226
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->call()Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/lang/Void;
    .registers 7

    .line 228
    nop

    .line 229
    nop

    .line 231
    const/4 v0, 0x0

    :try_start_3
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$900(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->cancellation:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->val$attempt:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget v5, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->val$number:I

    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->fetch(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Cancel;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;I)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    move-result-object v1
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_1b} :catch_29
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_1b} :catch_27

    .line 232
    :try_start_1b
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->val$attempt:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/4 v3, 0x7

    invoke-static {v3, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V
    :try_end_21
    .catch Ljava/io/IOException; {:try_start_1b .. :try_end_21} :catch_25
    .catch Ljava/lang/RuntimeException; {:try_start_1b .. :try_end_21} :catch_23

    .line 238
    move-object v2, v0

    goto :goto_3b

    .line 234
    :catch_23
    move-exception v2

    goto :goto_2b

    :catch_25
    move-exception v2

    goto :goto_2b

    :catch_27
    move-exception v2

    goto :goto_2a

    :catch_29
    move-exception v2

    :goto_2a
    move-object v1, v0

    .line 235
    :goto_2b
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->val$attempt:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/4 v4, 0x6

    invoke-static {v4, v3}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 236
    nop

    .line 237
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->failureReason(Ljava/lang/Exception;)I

    move-result v3

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->val$attempt:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 236
    invoke-static {v4, v3, v5}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 239
    :goto_3b
    nop

    .line 240
    nop

    .line 241
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    monitor-enter v3

    .line 242
    :try_start_40
    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-boolean v4, v4, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->cancelled:Z

    if-eqz v4, :cond_58

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    const-wide/16 v4, 0x0

    const/16 v2, 0x10

    invoke-virtual {v1, v2, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticDelivery(IJ)V

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->val$attempt:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v4, 0x16

    invoke-static {v4, v2, v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    monitor-exit v3

    return-object v0

    .line 243
    :cond_58
    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    new-instance v5, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;

    invoke-direct {v5, p0, v2, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;Ljava/lang/Exception;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;)V

    iput-object v5, v4, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->delivery:Ljava/lang/Runnable;

    .line 260
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$200(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Landroid/os/Handler;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->delivery:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 261
    monitor-exit v3

    .line 262
    return-object v0

    .line 261
    :catchall_72
    move-exception v0

    monitor-exit v3
    :try_end_74
    .catchall {:try_start_40 .. :try_end_74} :catchall_72

    throw v0
.end method
