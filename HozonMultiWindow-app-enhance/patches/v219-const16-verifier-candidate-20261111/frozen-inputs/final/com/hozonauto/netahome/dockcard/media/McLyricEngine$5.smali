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

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 15

    .line 85
    const-class v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;

    monitor-enter v0

    :try_start_3
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$900()Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$902(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;)Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_fb

    .line 86
    if-eqz v1, :cond_fa

    iget-wide v3, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->revision:J

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$300()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-nez v0, :cond_fa

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->selection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 87
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_fa

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->permitsAnonymousOem()Z

    move-result v0

    if-nez v0, :cond_2c

    goto/16 :goto_fa

    .line 88
    :cond_2c
    :try_start_2c
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$000()Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    move-result-object v0

    if-eqz v0, :cond_35

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$700()V
    :try_end_35
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_2c .. :try_end_35} :catch_ee
    .catch Ljava/lang/RuntimeException; {:try_start_2c .. :try_end_35} :catch_ec

    .line 91
    :cond_35
    nop

    .line 92
    if-eqz v1, :cond_eb

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->identity:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$100()Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v3

    if-ne v0, v3, :cond_eb

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$100()Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v0

    if-eqz v0, :cond_eb

    iget v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->source:I

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$100()Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v3

    iget v3, v3, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    if-ne v0, v3, :cond_eb

    .line 93
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iget-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->receivedMs:J

    sub-long/2addr v3, v5

    .line 94
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$1000()Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;

    move-result-object v0

    .line 96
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

    .line 97
    invoke-static {v10, v11}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$1100(J)Z

    move-result v5

    if-eqz v5, :cond_74

    return-void

    .line 98
    :cond_74
    const/4 v5, 0x1

    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$1202(Z)Z

    .line 99
    invoke-static {v8, v9, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    .line 100
    if-eqz v0, :cond_8e

    iget-boolean v5, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->playing:Z

    if-nez v5, :cond_8e

    iget-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->positionMs:J

    iget-wide v12, v0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;->progressMs:J

    cmp-long v0, v10, v12

    if-nez v0, :cond_8e

    cmp-long v0, v3, v6

    if-lez v0, :cond_91

    .line 101
    :cond_8e
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$1302(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;)Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;

    .line 102
    :cond_91
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$1402(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$1502(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 103
    iget-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->positionMs:J

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->playing:Z

    if-eqz v0, :cond_9e

    move-wide v8, v3

    :cond_9e
    add-long/2addr v10, v8

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->playing:Z

    invoke-static {v10, v11, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$1600(JZ)V

    .line 104
    iget-wide v8, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->receivedMs:J

    iget-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->positionMs:J

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->playing:Z

    invoke-static {v8, v9, v10, v11, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$1700(JJZ)V

    .line 106
    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->playing:Z

    if-nez v0, :cond_e8

    cmp-long v0, v3, v6

    if-gtz v0, :cond_e8

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$400()Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    move-result-object v0

    if-eqz v0, :cond_e8

    .line 107
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$400()Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$100()Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v2

    if-ne v0, v2, :cond_e8

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$400()Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    move-result-object v0

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->state:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_e8

    .line 108
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$400()Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    move-result-object v0

    iget-wide v2, v0, Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;->observedElapsedMs:J

    iget-wide v4, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->receivedMs:J

    cmp-long v0, v2, v4

    if-nez v0, :cond_e8

    .line 109
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$400()Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$1402(Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->selection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$1502(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 111
    :cond_e8
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    .line 113
    :cond_eb
    return-void

    .line 89
    :catch_ec
    move-exception v0

    goto :goto_ef

    :catch_ee
    move-exception v0

    .line 90
    :goto_ef
    const/16 v1, 0x9

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$500(I)V

    const-string v1, "playback_track"

    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    .line 87
    :cond_fa
    :goto_fa
    return-void

    .line 85
    :catchall_fb
    move-exception v1

    :try_start_fc
    monitor-exit v0
    :try_end_fd
    .catchall {:try_start_fc .. :try_end_fd} :catchall_fb

    throw v1
.end method
