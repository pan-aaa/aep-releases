.class Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;
.super Ljava/lang/Object;
.source "ExternalLyrics.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->call()Ljava/lang/Void;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

.field final synthetic val$answer:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

.field final synthetic val$reason:Ljava/lang/String;

.field final synthetic val$recoverable:Z

.field final synthetic val$recoveryAt:J

.field final synthetic val$resultReason:I


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;ZJLjava/lang/String;I)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 397
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$answer:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    iput-boolean p3, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$recoverable:Z

    iput-wide p4, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$recoveryAt:J

    iput-object p6, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$reason:Ljava/lang/String;

    iput p7, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$resultReason:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 19

    .line 398
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    const/4 v2, 0x0

    iput-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->delivery:Ljava/lang/Runnable;

    .line 399
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->live()Z

    move-result v1

    const/16 v2, 0xa

    const/16 v3, 0x16

    if-nez v1, :cond_4a

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v3, v2, v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->generation:J

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget v5, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->attempt:I

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->provider:I

    const-wide/16 v13, 0x0

    const-wide/16 v15, 0x0

    const/16 v7, 0x8

    const/16 v8, 0xa

    const-wide/16 v9, 0x0

    const-wide/16 v11, 0x0

    invoke-static/range {v2 .. v16}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->lyrics(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JIIIIJJJJ)V

    return-void

    .line 400
    :cond_4a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-wide v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->deadline:J

    cmp-long v1, v4, v6

    const/4 v4, 0x6

    const/4 v5, 0x2

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    const/4 v9, 0x1

    if-ltz v1, :cond_94

    .line 401
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$answer:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    if-nez v2, :cond_6a

    iget-boolean v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$recoverable:Z

    if-eqz v2, :cond_6b

    :cond_6a
    move v6, v9

    :cond_6b
    iget-wide v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$recoveryAt:J

    invoke-virtual {v1, v6, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->failed(ZJ)V

    .line 402
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-wide v2, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->retryAt:J

    cmp-long v2, v2, v7

    if-lez v2, :cond_85

    const-string v2, "\u68c0\u7d22\u8d85\u65f6\uff0c\u7a0d\u540e\u81ea\u52a8\u91cd\u8bd5"

    goto :goto_87

    :cond_85
    const-string v2, "\u68c0\u7d22\u8d85\u65f6\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    :goto_87
    invoke-static {v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    .line 403
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v4, v5, v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return-void

    .line 405
    :cond_94
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refresh()V

    .line 406
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->live()Z

    move-result v1

    if-nez v1, :cond_da

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v3, v2, v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->generation:J

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget v5, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->attempt:I

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->provider:I

    const-wide/16 v13, 0x0

    const-wide/16 v15, 0x0

    const/16 v7, 0x8

    const/16 v8, 0xa

    const-wide/16 v9, 0x1

    const-wide/16 v11, 0x0

    invoke-static/range {v2 .. v16}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->lyrics(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JIIIIJJJJ)V

    return-void

    .line 407
    :cond_da
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$answer:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    if-nez v1, :cond_11d

    .line 408
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-boolean v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$recoverable:Z

    iget-wide v5, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$recoveryAt:J

    invoke-virtual {v1, v2, v5, v6}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->failed(ZJ)V

    .line 409
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-wide v2, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->retryAt:J

    cmp-long v2, v2, v7

    if-lez v2, :cond_fe

    const-string v2, "\u68c0\u7d22\u6682\u65f6\u4e0d\u53ef\u7528\uff0c\u7a0d\u540e\u81ea\u52a8\u91cd\u8bd5"

    goto :goto_107

    :cond_fe
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$reason:Ljava/lang/String;

    if-nez v2, :cond_105

    const-string v2, "\u672a\u5339\u914d\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    goto :goto_107

    :cond_105
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$reason:Ljava/lang/String;

    :goto_107
    invoke-static {v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    .line 410
    iget v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$resultReason:I

    if-nez v1, :cond_111

    const/16 v1, 0xf

    goto :goto_113

    :cond_111
    iget v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$resultReason:I

    :goto_113
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v4, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return-void

    .line 412
    :cond_11d
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$answer:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;->lrc:Ljava/lang/String;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->parseHistorical(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    move-result-object v2

    iput-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    .line 413
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-nez v1, :cond_154

    .line 414
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iput v5, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->healthStatus:I

    .line 415
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v2, "\u65e0\u53ef\u7528\u6b4c\u8bcd\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    invoke-static {v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    .line 416
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v2, 0x9

    const/16 v3, 0xe

    invoke-static {v2, v3, v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return-void

    .line 418
    :cond_154
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    new-instance v10, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v11, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v12, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v13, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget-object v14, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v15, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-direct/range {v10 .. v15}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;-><init>(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    iput-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    .line 419
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$answer:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    iget v2, v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;->provider:I

    iput v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->provider:I

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    if-eqz v1, :cond_19d

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget v2, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->provider:I

    iput v2, v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->lyricProvider:I

    .line 420
    :cond_19d
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    iput-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retainedDocument:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget v2, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->provider:I

    iput v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retainedProvider:I

    .line 421
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    const/16 v16, -0x1

    const/16 v17, 0x0

    const/16 v11, 0x34

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    invoke-virtual/range {v10 .. v17}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->event(IIIJIZ)V

    .line 422
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    const/4 v2, 0x3

    iput v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->healthStatus:I

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iput v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->retriesForSong:I

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iput-wide v7, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->retryAt:J

    .line 423
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->plain()Z

    move-result v2

    if-eqz v2, :cond_1f8

    .line 424
    const-string v2, "\u6587\u5b57\u6b4c\u8bcd\u5df2\u5339\u914d\uff0c\u6682\u65e0\u6cd5\u540c\u6b65"

    goto :goto_1fa

    :cond_1f8
    const-string v2, "\u5df2\u5339\u914d\uff0c\u7b49\u5f85\u5361\u5185\u663e\u793a"

    .line 423
    :goto_1fa
    invoke-static {v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    .line 425
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/4 v2, 0x7

    invoke-static {v2, v9, v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v2, 0x8

    invoke-static {v2, v9, v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 426
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v3, v1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->generation:J

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget v5, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->attempt:I

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->provider:I

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->serial()J

    move-result-wide v9

    const-wide/16 v13, 0x0

    const-wide/16 v15, 0x0

    const/16 v7, 0x8

    const/4 v8, 0x1

    const-wide/16 v11, 0x1

    invoke-static/range {v2 .. v16}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->lyrics(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JIIIIJJJJ)V

    .line 427
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->refreshExternal()V

    .line 428
    return-void
.end method
