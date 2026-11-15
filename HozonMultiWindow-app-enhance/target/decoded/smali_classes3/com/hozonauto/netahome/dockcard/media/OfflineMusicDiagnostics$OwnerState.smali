.class final Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;
.super Ljava/lang/Object;
.source "OfflineMusicDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "OwnerState"
.end annotation


# instance fields
.field final cause:I

.field final pending:I

.field final record:I

.field final revision:J

.field final route:I

.field final ticket:J


# direct methods
.method constructor <init>(JJIIII)V
    .registers 9

    .line 247
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 248
    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;->revision:J

    iput-wide p3, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;->ticket:J

    iput p5, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;->cause:I

    .line 249
    iput p6, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;->route:I

    iput p7, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;->record:I

    iput p8, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;->pending:I

    .line 250
    return-void
.end method


# virtual methods
.method fields(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Ljava/lang/String;
    .registers 5

    .line 252
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " desktop_epoch="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->desktop:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " card_epoch="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->card:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " owner_revision="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;->revision:J

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " owner_ticket="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;->ticket:J

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " owner_cause="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;->cause:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " owner_route="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;->route:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " owner_record="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;->record:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " owner_pending="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;->pending:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
