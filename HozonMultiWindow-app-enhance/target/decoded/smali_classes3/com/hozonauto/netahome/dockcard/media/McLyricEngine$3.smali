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
    .catchall {:try_start_3 .. :try_end_c} :catchall_9f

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

    if-nez v0, :cond_9b

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->selection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_9b

    .line 52
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->permitsAnonymousOem()Z

    move-result v0

    if-eqz v0, :cond_9b

    .line 53
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-wide v6, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->receivedMs:J

    sub-long/2addr v4, v6

    const-wide/16 v6, 0x1388

    cmp-long v0, v4, v6

    if-lez v0, :cond_3a

    goto :goto_9b

    .line 57
    :cond_3a
    :try_start_3a
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$000()Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    move-result-object v0

    const/4 v4, -0x1

    if-nez v0, :cond_5c

    .line 58
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->identity:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-nez v0, :cond_5b

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-nez v0, :cond_4a

    goto :goto_4c

    :cond_4a
    iget v4, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->index:I

    .line 59
    :goto_4c
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-nez v0, :cond_51

    :goto_50
    goto :goto_58

    :cond_51
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v2

    goto :goto_50

    .line 58
    :goto_58
    invoke-static {v4, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->deliverNative(ILjava/util/List;)V

    .line 60
    :cond_5b
    return-void

    .line 62
    :cond_5c
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$700()V

    .line 63
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->identity:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-eqz v0, :cond_8e

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->identity:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$100()Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v5

    if-eq v0, v5, :cond_6c

    goto :goto_8e

    .line 66
    :cond_6c
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    iget v3, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->index:I

    invoke-static {v0, v3}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$800(Lcom/hozonauto/netahome/dockcard/media/LyricDocument;I)V

    .line 67
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(I)V

    .line 68
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-nez v0, :cond_7c

    goto :goto_7e

    :cond_7c
    iget v4, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->index:I

    .line 69
    :goto_7e
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    if-nez v0, :cond_83

    :goto_82
    goto :goto_8a

    :cond_83
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines()Ljava/util/List;

    move-result-object v2

    goto :goto_82

    .line 68
    :goto_8a
    invoke-static {v4, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->deliverNative(ILjava/util/List;)V

    .line 72
    goto :goto_9a

    .line 64
    :cond_8e
    :goto_8e
    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(I)V
    :try_end_91
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_3a .. :try_end_91} :catch_94
    .catch Ljava/lang/RuntimeException; {:try_start_3a .. :try_end_91} :catch_92

    return-void

    .line 70
    :catch_92
    move-exception v0

    goto :goto_95

    :catch_94
    move-exception v0

    .line 71
    :goto_95
    const-string v1, "native_delivery"

    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 73
    :goto_9a
    return-void

    .line 54
    :cond_9b
    :goto_9b
    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnostics;->record(I)V

    return-void

    .line 49
    :catchall_9f
    move-exception v1

    :try_start_a0
    monitor-exit v0
    :try_end_a1
    .catchall {:try_start_a0 .. :try_end_a1} :catchall_9f

    throw v1
.end method
