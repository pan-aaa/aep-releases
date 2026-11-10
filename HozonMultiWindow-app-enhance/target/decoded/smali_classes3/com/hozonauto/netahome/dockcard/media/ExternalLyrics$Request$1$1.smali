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

.field final synthetic val$resultReason:I


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;Ljava/lang/String;I)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 209
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$answer:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$reason:Ljava/lang/String;

    iput p4, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$resultReason:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 210
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->delivery:Ljava/lang/Runnable;

    .line 211
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->live()Z

    move-result v0

    const/16 v1, 0xa

    const/16 v2, 0x16

    if-nez v0, :cond_1f

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v2, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return-void

    .line 212
    :cond_1f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-wide v5, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->deadline:J

    cmp-long v0, v3, v5

    const/4 v3, 0x6

    const/4 v4, 0x2

    if-ltz v0, :cond_4c

    .line 213
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iput v4, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->healthStatus:I

    .line 214
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v1, "\u68c0\u7d22\u8d85\u65f6\uff0c\u91cd\u65b0\u9009\u62e9\u53ef\u91cd\u8bd5"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    .line 215
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v3, v4, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return-void

    .line 217
    :cond_4c
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->refresh()V

    .line 218
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->live()Z

    move-result v0

    if-nez v0, :cond_69

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v2, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return-void

    .line 219
    :cond_69
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$answer:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    if-nez v0, :cond_9a

    .line 220
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iput v4, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->healthStatus:I

    .line 221
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$reason:Ljava/lang/String;

    if-nez v1, :cond_82

    const-string v1, "\u672a\u5339\u914d\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    goto :goto_84

    :cond_82
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$reason:Ljava/lang/String;

    :goto_84
    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    .line 222
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$resultReason:I

    if-nez v0, :cond_8e

    const/16 v0, 0xf

    goto :goto_90

    :cond_8e
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$resultReason:I

    :goto_90
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v3, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return-void

    .line 224
    :cond_9a
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->val$answer:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricsClient$Document;->lrc:Ljava/lang/String;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->parse(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    move-result-object v1

    iput-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    .line 225
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-nez v0, :cond_d1

    .line 226
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iput v4, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->healthStatus:I

    .line 227
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v1, "\u65e0\u6709\u6548\u65f6\u95f4\u8f74\u6b4c\u8bcd\uff0c\u663e\u793a\u5a92\u4f53\u4fe1\u606f"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    .line 228
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v1, 0x9

    const/16 v2, 0xe

    invoke-static {v1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return-void

    .line 230
    :cond_d1
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    const/4 v1, 0x3

    iput v1, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->healthStatus:I

    .line 231
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->binding:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Binding;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v1, "\u5df2\u5339\u914d\uff0c\u7b49\u5f85\u5361\u5185\u663e\u793a"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    .line 232
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/4 v1, 0x7

    const/4 v2, 0x1

    invoke-static {v1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics$Request;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/16 v1, 0x8

    invoke-static {v1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 233
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->refreshExternal()V

    .line 234
    return-void
.end method
