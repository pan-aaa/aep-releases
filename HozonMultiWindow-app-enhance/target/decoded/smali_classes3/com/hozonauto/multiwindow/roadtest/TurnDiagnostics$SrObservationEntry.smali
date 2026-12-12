.class final Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrObservationEntry;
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
    name = "SrObservationEntry"
.end annotation


# instance fields
.field final data:[J

.field final kind:I

.field final loss:[J

.field final mono:J

.field final owner:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;

.field final seq:J

.field final wall:J


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;JJJI[J[J)V
    .registers 11

    .line 541
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 542
    iput-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrObservationEntry;->owner:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;

    iput-wide p2, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrObservationEntry;->seq:J

    iput-wide p4, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrObservationEntry;->mono:J

    iput-wide p6, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrObservationEntry;->wall:J

    iput p8, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrObservationEntry;->kind:I

    iput-object p9, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrObservationEntry;->data:[J

    iput-object p10, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrObservationEntry;->loss:[J

    .line 543
    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .line 542
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrObservationEntry;->owner:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->sr:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;

    .line 544
    const/4 v1, 0x1

    :try_start_5
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLogcatCountersBeforeDispatch()Ljava/lang/String;

    move-result-object v2

    .line 545
    new-instance v3, Ljava/lang/StringBuilder;

    const/16 v4, 0x4650

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 546
    const-string v4, "v=1 process="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrObservationEntry;->owner:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;

    iget-object v5, v5, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->process:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " seq="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-wide v5, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrObservationEntry;->seq:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " mono_ns="

    .line 547
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-wide v5, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrObservationEntry;->mono:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " wall_ms="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-wide v5, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrObservationEntry;->wall:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " kind="

    .line 548
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrObservationEntry;->kind:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " count="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrObservationEntry;->data:[J

    array-length v5, v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " data="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 549
    const/4 v4, 0x0

    move v5, v4

    :goto_62
    iget-object v6, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrObservationEntry;->data:[J

    array-length v6, v6

    if-ge v5, v6, :cond_78

    if-eqz v5, :cond_6e

    const/16 v6, 0x2c

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_6e
    iget-object v6, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrObservationEntry;->data:[J

    aget-wide v6, v6, v5

    invoke-virtual {v3, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_62

    .line 550
    :cond_78
    const-string v5, " request_dropped="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrObservationEntry;->loss:[J

    aget-wide v6, v6, v4

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " event_dropped="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrObservationEntry;->loss:[J

    aget-wide v5, v5, v1

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " scope_dropped="

    .line 551
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrObservationEntry;->loss:[J

    const/4 v6, 0x2

    aget-wide v5, v5, v6

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " capture_dropped="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrObservationEntry;->loss:[J

    const/4 v6, 0x3

    aget-wide v5, v5, v6

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " capture_failed="

    .line 552
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrObservationEntry;->loss:[J

    const/4 v6, 0x4

    aget-wide v5, v5, v6

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " write_mono_ns="

    .line 553
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " observed="

    .line 554
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->observed:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " lock_dropped="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lockDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " rate_dropped="

    .line 555
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->rateDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " queue_dropped="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->queueDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " slot_dropped="

    .line 556
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->slotDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " cap_dropped="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->capDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " capture_failures="

    .line 557
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->failures:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 558
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " counters_at=write local_losses_at=commit budget=shared_sr snapshot=sequential"

    .line 559
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " vehicle_event=unknown dispatch_acceptance=unknown rt_events=unknown rendered=unknown"

    .line 560
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 561
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    const/16 v4, 0x5000

    if-gt v2, v4, :cond_160

    const-string v2, "sr_observation"

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_165

    .line 562
    :cond_160
    iget-object v2, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->failures:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_165
    .catchall {:try_start_5 .. :try_end_165} :catchall_177

    .line 564
    :goto_165
    iget-object v2, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_16a
    iget v2, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->observationOutstanding:I

    sub-int/2addr v2, v1

    iput v2, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->observationOutstanding:I
    :try_end_16f
    .catchall {:try_start_16a .. :try_end_16f} :catchall_170

    goto :goto_187

    :catchall_170
    move-exception v1

    iget-object v0, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v1

    .line 563
    :catchall_177
    move-exception v2

    :try_start_178
    iget-object v2, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->failures:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J
    :try_end_17d
    .catchall {:try_start_178 .. :try_end_17d} :catchall_194

    .line 564
    iget-object v2, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_182
    iget v2, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->observationOutstanding:I

    sub-int/2addr v2, v1

    iput v2, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->observationOutstanding:I
    :try_end_187
    .catchall {:try_start_182 .. :try_end_187} :catchall_18d

    :goto_187
    iget-object v0, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 565
    return-void

    .line 564
    :catchall_18d
    move-exception v1

    iget-object v0, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v1

    :catchall_194
    move-exception v2

    iget-object v3, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_19a
    iget v3, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->observationOutstanding:I

    sub-int/2addr v3, v1

    iput v3, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->observationOutstanding:I
    :try_end_19f
    .catchall {:try_start_19a .. :try_end_19f} :catchall_1a5

    iget-object v0, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v2

    :catchall_1a5
    move-exception v1

    iget-object v0, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$SrStore;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v1
.end method
