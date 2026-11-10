.class Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;
.super Ljava/lang/Object;
.source "OfflineMusicDiagnostics.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->enqueue(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

.field final synthetic val$count:J

.field final synthetic val$detail:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;

.field final synthetic val$dropped:J

.field final synthetic val$mono:J

.field final synthetic val$overflow:J

.field final synthetic val$reason:I

.field final synthetic val$retained:Z

.field final synthetic val$search:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;

.field final synthetic val$stage:I

.field final synthetic val$wall:J


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JJIIJJJZ)V
    .registers 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 323
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$search:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$detail:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iput-wide p4, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$wall:J

    iput-wide p6, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$mono:J

    iput p8, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$stage:I

    iput p9, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$reason:I

    iput-wide p10, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$count:J

    iput-wide p12, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$dropped:J

    iput-wide p14, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$overflow:J

    move/from16 p1, p16

    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$retained:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 325
    :try_start_0
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssDiagnosticCounters()[J

    move-result-object v0

    .line 326
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "v="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$search:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;

    const/4 v3, 0x2

    if-eqz v2, :cond_16

    const/4 v2, 0x4

    goto :goto_1d

    :cond_16
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$detail:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;

    if-nez v2, :cond_1c

    move v2, v3

    goto :goto_1d

    :cond_1c
    const/4 v2, 0x3

    :goto_1d
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " process="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$700()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " source="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$800()[Ljava/lang/String;

    move-result-object v2

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget v4, v4, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    aget-object v2, v2, v4

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " package="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 327
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$900()[Ljava/lang/String;

    move-result-object v2

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget v4, v4, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    aget-object v2, v2, v4

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " selection="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-wide v4, v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->selection:J

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " connection="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-wide v4, v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->connection:J

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " flow="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-wide v4, v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->flow:J

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " request="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-wide v4, v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->request:J

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " wall_ms="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$wall:J

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " mono_ms="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$mono:J

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " io_failures_before="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v2, 0x0

    aget-wide v4, v0, v2

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " lock_contentions_before="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v2, 0x1

    aget-wide v4, v0, v2

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " rotations_before="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget-wide v2, v0, v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " stage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 330
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$1300()[Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$stage:I

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$1400()[Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$reason:I

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " count="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$count:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " queue_dropped="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$dropped:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " source_overflow="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$overflow:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 331
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$detail:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;
    :try_end_117
    .catchall {:try_start_0 .. :try_end_117} :catchall_147

    const-string v2, ""

    if-nez v1, :cond_11d

    move-object v1, v2

    goto :goto_123

    :cond_11d
    :try_start_11d
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$detail:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;->fields()Ljava/lang/String;

    move-result-object v1

    :goto_123
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$search:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;

    if-nez v1, :cond_12c

    goto :goto_132

    :cond_12c
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$search:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;->fields()Ljava/lang/String;

    move-result-object v2

    :goto_132
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 332
    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$retained:Z
    :try_end_13c
    .catchall {:try_start_11d .. :try_end_13c} :catchall_147

    const-string v2, "music_diag"

    if-eqz v1, :cond_143

    :try_start_140
    invoke-static {v2, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->write(Ljava/lang/String;Ljava/lang/String;)V

    .line 333
    :cond_143
    invoke-static {v2, v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_146
    .catchall {:try_start_140 .. :try_end_146} :catchall_147

    .line 334
    goto :goto_152

    :catchall_147
    move-exception v0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$1000()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->workerFailure()V

    .line 335
    :goto_152
    return-void
.end method
