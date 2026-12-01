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

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 18

    .line 53
    const-class v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;

    monitor-enter v1

    :try_start_3
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$600()Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$602(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;)Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;

    monitor-exit v1
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_bc

    .line 54
    if-nez v0, :cond_f

    return-void

    .line 55
    :cond_f
    iget-wide v3, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->revision:J

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$300()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    cmp-long v1, v3, v5

    const/4 v3, 0x2

    if-nez v1, :cond_b6

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->selection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v1

    if-eqz v1, :cond_b6

    .line 56
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->permitsAnonymousOem()Z

    move-result v1

    if-eqz v1, :cond_b6

    .line 57
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-wide v6, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->receivedMs:J

    sub-long/2addr v4, v6

    const-wide/16 v6, 0x1388

    cmp-long v1, v4, v6

    if-lez v1, :cond_3b

    goto/16 :goto_b6

    .line 61
    :cond_3b
    :try_start_3b
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$000()Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    move-result-object v1

    const/4 v4, -0x1

    if-nez v1, :cond_5d

    .line 62
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->identity:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-nez v1, :cond_5c

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-nez v1, :cond_4b

    goto :goto_4d

    :cond_4b
    iget v4, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->index:I

    .line 63
    :goto_4d
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-nez v1, :cond_52

    :goto_51
    goto :goto_59

    :cond_52
    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v2

    goto :goto_51

    .line 62
    :goto_59
    invoke-static {v4, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->deliverNative(ILjava/util/List;)V

    .line 64
    :cond_5c
    return-void

    .line 66
    :cond_5d
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$700()V

    .line 67
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->identity:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eqz v1, :cond_a7

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->identity:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$100()Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v5

    if-eq v1, v5, :cond_6d

    goto :goto_a7

    .line 70
    :cond_6d
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    iget v3, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->index:I

    invoke-static {v1, v3}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$800(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;I)V

    .line 71
    iget-wide v6, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->revision:J

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$100()Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v8

    iget v9, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->index:I

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$900()J

    move-result-wide v12

    iget-wide v14, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->receivedMs:J

    const/16 v16, 0x0

    const/4 v5, 0x5

    const-wide/16 v10, -0x1

    invoke-static/range {v5 .. v16}, Lcom/hozonauto/netahome/dockcard/media/AnonymousOemDiagnostics;->record(IJLcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;IJJJZ)V

    .line 72
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/4 v3, 0x1

    invoke-static {v3, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 73
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-nez v1, :cond_95

    goto :goto_97

    :cond_95
    iget v4, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->index:I

    .line 74
    :goto_97
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-nez v1, :cond_9c

    :goto_9b
    goto :goto_a3

    :cond_9c
    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v2

    goto :goto_9b

    .line 73
    :goto_a3
    invoke-static {v4, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->deliverNative(ILjava/util/List;)V

    .line 77
    goto :goto_b5

    .line 68
    :cond_a7
    :goto_a7
    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v3, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V
    :try_end_ac
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_3b .. :try_end_ac} :catch_af
    .catch Ljava/lang/RuntimeException; {:try_start_3b .. :try_end_ac} :catch_ad

    return-void

    .line 75
    :catch_ad
    move-exception v0

    goto :goto_b0

    :catch_af
    move-exception v0

    .line 76
    :goto_b0
    const-string v1, "native_delivery"

    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 78
    :goto_b5
    return-void

    .line 58
    :cond_b6
    :goto_b6
    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v3, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return-void

    .line 53
    :catchall_bc
    move-exception v0

    :try_start_bd
    monitor-exit v1
    :try_end_be
    .catchall {:try_start_bd .. :try_end_be} :catchall_bc

    throw v0
.end method
