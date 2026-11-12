.class Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;
.super Ljava/lang/Object;
.source "FollowDiagnostics.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->enqueue(IIIIIIIIIJLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$connection:J

.field final synthetic val$count:J

.field final synthetic val$detailOrigin:I

.field final synthetic val$dropped:J

.field final synthetic val$mono:J

.field final synthetic val$nullIndex:I

.field final synthetic val$nullSource:I

.field final synthetic val$nullUid:I

.field final synthetic val$nullUpdated:J

.field final synthetic val$playing:I

.field final synthetic val$reason:I

.field final synthetic val$selection:J

.field final synthetic val$sessions:I

.field final synthetic val$source:I

.field final synthetic val$tokens:I


# direct methods
.method constructor <init>(JIIIIIJJJJIIIIJ)V
    .registers 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 50
    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$mono:J

    iput p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$reason:I

    iput p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$source:I

    iput p5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$sessions:I

    iput p6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$playing:I

    iput p7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$tokens:I

    iput-wide p8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$selection:J

    iput-wide p10, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$connection:J

    iput-wide p12, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$count:J

    iput-wide p14, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$dropped:J

    move/from16 p1, p16

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$detailOrigin:I

    move/from16 p1, p17

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$nullSource:I

    move/from16 p1, p18

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$nullIndex:I

    move/from16 p1, p19

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$nullUid:I

    move-wide/from16 p1, p20

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$nullUpdated:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 51
    :try_start_0
    const-string v0, "music_follow"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "v=1 pid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " mono_ms="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$mono:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " reason="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$reason:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " source="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$source:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " sessions="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$sessions:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " playing="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$playing:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " tokens="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$tokens:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " selection="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$selection:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " connection="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$connection:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " count="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$count:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " dropped="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$dropped:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 54
    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$detailOrigin:I

    if-nez v2, :cond_94

    const-string v2, ""

    goto :goto_ea

    .line 55
    :cond_94
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " origin="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$detailOrigin:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " null_source="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$nullSource:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " null_known="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 54
    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$nullSource:I

    if-nez v3, :cond_bd

    const/4 v3, 0x0

    goto :goto_be

    :cond_bd
    const/4 v3, 0x1

    :goto_be
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " null_index="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$nullIndex:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " null_uid="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$nullUid:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " null_updated="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$nullUpdated:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_ea
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 51
    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_f5
    .catchall {:try_start_0 .. :try_end_f5} :catchall_f6

    .line 56
    goto :goto_fe

    :catchall_f6
    move-exception v0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->access$000()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 57
    :goto_fe
    return-void
.end method
