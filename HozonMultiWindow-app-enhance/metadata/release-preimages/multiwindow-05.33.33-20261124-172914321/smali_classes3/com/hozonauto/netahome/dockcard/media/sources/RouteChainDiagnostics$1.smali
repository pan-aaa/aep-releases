.class Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;
.super Ljava/lang/Object;
.source "RouteChainDiagnostics.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->emit(Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

.field final synthetic val$now:J


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;J)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 43
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$c:Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    iput-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$now:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 44
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0xb4

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 45
    const/4 v1, 0x1

    :goto_8
    const/16 v2, 0xe

    if-ge v1, v2, :cond_43

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$c:Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->reason:[I

    aget v2, v2, v1

    if-ltz v2, :cond_40

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-eqz v2, :cond_1f

    const/16 v2, 0x2c

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1f
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x3a

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$c:Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    iget-object v4, v4, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->reason:[I

    aget v4, v4, v1

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$c:Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->dt:[J

    aget-wide v3, v3, v1

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    :cond_40
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 46
    :cond_43
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$c:Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    iget-wide v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->seq:J

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "v=2 seq="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$c:Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    iget-wide v4, v4, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->seq:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " source="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$c:Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    iget v4, v4, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->source:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " at="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$c:Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    iget-wide v4, v4, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->at:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " end="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$now:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " mask="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$c:Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    iget-wide v4, v4, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->mask:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " stages="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " terminal="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$c:Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    iget v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->terminal:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " selected="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$c:Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    iget v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->selected:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " selection="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$c:Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    iget-wide v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->selection:J

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " connection="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$c:Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    iget-wide v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->connection:J

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " end_selected="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$c:Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    iget v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->endSelected:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " end_selection="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$c:Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    iget-wide v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->endSelection:J

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " end_connection="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$c:Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    iget-wide v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->endConnection:J

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " explicit="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$c:Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    iget-wide v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->explicit:J

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " origin="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$c:Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    iget v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->origin:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " card="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$c:Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    iget-wide v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->card:J

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " desktop="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$c:Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    iget-wide v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->desktop:J

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " latest_observed="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$c:Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    iget v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->latest:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " catalog="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$c:Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    iget v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->catalog:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " joined="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$c:Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    iget v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->joined:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " notice_root_match="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$c:Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    iget v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->root:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " follower_active="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$c:Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    iget v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->follower:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " sessions="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$c:Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    iget v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->sessions:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " observed_playing="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$c:Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    iget v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->playing:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " old_token_state=-1 playing_identity_known=0 snapshot_seq="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$c:Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    iget-wide v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->snapshotSeq:J

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " snapshot_parent="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$c:Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    iget-wide v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->snapshotParent:J

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " worker_early="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$c:Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    iget v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->workerEarly:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " observed_registration="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$c:Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    iget-wide v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->registration:J

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " reg_state="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$c:Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    iget v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->registrationState:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " reused="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$c:Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    iget v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->reused:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " censored="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$c:Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    iget v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->censored:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " gap="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$c:Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    iget v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->gap:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " gap_at="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$1;->val$c:Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;

    iget-wide v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->gapAt:J

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " provenance_unknown=1 dt_cap_ms=10000"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    const-string v4, "music_chain"

    invoke-static {v3, v1, v2, v4, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->chainWrite(IJLjava/lang/String;Ljava/lang/String;)V

    .line 53
    return-void
.end method
