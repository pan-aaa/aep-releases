.class Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;
.super Ljava/lang/Object;
.source "OfflineMusicDiagnostics.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->enqueue(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$CandidateState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FrameState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$AlbumState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$PauseState;)V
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

.field final synthetic val$pause:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$PauseState;

.field final synthetic val$reason:I

.field final synthetic val$retained:Z

.field final synthetic val$search:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;

.field final synthetic val$stage:I

.field final synthetic val$wall:J


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$PauseState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$AlbumState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FrameState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$CandidateState;ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JJIJJJZ)V
    .registers 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 511
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$pause:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$PauseState;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$album:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$AlbumState;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$frame:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FrameState;

    iput-object p4, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$owner:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;

    iput-object p5, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$candidates:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$CandidateState;

    iput p6, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$stage:I

    iput-object p7, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$search:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;

    iput-object p8, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$detail:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;

    iput-object p9, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iput-wide p10, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$wall:J

    iput-wide p12, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$mono:J

    iput p14, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$reason:I

    move-wide p1, p15

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$count:J

    move-wide/from16 p1, p17

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$dropped:J

    move-wide/from16 p1, p19

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$overflow:J

    move/from16 p1, p21

    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$retained:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 513
    :try_start_0
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssDiagnosticCounters()[J

    move-result-object v0

    .line 514
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "v="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$pause:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$PauseState;

    const/4 v3, 0x2

    const/16 v4, 0x29

    if-eqz v2, :cond_19

    const/16 v2, 0xa

    goto :goto_46

    :cond_19
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$album:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$AlbumState;

    if-eqz v2, :cond_20

    const/16 v2, 0x9

    goto :goto_46

    :cond_20
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$frame:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FrameState;

    if-eqz v2, :cond_27

    const/16 v2, 0x8

    goto :goto_46

    :cond_27
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$owner:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;

    if-eqz v2, :cond_2d

    const/4 v2, 0x7

    goto :goto_46

    :cond_2d
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$candidates:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$CandidateState;

    if-eqz v2, :cond_33

    const/4 v2, 0x6

    goto :goto_46

    :cond_33
    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$stage:I

    if-lt v2, v4, :cond_39

    const/4 v2, 0x5

    goto :goto_46

    :cond_39
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$search:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;

    if-eqz v2, :cond_3f

    const/4 v2, 0x4

    goto :goto_46

    :cond_3f
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$detail:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;

    if-nez v2, :cond_45

    move v2, v3

    goto :goto_46

    :cond_45
    const/4 v2, 0x3

    :goto_46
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

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget v5, v5, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    aget-object v2, v2, v5

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " package="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 515
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$1000()[Ljava/lang/String;

    move-result-object v2

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget v5, v5, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    aget-object v2, v2, v5

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " selection="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-wide v5, v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->selection:J

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " connection="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-wide v5, v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->connection:J

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " flow="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-wide v5, v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->flow:J

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " request="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-wide v5, v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->request:J

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " wall_ms="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v5, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$wall:J

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " mono_ms="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v5, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$mono:J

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

    .line 518
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$1400()[Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$stage:I

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$1500()[Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$reason:I

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " count="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$count:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " queue_dropped="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$dropped:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " source_overflow="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$overflow:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 519
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$detail:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;
    :try_end_140
    .catchall {:try_start_0 .. :try_end_140} :catchall_234

    const-string v2, ""

    if-nez v1, :cond_146

    move-object v1, v2

    goto :goto_14c

    :cond_146
    :try_start_146
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$detail:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;->fields()Ljava/lang/String;

    move-result-object v1

    :goto_14c
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$search:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;

    if-nez v1, :cond_156

    move-object v1, v2

    goto :goto_15c

    :cond_156
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$search:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;->fields()Ljava/lang/String;

    move-result-object v1

    :goto_15c
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 520
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$candidates:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$CandidateState;

    if-nez v1, :cond_166

    move-object v1, v2

    goto :goto_16c

    :cond_166
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$candidates:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$CandidateState;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$CandidateState;->fields()Ljava/lang/String;

    move-result-object v1

    :goto_16c
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$owner:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;

    if-nez v1, :cond_176

    move-object v1, v2

    goto :goto_17e

    :cond_176
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$owner:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-virtual {v1, v3}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;->fields(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Ljava/lang/String;

    move-result-object v1

    :goto_17e
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$frame:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FrameState;

    if-nez v1, :cond_188

    move-object v1, v2

    goto :goto_18e

    :cond_188
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$frame:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FrameState;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FrameState;->fields()Ljava/lang/String;

    move-result-object v1

    :goto_18e
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$album:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$AlbumState;

    if-nez v1, :cond_198

    move-object v1, v2

    goto :goto_19e

    :cond_198
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$album:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$AlbumState;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$AlbumState;->fields()Ljava/lang/String;

    move-result-object v1

    :goto_19e
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$pause:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$PauseState;

    if-nez v1, :cond_1a8

    move-object v1, v2

    goto :goto_1ae

    :cond_1a8
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$pause:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$PauseState;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$PauseState;->fields()Ljava/lang/String;

    move-result-object v1

    :goto_1ae
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 521
    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$stage:I

    if-lt v1, v4, :cond_20c

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$stage:I

    const/16 v3, 0x2d

    if-le v1, v3, :cond_1bd

    goto :goto_20c

    .line 522
    :cond_1bd
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " desktop_epoch="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-wide v2, v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->desktop:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " card_epoch="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-wide v2, v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->card:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " observation_epoch="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-wide v2, v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->observation:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " observed_track_epoch="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget-wide v2, v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->observedTrack:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " intent_origin="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$captured:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget v2, v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->origin:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_20c
    :goto_20c
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 523
    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;->val$retained:Z
    :try_end_216
    .catchall {:try_start_146 .. :try_end_216} :catchall_234

    const-string v2, "music_diag"

    if-eqz v1, :cond_21d

    :try_start_21a
    invoke-static {v2, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->write(Ljava/lang/String;Ljava/lang/String;)V

    .line 524
    :cond_21d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " sink=logcat store_counters_scope=logical_admission file_io=false"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_233
    .catchall {:try_start_21a .. :try_end_233} :catchall_234

    .line 525
    goto :goto_23f

    :catchall_234
    move-exception v0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$1100()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->workerFailure()V

    .line 526
    :goto_23f
    return-void
.end method
