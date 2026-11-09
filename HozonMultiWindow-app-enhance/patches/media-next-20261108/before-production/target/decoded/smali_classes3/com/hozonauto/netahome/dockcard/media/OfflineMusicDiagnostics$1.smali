.class Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;
.super Ljava/lang/Object;
.source "OfflineMusicDiagnostics.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->enqueue(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

.field final synthetic val$count:J

.field final synthetic val$dropped:J

.field final synthetic val$mono:J

.field final synthetic val$overflow:J

.field final synthetic val$reason:I

.field final synthetic val$stage:I

.field final synthetic val$wall:J


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JJIIJJJ)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 127
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iput-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$wall:J

    iput-wide p4, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$mono:J

    iput p6, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$stage:I

    iput p7, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$reason:I

    iput-wide p8, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$count:J

    iput-wide p10, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$dropped:J

    iput-wide p12, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$overflow:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 129
    :try_start_0
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssDiagnosticCounters()[J

    move-result-object v0

    .line 130
    const-string v1, "music_diag"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "v=2 process="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$100()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " source="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$200()[Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget v4, v4, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    aget-object v3, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " package="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 131
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$300()[Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget v4, v4, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    aget-object v3, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " selection="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-wide v3, v3, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->selection:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " connection="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-wide v3, v3, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->connection:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " flow="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-wide v3, v3, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->flow:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " request="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-wide v3, v3, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->request:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " wall_ms="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$wall:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " mono_ms="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$mono:J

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

    const-string v2, " stage="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 134
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$400()[Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$stage:I

    aget-object v2, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " reason="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$500()[Ljava/lang/String;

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

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 130
    invoke-static {v1, v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_107
    .catchall {:try_start_0 .. :try_end_107} :catchall_108

    .line 136
    goto :goto_110

    :catchall_108
    move-exception v0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$600()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 137
    :goto_110
    return-void
.end method
