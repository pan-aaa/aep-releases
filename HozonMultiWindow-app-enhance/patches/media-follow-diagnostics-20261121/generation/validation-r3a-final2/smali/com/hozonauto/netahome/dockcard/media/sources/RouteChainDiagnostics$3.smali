.class Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$3;
.super Ljava/lang/Object;
.source "RouteChainDiagnostics.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->projection(JIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$current:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field final synthetic val$now:J

.field final synthetic val$reason:I

.field final synthetic val$seq:J

.field final synthetic val$source:I


# direct methods
.method constructor <init>(JIIJLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 109
    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$3;->val$seq:J

    iput p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$3;->val$source:I

    iput p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$3;->val$reason:I

    iput-wide p5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$3;->val$now:J

    iput-object p7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$3;->val$current:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .line 109
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$3;->val$seq:J

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "v=2 seq="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$3;->val$seq:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " source="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$3;->val$source:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " reason="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$3;->val$reason:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " mono="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$3;->val$now:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " selected="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$3;->val$current:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-nez v3, :cond_43

    const/4 v3, -0x1

    goto :goto_47

    :cond_43
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$3;->val$current:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    :goto_47
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " selection="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$3;->val$current:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-wide/16 v4, -0x1

    if-nez v3, :cond_59

    move-wide v6, v4

    goto :goto_5d

    :cond_59
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$3;->val$current:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v6, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    :goto_5d
    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " connection="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$3;->val$current:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-nez v3, :cond_6c

    goto :goto_70

    :cond_6c
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$3;->val$current:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v4, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    :goto_70
    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " correlation_only=1"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    const-string v4, "music_chain_projection"

    invoke-static {v3, v0, v1, v4, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->chainWrite(IJLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method
