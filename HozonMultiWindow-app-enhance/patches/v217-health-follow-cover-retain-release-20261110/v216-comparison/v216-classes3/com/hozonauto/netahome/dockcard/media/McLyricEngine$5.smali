.class Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$5;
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

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .line 81
    const-class v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;

    monitor-enter v0

    :try_start_3
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$900()Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$902(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;)Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_89

    .line 82
    if-eqz v1, :cond_88

    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->revision:J

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$300()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-nez v0, :cond_88

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->selection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 83
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_88

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->permitsAnonymousOem()Z

    move-result v0

    if-nez v0, :cond_2b

    goto :goto_88

    .line 84
    :cond_2b
    :try_start_2b
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$000()Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    move-result-object v0

    if-eqz v0, :cond_34

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$700()V
    :try_end_34
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_2b .. :try_end_34} :catch_7c
    .catch Ljava/lang/RuntimeException; {:try_start_2b .. :try_end_34} :catch_7a

    .line 87
    :cond_34
    nop

    .line 88
    if-eqz v1, :cond_79

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->identity:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$100()Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v2

    if-ne v0, v2, :cond_79

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$100()Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v0

    if-eqz v0, :cond_79

    iget v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->source:I

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$100()Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v2

    iget v2, v2, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-ne v0, v2, :cond_79

    .line 89
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$1002(Z)Z

    .line 90
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v4, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->receivedMs:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x0

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    .line 91
    iget-wide v6, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->positionMs:J

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->playing:Z

    if-eqz v0, :cond_67

    move-wide v4, v2

    :cond_67
    add-long/2addr v6, v4

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->playing:Z

    invoke-static {v6, v7, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$1100(JZ)V

    .line 92
    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->receivedMs:J

    iget-wide v4, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->positionMs:J

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->playing:Z

    invoke-static {v2, v3, v4, v5, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$1200(JJZ)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    .line 94
    :cond_79
    return-void

    .line 85
    :catch_7a
    move-exception v0

    goto :goto_7d

    :catch_7c
    move-exception v0

    .line 86
    :goto_7d
    const/16 v1, 0x9

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$500(I)V

    const-string v1, "playback_track"

    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    .line 83
    :cond_88
    :goto_88
    return-void

    .line 81
    :catchall_89
    move-exception v1

    :try_start_8a
    monitor-exit v0
    :try_end_8b
    .catchall {:try_start_8a .. :try_end_8b} :catchall_89

    throw v1
.end method
