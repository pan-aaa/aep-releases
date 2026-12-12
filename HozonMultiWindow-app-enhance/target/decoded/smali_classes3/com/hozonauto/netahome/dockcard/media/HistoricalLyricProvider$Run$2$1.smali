.class Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;
.super Ljava/lang/Object;
.source "HistoricalLyricProvider.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->call()Ljava/lang/Void;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

.field final synthetic val$failure:Ljava/lang/Exception;

.field final synthetic val$result:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;Ljava/lang/Exception;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 243
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->val$failure:Ljava/lang/Exception;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->val$result:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 18

    .line 245
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$200(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Landroid/os/Handler;

    move-result-object v0

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->requestTimeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 246
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    const/4 v2, 0x0

    iput-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->delivery:Ljava/lang/Runnable;

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    const/4 v3, 0x0

    iput-boolean v3, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->busy:Z

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iput-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->task:Ljava/util/concurrent/FutureTask;

    .line 248
    :try_start_29
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->live()Z

    move-result v0

    const-wide/16 v2, 0x0

    if-nez v0, :cond_4f

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    const/16 v4, 0xa

    invoke-virtual {v0, v4, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticDelivery(IJ)V

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->val$attempt:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v2, 0x16

    invoke-static {v2, v4, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->close()V

    return-void

    .line 249
    :cond_4f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-wide v6, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->requestExpires:J

    cmp-long v0, v4, v6

    if-ltz v0, :cond_7c

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    const/4 v4, 0x2

    invoke-virtual {v0, v4, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticDelivery(IJ)V

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->val$failure:Ljava/lang/Exception;

    invoke-static {v0, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$000(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;Ljava/lang/Exception;)V

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->close()V

    return-void

    .line 250
    :cond_7c
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->val$failure:Ljava/lang/Exception;

    if-nez v0, :cond_108

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->val$result:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    if-nez v0, :cond_86

    goto/16 :goto_108

    .line 252
    :cond_86
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->observe()Z

    move-result v0

    if-eqz v0, :cond_100

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->val$result:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;->lrc:Ljava/lang/String;

    const/4 v3, 0x1

    invoke-virtual {v0, v3, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->send(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_100

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->live()Z

    move-result v0

    if-nez v0, :cond_aa

    goto :goto_100

    .line 253
    :cond_aa
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->key:Ljava/lang/String;

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->val$result:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    iget-object v4, v4, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;->lrc:Ljava/lang/String;

    invoke-static {v0, v2, v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$1000(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$700(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;)V

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iput-boolean v3, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->documentSent:Z

    .line 254
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->val$attempt:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v3, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->generation:J

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget v5, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->val$number:I

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->val$result:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    iget v6, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;->provider:I

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$600(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Ljava/util/LinkedHashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->size()I

    move-result v0

    int-to-long v11, v0

    const-wide/16 v13, 0x0

    const-wide/16 v15, 0x0

    const/16 v7, 0x8

    const/4 v8, 0x1

    const-wide/16 v9, 0x1

    invoke-static/range {v2 .. v16}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->lyrics(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JIIIIJJJJ)V

    .line 257
    goto :goto_139

    .line 252
    :cond_100
    :goto_100
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->close()V

    return-void

    .line 250
    :cond_108
    :goto_108
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->val$failure:Ljava/lang/Exception;

    if-nez v4, :cond_113

    const/16 v4, 0xf

    goto :goto_119

    :cond_113
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->val$failure:Ljava/lang/Exception;

    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient;->failureReason(Ljava/lang/Exception;)I

    move-result v4

    :goto_119
    invoke-virtual {v0, v4, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->diagnosticDelivery(IJ)V

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->val$failure:Ljava/lang/Exception;

    invoke-static {v0, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$000(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;Ljava/lang/Exception;)V
    :try_end_12b
    .catch Ljava/lang/RuntimeException; {:try_start_29 .. :try_end_12b} :catch_12c

    return-void

    .line 255
    :catch_12c
    move-exception v0

    .line 256
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->close()V

    const-string v2, "historical_delivery"

    invoke-static {v2, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 258
    :goto_139
    return-void
.end method
