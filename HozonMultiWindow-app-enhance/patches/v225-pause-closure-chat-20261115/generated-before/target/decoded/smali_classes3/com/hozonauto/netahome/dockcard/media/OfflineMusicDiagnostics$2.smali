.class Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;
.super Ljava/lang/Object;
.source "OfflineMusicDiagnostics.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->enqueue(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$CandidateState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FrameState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$AlbumState;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$album:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$AlbumState;

.field final synthetic val$candidates:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$CandidateState;

.field final synthetic val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

.field final synthetic val$count:J

.field final synthetic val$detail:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;

.field final synthetic val$dropped:J

.field final synthetic val$frame:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FrameState;

.field final synthetic val$mono:J

.field final synthetic val$overflow:J

.field final synthetic val$owner:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;

.field final synthetic val$reason:I

.field final synthetic val$retained:Z

.field final synthetic val$search:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;

.field final synthetic val$stage:I

.field final synthetic val$wall:J


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$AlbumState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FrameState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$CandidateState;ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JJIJJJZ)V
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 454
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$album:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$AlbumState;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$frame:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FrameState;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$owner:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;

    iput-object p4, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$candidates:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$CandidateState;

    iput p5, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$stage:I

    iput-object p6, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$search:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;

    iput-object p7, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$detail:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;

    iput-object p8, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iput-wide p9, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$wall:J

    iput-wide p11, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$mono:J

    iput p13, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$reason:I

    iput-wide p14, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$count:J

    move-wide/from16 p1, p16

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$dropped:J

    move-wide/from16 p1, p18

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$overflow:J

    move/from16 p1, p20

    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$retained:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 456
    :try_start_0
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssDiagnosticCounters()[J

    move-result-object v0

    .line 457
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "v="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$album:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$AlbumState;

    const/4 v3, 0x2

    const/16 v4, 0x29

    if-eqz v2, :cond_19

    const/16 v2, 0x9

    goto :goto_3f

    :cond_19
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$frame:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FrameState;

    if-eqz v2, :cond_20

    const/16 v2, 0x8

    goto :goto_3f

    :cond_20
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$owner:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;

    if-eqz v2, :cond_26

    const/4 v2, 0x7

    goto :goto_3f

    :cond_26
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$candidates:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$CandidateState;

    if-eqz v2, :cond_2c

    const/4 v2, 0x6

    goto :goto_3f

    :cond_2c
    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$stage:I

    if-lt v2, v4, :cond_32

    const/4 v2, 0x5

    goto :goto_3f

    :cond_32
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$search:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;

    if-eqz v2, :cond_38

    const/4 v2, 0x4

    goto :goto_3f

    :cond_38
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$detail:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;

    if-nez v2, :cond_3e

    move v2, v3

    goto :goto_3f

    :cond_3e
    const/4 v2, 0x3

    :goto_3f
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " process="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$800()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " source="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$900()[Ljava/lang/String;

    move-result-object v2

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget v5, v5, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    aget-object v2, v2, v5

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " package="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 458
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$1000()[Ljava/lang/String;

    move-result-object v2

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget v5, v5, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    aget-object v2, v2, v5

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " selection="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-wide v5, v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->selection:J

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " connection="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-wide v5, v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->connection:J

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " flow="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-wide v5, v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->flow:J

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " request="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-wide v5, v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->request:J

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " wall_ms="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v5, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$wall:J

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " mono_ms="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v5, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$mono:J

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " io_failures_before="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v2, 0x0

    aget-wide v5, v0, v2

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " lock_contentions_before="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v2, 0x1

    aget-wide v5, v0, v2

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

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

    .line 461
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$1400()[Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$stage:I

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$1500()[Ljava/lang/String;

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

    .line 462
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$detail:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;
    :try_end_139
    .catchall {:try_start_0 .. :try_end_139} :catchall_20a

    const-string v2, ""

    if-nez v1, :cond_13f

    move-object v1, v2

    goto :goto_145

    :cond_13f
    :try_start_13f
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$detail:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;->fields()Ljava/lang/String;

    move-result-object v1

    :goto_145
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$search:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;

    if-nez v1, :cond_14f

    move-object v1, v2

    goto :goto_155

    :cond_14f
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$search:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;->fields()Ljava/lang/String;

    move-result-object v1

    :goto_155
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 463
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$candidates:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$CandidateState;

    if-nez v1, :cond_15f

    move-object v1, v2

    goto :goto_165

    :cond_15f
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$candidates:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$CandidateState;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$CandidateState;->fields()Ljava/lang/String;

    move-result-object v1

    :goto_165
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$owner:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;

    if-nez v1, :cond_16f

    move-object v1, v2

    goto :goto_177

    :cond_16f
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$owner:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-virtual {v1, v3}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;->fields(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Ljava/lang/String;

    move-result-object v1

    :goto_177
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$frame:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FrameState;

    if-nez v1, :cond_181

    move-object v1, v2

    goto :goto_187

    :cond_181
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$frame:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FrameState;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FrameState;->fields()Ljava/lang/String;

    move-result-object v1

    :goto_187
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$album:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$AlbumState;

    if-nez v1, :cond_191

    move-object v1, v2

    goto :goto_197

    :cond_191
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$album:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$AlbumState;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$AlbumState;->fields()Ljava/lang/String;

    move-result-object v1

    :goto_197
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 464
    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$stage:I

    if-lt v1, v4, :cond_1f5

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$stage:I

    const/16 v3, 0x2d

    if-le v1, v3, :cond_1a6

    goto :goto_1f5

    .line 465
    :cond_1a6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " desktop_epoch="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-wide v2, v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->desktop:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " card_epoch="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-wide v2, v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->card:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " observation_epoch="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-wide v2, v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->observation:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " observed_track_epoch="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-wide v2, v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->observedTrack:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " intent_origin="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget v2, v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->origin:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_1f5
    :goto_1f5
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 466
    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;->val$retained:Z
    :try_end_1ff
    .catchall {:try_start_13f .. :try_end_1ff} :catchall_20a

    const-string v2, "music_diag"

    if-eqz v1, :cond_206

    :try_start_203
    invoke-static {v2, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->write(Ljava/lang/String;Ljava/lang/String;)V

    .line 467
    :cond_206
    invoke-static {v2, v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_209
    .catchall {:try_start_203 .. :try_end_209} :catchall_20a

    .line 468
    goto :goto_215

    :catchall_20a
    move-exception v0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$1100()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->workerFailure()V

    .line 469
    :goto_215
    return-void
.end method
