.class Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;
.super Ljava/lang/Object;
.source "FollowDiagnostics.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$count:J

.field final synthetic val$dropped:J

.field final synthetic val$mono:J

.field final synthetic val$playing:I

.field final synthetic val$reason:I

.field final synthetic val$sessions:I

.field final synthetic val$source:I

.field final synthetic val$stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field final synthetic val$tokens:I


# direct methods
.method constructor <init>(JIIIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JJ)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 32
    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$mono:J

    iput p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$reason:I

    iput p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$source:I

    iput p5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$sessions:I

    iput p6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$playing:I

    iput p7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$tokens:I

    iput-object p8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iput-wide p9, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$count:J

    iput-wide p11, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$dropped:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 33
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

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " connection="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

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

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_98
    .catchall {:try_start_0 .. :try_end_98} :catchall_99

    .line 36
    goto :goto_a1

    :catchall_99
    move-exception v0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->access$000()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 37
    :goto_a1
    return-void
.end method
