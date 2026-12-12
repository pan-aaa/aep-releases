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

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 15

    .line 86
    const-class v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;

    monitor-enter v0

    :try_start_3
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$1000()Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$1002(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;)Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_fd

    .line 87
    if-eqz v1, :cond_fc

    iget-wide v3, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->revision:J

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$300()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-nez v0, :cond_fc

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->selection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 88
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_fc

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->permitsAnonymousOem()Z

    move-result v0

    if-nez v0, :cond_2c

    goto/16 :goto_fc

    .line 89
    :cond_2c
    :try_start_2c
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$000()Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    move-result-object v0

    if-eqz v0, :cond_35

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$700()V
    :try_end_35
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_2c .. :try_end_35} :catch_f0
    .catch Ljava/lang/RuntimeException; {:try_start_2c .. :try_end_35} :catch_ee

    .line 92
    :cond_35
    nop

    .line 93
    if-eqz v1, :cond_ed

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->identity:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$100()Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v3

    if-ne v0, v3, :cond_ed

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$100()Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v0

    if-eqz v0, :cond_ed

    iget v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->source:I

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$100()Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v3

    iget v3, v3, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-ne v0, v3, :cond_ed

    .line 94
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iget-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->receivedMs:J

    sub-long/2addr v3, v5

    .line 95
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$1100()Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;

    move-result-object v0

    .line 97
    iget-boolean v5, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->playing:Z

    const-wide/16 v6, 0x1388

    const-wide/16 v8, 0x0

    if-nez v5, :cond_74

    cmp-long v5, v3, v8

    if-ltz v5, :cond_6b

    cmp-long v5, v3, v6

    if-lez v5, :cond_74

    :cond_6b
    iget-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->positionMs:J

    .line 98
    invoke-static {v10, v11}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$1200(J)Z

    move-result v5

    if-eqz v5, :cond_74

    return-void

    .line 99
    :cond_74
    const/4 v5, 0x1

    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$1302(Z)Z

    .line 100
    invoke-static {v8, v9, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    .line 101
    if-eqz v0, :cond_8e

    iget-boolean v5, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->playing:Z

    if-nez v5, :cond_8e

    iget-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->positionMs:J

    iget-wide v12, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;->progressMs:J

    cmp-long v0, v10, v12

    if-nez v0, :cond_8e

    cmp-long v0, v3, v6

    if-lez v0, :cond_93

    .line 102
    :cond_8e
    const/16 v0, 0x10

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$1400(I)V

    .line 103
    :cond_93
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$1502(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$1602(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 104
    iget-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->positionMs:J

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->playing:Z

    if-eqz v0, :cond_a0

    move-wide v8, v3

    :cond_a0
    add-long/2addr v10, v8

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->playing:Z

    invoke-static {v10, v11, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$1700(JZ)V

    .line 105
    iget-wide v8, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->receivedMs:J

    iget-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->positionMs:J

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->playing:Z

    invoke-static {v8, v9, v10, v11, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$1800(JJZ)V

    .line 107
    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->playing:Z

    if-nez v0, :cond_ea

    cmp-long v0, v3, v6

    if-gtz v0, :cond_ea

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$400()Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    move-result-object v0

    if-eqz v0, :cond_ea

    .line 108
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$400()Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$100()Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v2

    if-ne v0, v2, :cond_ea

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$400()Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    move-result-object v0

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->state:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_ea

    .line 109
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$400()Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    move-result-object v0

    iget-wide v2, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->observedElapsedMs:J

    iget-wide v4, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->receivedMs:J

    cmp-long v0, v2, v4

    if-nez v0, :cond_ea

    .line 110
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$400()Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$1502(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->selection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$1602(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 112
    :cond_ea
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    .line 114
    :cond_ed
    return-void

    .line 90
    :catch_ee
    move-exception v0

    goto :goto_f1

    :catch_f0
    move-exception v0

    .line 91
    :goto_f1
    const/16 v1, 0x9

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$500(I)V

    const-string v1, "playback_track"

    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    .line 88
    :cond_fc
    :goto_fc
    return-void

    .line 86
    :catchall_fd
    move-exception v1

    :try_start_fe
    monitor-exit v0
    :try_end_ff
    .catchall {:try_start_fe .. :try_end_ff} :catchall_fd

    throw v1
.end method
