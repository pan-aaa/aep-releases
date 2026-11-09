.class Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;
.super Ljava/lang/Object;
.source "OfflineMusicDiagnostics.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->enqueue(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;)V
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

.field final synthetic val$stage:I

.field final synthetic val$wall:J


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JJIIJJJ)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 207
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$detail:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iput-wide p3, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$wall:J

    iput-wide p5, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$mono:J

    iput p7, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$stage:I

    iput p8, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$reason:I

    iput-wide p9, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$count:J

    iput-wide p11, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$dropped:J

    iput-wide p13, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$overflow:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 209
    :try_start_0
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssDiagnosticCounters()[J

    move-result-object v0

    .line 210
    const-string v1, "music_diag"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "v="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$detail:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;

    const/4 v4, 0x2

    if-nez v3, :cond_18

    move v3, v4

    goto :goto_19

    :cond_18
    const/4 v3, 0x3

    :goto_19
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " process="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$600()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " source="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$700()[Ljava/lang/String;

    move-result-object v3

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget v5, v5, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    aget-object v3, v3, v5

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " package="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 211
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$800()[Ljava/lang/String;

    move-result-object v3

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget v5, v5, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    aget-object v3, v3, v5

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " selection="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-wide v5, v3, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->selection:J

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " connection="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-wide v5, v3, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->connection:J

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " flow="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-wide v5, v3, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->flow:J

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " request="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-wide v5, v3, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->request:J

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " wall_ms="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v5, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$wall:J

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " mono_ms="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v5, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$mono:J

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " io_failures_before="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v3, 0x0

    aget-wide v5, v0, v3

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " lock_contentions_before="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v3, 0x1

    aget-wide v5, v0, v3

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " rotations_before="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget-wide v3, v0, v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " stage="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 214
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$900()[Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$stage:I

    aget-object v2, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " reason="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$1000()[Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$reason:I

    aget-object v2, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " count="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$count:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " queue_dropped="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$dropped:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " source_overflow="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$overflow:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 215
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$detail:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;

    if-nez v2, :cond_118

    const-string v2, ""

    goto :goto_11e

    :cond_118
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$detail:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;->fields()Ljava/lang/String;

    move-result-object v2

    :goto_11e
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 210
    invoke-static {v1, v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_129
    .catchall {:try_start_0 .. :try_end_129} :catchall_12a

    .line 216
    goto :goto_132

    :catchall_12a
    move-exception v0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$1100()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 217
    :goto_132
    return-void
.end method
