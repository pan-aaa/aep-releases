.class final Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;
.super Ljava/lang/Object;
.source "RouteChainDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Chain"
.end annotation


# instance fields
.field at:J

.field card:J

.field catalog:I

.field censored:I

.field connection:J

.field desktop:J

.field final dt:[J

.field endConnection:J

.field endSelected:I

.field endSelection:J

.field explicit:J

.field follower:I

.field gap:I

.field gapAt:J

.field joined:I

.field lastAt:J

.field lastEvent:I

.field lastReason:I

.field latest:I

.field mask:J

.field origin:I

.field playing:I

.field final reason:[I

.field registration:J

.field registrationState:I

.field reused:I

.field root:I

.field selected:I

.field selection:J

.field seq:J

.field sessions:I

.field snapshotParent:J

.field snapshotSeq:J

.field source:I

.field terminal:I

.field workerEarly:I


# direct methods
.method constructor <init>(JIJ)V
    .registers 10

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->explicit:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->selection:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->connection:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->card:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->desktop:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->registration:J

    .line 23
    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->endSelection:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->endConnection:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->snapshotSeq:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->snapshotParent:J

    .line 24
    const/16 v2, 0xe

    new-array v3, v2, [I

    iput-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->reason:[I

    new-array v3, v2, [J

    iput-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->dt:[J

    .line 25
    const/4 v3, -0x1

    iput v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->selected:I

    iput v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->endSelected:I

    iput v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->terminal:I

    iput v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->origin:I

    iput v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->latest:I

    iput v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->sessions:I

    iput v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->playing:I

    iput v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->catalog:I

    iput v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->joined:I

    .line 26
    iput v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->root:I

    iput v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->follower:I

    .line 27
    iput v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->registrationState:I

    iput v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->reused:I

    .line 28
    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->seq:J

    iput p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->source:I

    iput-wide p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->lastAt:J

    iput-wide p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->at:J

    const/4 p1, 0x0

    :goto_47
    if-ge p1, v2, :cond_54

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->reason:[I

    aput v3, p2, p1

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics$Chain;->dt:[J

    aput-wide v0, p2, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_47

    :cond_54
    return-void
.end method
