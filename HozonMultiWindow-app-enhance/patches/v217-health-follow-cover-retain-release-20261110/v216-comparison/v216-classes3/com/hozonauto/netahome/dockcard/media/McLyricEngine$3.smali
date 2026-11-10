.class Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$3;
.super Ljava/lang/Object;
.source "McLyricEngine.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .line 49
    const-class v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;

    monitor-enter v0

    :try_start_3
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$600()Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$602(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;)Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a6

    .line 50
    if-nez v1, :cond_f

    return-void

    .line 51
    :cond_f
    iget-wide v3, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->revision:J

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$300()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    cmp-long v0, v3, v5

    const/4 v3, 0x2

    if-nez v0, :cond_a0

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->selection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_a0

    .line 52
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->permitsAnonymousOem()Z

    move-result v0

    if-eqz v0, :cond_a0

    .line 53
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-wide v6, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->receivedMs:J

    sub-long/2addr v4, v6

    const-wide/16 v6, 0x1388

    cmp-long v0, v4, v6

    if-lez v0, :cond_3b

    goto/16 :goto_a0

    .line 57
    :cond_3b
    :try_start_3b
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$000()Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    move-result-object v0

    const/4 v4, -0x1

    if-nez v0, :cond_5d

    .line 58
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->identity:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-nez v0, :cond_5c

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-nez v0, :cond_4b

    goto :goto_4d

    :cond_4b
    iget v4, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->index:I

    .line 59
    :goto_4d
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-nez v0, :cond_52

    :goto_51
    goto :goto_59

    :cond_52
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v2

    goto :goto_51

    .line 58
    :goto_59
    invoke-static {v4, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->deliverNative(ILjava/util/List;)V

    .line 60
    :cond_5c
    return-void

    .line 62
    :cond_5d
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$700()V

    .line 63
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->identity:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eqz v0, :cond_91

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->identity:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$100()Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v5

    if-eq v0, v5, :cond_6d

    goto :goto_91

    .line 66
    :cond_6d
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    iget v3, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->index:I

    invoke-static {v0, v3}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$800(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;I)V

    .line 67
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/4 v3, 0x1

    invoke-static {v3, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 68
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-nez v0, :cond_7f

    goto :goto_81

    :cond_7f
    iget v4, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->index:I

    .line 69
    :goto_81
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-nez v0, :cond_86

    :goto_85
    goto :goto_8d

    :cond_86
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v2

    goto :goto_85

    .line 68
    :goto_8d
    invoke-static {v4, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->deliverNative(ILjava/util/List;)V

    .line 72
    goto :goto_9f

    .line 64
    :cond_91
    :goto_91
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v3, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V
    :try_end_96
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_3b .. :try_end_96} :catch_99
    .catch Ljava/lang/RuntimeException; {:try_start_3b .. :try_end_96} :catch_97

    return-void

    .line 70
    :catch_97
    move-exception v0

    goto :goto_9a

    :catch_99
    move-exception v0

    .line 71
    :goto_9a
    const-string v1, "native_delivery"

    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 73
    :goto_9f
    return-void

    .line 54
    :cond_a0
    :goto_a0
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v3, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return-void

    .line 49
    :catchall_a6
    move-exception v1

    :try_start_a7
    monitor-exit v0
    :try_end_a8
    .catchall {:try_start_a7 .. :try_end_a8} :catchall_a6

    throw v1
.end method
