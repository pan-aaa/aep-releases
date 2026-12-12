.class final Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;
.super Ljava/lang/Object;
.source "McLyricEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PendingState"
.end annotation


# instance fields
.field final identity:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

.field final playing:Z

.field final positionMs:J

.field final receivedMs:J

.field final revision:J

.field final selection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field final source:I


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;IZ)V
    .registers 5

    .line 758
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 753
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->selection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 759
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->identity:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->source:I

    iput-boolean p3, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->playing:Z

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$300()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->revision:J

    .line 760
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->receivedMs:J

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$2800()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingState;->positionMs:J

    .line 761
    return-void
.end method
