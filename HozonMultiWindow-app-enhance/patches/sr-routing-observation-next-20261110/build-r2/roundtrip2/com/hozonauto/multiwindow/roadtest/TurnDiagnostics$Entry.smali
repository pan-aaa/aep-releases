.class final Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;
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
    name = "Entry"
.end annotation


# instance fields
.field final area:I

.field final detail:I

.field final known:Z

.field final mono:J

.field final owner:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;

.field final property:I

.field final stage:I

.field final status:I

.field final thread:J

.field final timestamp:J

.field final tuple:Z

.field final value:I

.field final wall:J


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;IIIIJZIIZJJJ)V
    .registers 18

    .line 196
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 197
    iput-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->owner:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;

    iput p2, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->stage:I

    iput p3, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->property:I

    iput p4, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->area:I

    .line 198
    iput p5, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->status:I

    iput-wide p6, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->timestamp:J

    iput-boolean p8, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->known:Z

    iput p9, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->value:I

    .line 199
    iput p10, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->detail:I

    iput-boolean p11, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->tuple:Z

    iput-wide p12, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->mono:J

    iput-wide p14, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->wall:J

    move-wide/from16 p1, p16

    iput-wide p1, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->thread:J

    .line 200
    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 203
    :try_start_0
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssDiagnosticCounters()[J

    move-result-object v0

    .line 204
    const-string v1, "turn_diag"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "v=1 process="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->owner:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;

    iget-object v3, v3, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->process:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " thread="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->thread:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " stage="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->owner:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;

    iget-object v3, v3, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->stages:[Ljava/lang/String;

    iget v4, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->stage:I

    aget-object v3, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " detail="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->detail:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " identity="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 206
    iget-boolean v3, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->tuple:Z
    :try_end_4b
    .catchall {:try_start_0 .. :try_end_4b} :catchall_176

    const-string v4, "unknown"

    if-eqz v3, :cond_52

    :try_start_4f
    const-string v3, "property_tuple"

    goto :goto_53

    :cond_52
    move-object v3, v4

    :goto_53
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " property="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->property:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " area="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->area:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " status="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 207
    iget-boolean v3, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->tuple:Z

    if-eqz v3, :cond_80

    iget v3, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->status:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    goto :goto_81

    :cond_80
    move-object v3, v4

    :goto_81
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " source_time_raw="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 208
    iget-boolean v3, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->tuple:Z

    if-eqz v3, :cond_96

    iget-wide v5, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->timestamp:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    goto :goto_97

    :cond_96
    move-object v3, v4

    :goto_97
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " source_unit=unknown value="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 209
    iget-boolean v3, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->known:Z

    if-eqz v3, :cond_ab

    iget v3, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->value:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    :cond_ab
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " wall_ms="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->wall:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " mono_ms="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->mono:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " write_mono_ms="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 210
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " observed="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->owner:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;

    iget-object v3, v3, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->observed:Ljava/util/concurrent/atomic/AtomicLong;

    .line 211
    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " suppressed="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->owner:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;

    iget-object v3, v3, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->suppressed:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " lock_dropped="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->owner:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;

    iget-object v3, v3, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->lockDropped:Ljava/util/concurrent/atomic/AtomicLong;

    .line 212
    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " rate_dropped="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->owner:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;

    iget-object v3, v3, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->rateDropped:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " queue_dropped="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->owner:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;

    iget-object v3, v3, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->queueDropped:Ljava/util/concurrent/atomic/AtomicLong;

    .line 213
    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " capture_failures="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->owner:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;

    iget-object v3, v3, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->captureFailures:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " io_failures_before="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v3, 0x0

    aget-wide v3, v0, v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " lock_contentions_before="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v3, 0x1

    aget-wide v3, v0, v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " rotations_before="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v3, 0x2

    aget-wide v3, v0, v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " rendered=unknown audio=unknown side_view=unknown"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 204
    invoke-static {v1, v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_175
    .catchall {:try_start_4f .. :try_end_175} :catchall_176

    .line 216
    goto :goto_17e

    :catchall_176
    move-exception v0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$Entry;->owner:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;->captureFailures:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 217
    :goto_17e
    return-void
.end method
