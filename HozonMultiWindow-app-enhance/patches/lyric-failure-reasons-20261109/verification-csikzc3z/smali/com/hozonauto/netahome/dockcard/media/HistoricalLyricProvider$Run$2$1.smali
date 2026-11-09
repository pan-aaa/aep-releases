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

.field final synthetic val$failure:Z

.field final synthetic val$result:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;ZLcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 189
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iput-boolean p2, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->val$failure:Z

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->val$result:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 191
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$200(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->requestTimeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 192
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->delivery:Ljava/lang/Runnable;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    const/4 v2, 0x0

    iput-boolean v2, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->busy:Z

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iput-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->task:Ljava/util/concurrent/FutureTask;

    .line 194
    :try_start_27
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->live()Z

    move-result v0

    if-nez v0, :cond_44

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->val$attempt:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v1, 0x16

    const/16 v2, 0xa

    invoke-static {v1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->close()V

    return-void

    .line 195
    :cond_44
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-wide v3, v3, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->requestExpires:J

    cmp-long v0, v0, v3

    if-ltz v0, :cond_63

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$000(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->close()V

    return-void

    .line 196
    :cond_63
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->val$failure:Z

    if-nez v0, :cond_c6

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->val$result:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    if-nez v0, :cond_6c

    goto :goto_c6

    .line 198
    :cond_6c
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->observe()Z

    move-result v0

    if-eqz v0, :cond_be

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->val$result:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;->lrc:Ljava/lang/String;

    const/4 v3, 0x1

    invoke-virtual {v0, v3, v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->send(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_be

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->live()Z

    move-result v0

    if-nez v0, :cond_90

    goto :goto_be

    .line 199
    :cond_90
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->key:Ljava/lang/String;

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->val$result:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    iget-object v4, v4, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;->lrc:Ljava/lang/String;

    invoke-static {v0, v1, v4}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$800(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$902(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;I)I

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    const-wide/16 v1, 0x0

    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$602(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;J)J

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iput-boolean v3, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->documentSent:Z

    .line 202
    goto :goto_dd

    .line 198
    :cond_be
    :goto_be
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->close()V

    return-void

    .line 196
    :cond_c6
    :goto_c6
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->this$0:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;->access$000(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider;)V
    :try_end_cf
    .catch Ljava/lang/RuntimeException; {:try_start_27 .. :try_end_cf} :catch_d0

    return-void

    .line 200
    :catch_d0
    move-exception v0

    .line 201
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2$1;->this$2:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run$2;->this$1:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Run;->close()V

    const-string v1, "historical_delivery"

    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 203
    :goto_dd
    return-void
.end method
