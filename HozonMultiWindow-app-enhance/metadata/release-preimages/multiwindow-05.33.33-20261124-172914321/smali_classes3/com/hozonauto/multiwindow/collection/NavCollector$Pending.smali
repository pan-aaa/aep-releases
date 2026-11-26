.class final Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;
.super Ljava/lang/Object;
.source "NavCollector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/collection/NavCollector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Pending"
.end annotation


# instance fields
.field final callbackMs:J

.field final gateEpoch:J

.field final generation:J

.field final healthOnly:Z

.field final record:Ljava/lang/String;

.field final sequence:J

.field final valid:Z


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/collection/NavSnapshot;Ljava/lang/String;)V
    .registers 5

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    iput-object p2, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->record:Ljava/lang/String;

    iget-wide v0, p1, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->generation:J

    iput-wide v0, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->generation:J

    iget-wide v0, p1, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->callbackMs:J

    iput-wide v0, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->callbackMs:J

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->valid()Z

    move-result p2

    iput-boolean p2, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->valid:Z

    .line 54
    iget-wide v0, p1, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->sequence:J

    iput-wide v0, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->sequence:J

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->healthOnly:Z

    .line 55
    iget-wide p1, p1, Lcom/hozonauto/multiwindow/collection/NavSnapshot;->gateEpoch:J

    iput-wide p1, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->gateEpoch:J

    .line 56
    return-void
.end method

.method constructor <init>(Ljava/lang/String;JJ)V
    .registers 6

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iput-object p1, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->record:Ljava/lang/String;

    iput-wide p2, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->generation:J

    iput-wide p4, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->callbackMs:J

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->valid:Z

    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->sequence:J

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->healthOnly:Z

    .line 59
    const-wide/16 p1, -0x1

    iput-wide p1, p0, Lcom/hozonauto/multiwindow/collection/NavCollector$Pending;->gateEpoch:J

    .line 60
    return-void
.end method
