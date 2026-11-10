.class final Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrPositionEntry;
.super Ljava/lang/Object;
.source "TurnDiagnostics.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SrPositionEntry"
.end annotation


# instance fields
.field final data:[J

.field final mono:J

.field final owner:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;

.field final pendingDropped:I

.field final rows:I

.field final seq:J

.field final thread:J

.field final token:J

.field final wall:J


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;JJJJJ[JII)V
    .registers 15

    .line 478
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 479
    iput-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrPositionEntry;->owner:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;

    iput-wide p2, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrPositionEntry;->seq:J

    iput-wide p4, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrPositionEntry;->token:J

    iput-wide p6, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrPositionEntry;->mono:J

    .line 480
    iput-wide p8, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrPositionEntry;->wall:J

    iput-wide p10, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrPositionEntry;->thread:J

    iput-object p12, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrPositionEntry;->data:[J

    .line 481
    iput p13, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrPositionEntry;->rows:I

    iput p14, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrPositionEntry;->pendingDropped:I

    .line 482
    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .line 485
    :try_start_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrPositionEntry;->owner:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->sr:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;

    .line 486
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssDiagnosticCounters()[J

    move-result-object v1

    .line 487
    new-instance v2, Ljava/lang/StringBuilder;

    const/16 v3, 0x6000

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 488
    const-string v3, "v=1 process="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrPositionEntry;->owner:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;

    iget-object v4, v4, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->process:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " seq="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrPositionEntry;->seq:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " op="

    .line 489
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrPositionEntry;->token:J

    const/16 v6, 0x30

    ushr-long/2addr v4, v6

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " owner="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrPositionEntry;->token:J

    const/16 v6, 0x20

    ushr-long/2addr v4, v6

    const-wide/32 v6, 0xffff

    and-long/2addr v4, v6

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " owner_epoch="

    .line 490
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrPositionEntry;->token:J

    long-to-int v4, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " mono_ns="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrPositionEntry;->mono:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " wall_ms="

    .line 491
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrPositionEntry;->wall:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " thread="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrPositionEntry;->thread:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " rows="

    .line 492
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrPositionEntry;->rows:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " stride=128 data="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 493
    iget v3, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrPositionEntry;->rows:I

    mul-int/lit16 v3, v3, 0x80

    const/4 v4, 0x0

    move v5, v4

    :goto_93
    if-ge v5, v3, :cond_a6

    .line 494
    if-eqz v5, :cond_9c

    const/16 v6, 0x2c

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_9c
    iget-object v6, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrPositionEntry;->data:[J

    aget-wide v6, v6, v5

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 493
    add-int/lit8 v5, v5, 0x1

    goto :goto_93

    .line 496
    :cond_a6
    const-string v3, " pending_dropped="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v5, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrPositionEntry;->pendingDropped:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " write_mono_ns="

    .line 497
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v5

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " observed="

    .line 498
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->observed:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " lock_dropped="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lockDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " rate_dropped="

    .line 499
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->rateDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " queue_dropped="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->queueDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " slot_dropped="

    .line 500
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->slotDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " cap_dropped="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->capDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " capture_failures="

    .line 501
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->failures:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " io_failures_before="

    .line 502
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-wide v4, v1, v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " lock_contentions_before="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v4, 0x1

    aget-wide v4, v1, v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " rotations_before="

    .line 503
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v4, 0x2

    aget-wide v4, v1, v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " counters_at=write budget=shared_sr snapshot=sequential rt_events=unknown"

    .line 504
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " native_show_hide=unknown native_camera=unknown rendered=unknown"

    .line 505
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 506
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    const v3, 0x8000

    if-gt v1, v3, :cond_174

    const-string v0, "sr_position"

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_179

    .line 507
    :cond_174
    iget-object v0, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->failures:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_179
    .catchall {:try_start_0 .. :try_end_179} :catchall_17f

    .line 509
    :goto_179
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrPositionEntry;->data:[J

    invoke-static {v0}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->release([J)V

    goto :goto_18e

    .line 508
    :catchall_17f
    move-exception v0

    :try_start_180
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrPositionEntry;->owner:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->sr:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->failures:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_189
    .catchall {:try_start_180 .. :try_end_189} :catchall_18f

    .line 509
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrPositionEntry;->data:[J

    invoke-static {v0}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->release([J)V

    .line 510
    :goto_18e
    return-void

    .line 509
    :catchall_18f
    move-exception v0

    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrPositionEntry;->data:[J

    invoke-static {v1}, Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics;->release([J)V

    throw v0
.end method
