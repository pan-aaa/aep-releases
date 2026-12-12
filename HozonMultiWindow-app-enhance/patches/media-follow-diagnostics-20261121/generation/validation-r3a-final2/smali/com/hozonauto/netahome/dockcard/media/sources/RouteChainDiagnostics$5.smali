.class Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;
.super Ljava/lang/Object;
.source "RouteChainDiagnostics.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->tick()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$lossCause:[I

.field final synthetic val$lossKind:[I

.field final synthetic val$lossSeq:[J

.field final synthetic val$now:J

.field final synthetic val$open:[J

.field final synthetic val$openAge:[J

.field final synthetic val$openEvent:[I

.field final synthetic val$openGap:[I

.field final synthetic val$openReason:[I

.field final synthetic val$values:[J


# direct methods
.method constructor <init>([J[I[I[J[I[I[J[IJ[J)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 156
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;->val$lossSeq:[J

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;->val$lossKind:[I

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;->val$lossCause:[I

    iput-object p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;->val$open:[J

    iput-object p5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;->val$openEvent:[I

    iput-object p6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;->val$openReason:[I

    iput-object p7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;->val$openAge:[J

    iput-object p8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;->val$openGap:[I

    iput-wide p9, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;->val$now:J

    iput-object p11, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;->val$values:[J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    .line 157
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x8c

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v1, 0x0

    move v2, v1

    :goto_9
    const/16 v3, 0x2c

    const/4 v4, 0x4

    const/16 v5, 0x3a

    if-ge v2, v4, :cond_37

    if-eqz v2, :cond_15

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_15
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;->val$lossSeq:[J

    aget-wide v3, v3, v2

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;->val$lossKind:[I

    aget v4, v4, v2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;->val$lossCause:[I

    aget v4, v4, v2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 158
    :cond_37
    new-instance v2, Ljava/lang/StringBuilder;

    const/16 v6, 0xdc

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(I)V

    move v6, v1

    :goto_3f
    if-ge v6, v4, :cond_80

    if-eqz v6, :cond_46

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_46
    iget-object v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;->val$open:[J

    aget-wide v7, v7, v6

    invoke-virtual {v2, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;->val$openEvent:[I

    aget v8, v8, v6

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;->val$openReason:[I

    aget v8, v8, v6

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;->val$openAge:[J

    aget-wide v8, v8, v6

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;->val$openGap:[I

    aget v8, v8, v6

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v6, v6, 0x1

    goto :goto_3f

    .line 159
    :cond_80
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "v=3 mono="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;->val$now:J

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " ingress="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;->val$values:[J

    const/4 v6, 0x6

    aget-wide v5, v5, v6

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " metadata_ingress="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;->val$values:[J

    const/4 v6, 0x7

    aget-wide v5, v5, v6

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " chain_not_admitted="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;->val$values:[J

    aget-wide v5, v5, v1

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " last_not_admitted="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;->val$values:[J

    aget-wide v5, v3, v4

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " metadata_drop="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;->val$values:[J

    const/4 v5, 0x1

    aget-wide v5, v3, v5

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " registration_drop="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;->val$values:[J

    const/4 v5, 0x2

    aget-wide v5, v3, v5

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " projection_drop="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;->val$values:[J

    const/4 v5, 0x3

    aget-wide v5, v3, v5

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " errors="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;->val$values:[J

    const/16 v5, 0x8

    aget-wide v5, v3, v5

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " chain_loss="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;->val$values:[J

    const/16 v5, 0x9

    aget-wide v5, v3, v5

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " meta_loss="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;->val$values:[J

    const/16 v5, 0xa

    aget-wide v5, v3, v5

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " projection_loss="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;->val$values:[J

    const/16 v5, 0xb

    aget-wide v5, v3, v5

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " registration_loss="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;->val$values:[J

    const/16 v5, 0xc

    aget-wide v5, v3, v5

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " health_loss="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;->val$values:[J

    const/16 v5, 0xd

    aget-wide v5, v3, v5

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " loss_ring="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " loss_cursor="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;->val$values:[J

    const/4 v3, 0x5

    aget-wide v5, v1, v3

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " open="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " censored="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;->val$values:[J

    const/16 v2, 0xe

    aget-wide v1, v1, v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " projection_drop_seq="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;->val$values:[J

    const/16 v2, 0xf

    aget-wide v1, v1, v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " projection_drop_reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$5;->val$values:[J

    const/16 v2, 0x10

    aget-wide v1, v1, v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-wide/16 v1, 0x0

    const-string v3, "music_chain_health"

    invoke-static {v4, v1, v2, v3, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->chainWrite(IJLjava/lang/String;Ljava/lang/String;)V

    .line 160
    return-void
.end method
