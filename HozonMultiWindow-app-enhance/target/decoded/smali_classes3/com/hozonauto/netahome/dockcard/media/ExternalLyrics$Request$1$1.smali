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

.field final synthetic val$resultReason:I


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;ZLjava/lang/String;I)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 337
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$answer:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    iput-boolean p3, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$recoverable:Z

    iput-object p4, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$reason:Ljava/lang/String;

    iput p5, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$resultReason:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 18

    .line 338
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    const/4 v2, 0x0

    iput-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->delivery:Ljava/lang/Runnable;

    .line 339
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->live()Z

    move-result v1

    const/16 v2, 0xa

    const/16 v3, 0x16

    if-nez v1, :cond_21

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v3, v2, v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return-void

    .line 340
    :cond_21
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-wide v6, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->deadline:J

    cmp-long v1, v4, v6

    const/4 v4, 0x6

    const/4 v5, 0x2

    const-wide/16 v6, 0x0

    const/4 v8, 0x1

    if-ltz v1, :cond_69

    .line 341
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$answer:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    if-nez v2, :cond_42

    iget-boolean v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$recoverable:Z

    if-eqz v2, :cond_41

    goto :goto_42

    :cond_41
    const/4 v8, 0x0

    :cond_42
    :goto_42
    invoke-virtual {v1, v8}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->failed(Z)V

    .line 342
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-wide v2, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->retryAt:J

    cmp-long v2, v2, v6

    if-lez v2, :cond_5a

    const-string v2, "\u68c0\u7d22\u8d85\u65f6\uff0c\u7a0d\u540e\u81ea\u52a8\u91cd\u8bd5"

    goto :goto_5c

    :cond_5a
    const-string v2, "\u68c0\u7d22\u8d85\u65f6\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    :goto_5c
    invoke-static {v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    .line 343
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v4, v5, v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return-void

    .line 345
    :cond_69
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refresh()V

    .line 346
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->live()Z

    move-result v1

    if-nez v1, :cond_86

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v3, v2, v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return-void

    .line 347
    :cond_86
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$answer:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    if-nez v1, :cond_c7

    .line 348
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-boolean v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$recoverable:Z

    invoke-virtual {v1, v2}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->failed(Z)V

    .line 349
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-wide v2, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->retryAt:J

    cmp-long v2, v2, v6

    if-lez v2, :cond_a8

    const-string v2, "\u68c0\u7d22\u6682\u65f6\u4e0d\u53ef\u7528\uff0c\u7a0d\u540e\u81ea\u52a8\u91cd\u8bd5"

    goto :goto_b1

    :cond_a8
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$reason:Ljava/lang/String;

    if-nez v2, :cond_af

    const-string v2, "\u672a\u5339\u914d\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    goto :goto_b1

    :cond_af
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$reason:Ljava/lang/String;

    :goto_b1
    invoke-static {v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    .line 350
    iget v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$resultReason:I

    if-nez v1, :cond_bb

    const/16 v1, 0xf

    goto :goto_bd

    :cond_bb
    iget v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$resultReason:I

    :goto_bd
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v4, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return-void

    .line 352
    :cond_c7
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$answer:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;->lrc:Ljava/lang/String;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->parse(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    move-result-object v2

    iput-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    .line 353
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-nez v1, :cond_fe

    .line 354
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iput v5, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->healthStatus:I

    .line 355
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v2, "\u65e0\u6709\u6548\u65f6\u95f4\u8f74\u6b4c\u8bcd\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    invoke-static {v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    .line 356
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v2, 0x9

    const/16 v3, 0xe

    invoke-static {v2, v3, v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return-void

    .line 358
    :cond_fe
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    iget-object v4, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v4, v4, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v5, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v5, v5, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v5, v5, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-object v6, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v6, v6, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v6, v6, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget-object v6, v6, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v7, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v7, v7, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v7, v7, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-direct/range {v2 .. v7}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;-><init>(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    iput-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    .line 359
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->frame:Lcom/hozonauto/netahome/dockcard/media/LyricFrame;

    const/4 v15, -0x1

    const/16 v16, 0x0

    const/16 v10, 0x34

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    invoke-virtual/range {v9 .. v16}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->event(IIIJIZ)V

    .line 360
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    const/4 v2, 0x3

    iput v2, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->healthStatus:I

    .line 361
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v2, "\u5df2\u5339\u914d\uff0c\u7b49\u5f85\u5361\u5185\u663e\u793a"

    invoke-static {v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    .line 362
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/4 v2, 0x7

    invoke-static {v2, v8, v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v2, 0x8

    invoke-static {v2, v8, v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 363
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->refreshExternal()V

    .line 364
    return-void
.end method
