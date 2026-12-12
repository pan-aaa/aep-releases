.class Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$4;
.super Ljava/lang/Object;
.source "RouteChainDiagnostics.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->registration(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$binderId:I

.field final synthetic val$callbackId:I

.field final synthetic val$now:J

.field final synthetic val$observed:J

.field final synthetic val$reused:I

.field final synthetic val$state:I


# direct methods
.method constructor <init>(JJIIII)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 124
    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$4;->val$observed:J

    iput-wide p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$4;->val$now:J

    iput p5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$4;->val$binderId:I

    iput p6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$4;->val$callbackId:I

    iput p7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$4;->val$state:I

    iput p8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$4;->val$reused:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 124
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$4;->val$observed:J

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "v=2 mono="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$4;->val$now:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " observed_registration="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$4;->val$observed:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " binder_local="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$4;->val$binderId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " callback_local="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$4;->val$callbackId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " state="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$4;->val$state:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " reused="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$4;->val$reused:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " provenance_unknown=1"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x3

    const-string v4, "music_chain_registration"

    invoke-static {v3, v0, v1, v4, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->chainWrite(IJLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method
