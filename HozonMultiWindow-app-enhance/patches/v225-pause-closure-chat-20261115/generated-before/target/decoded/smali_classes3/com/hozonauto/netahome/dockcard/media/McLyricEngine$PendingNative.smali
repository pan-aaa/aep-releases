.class final Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;
.super Ljava/lang/Object;
.source "McLyricEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PendingNative"
.end annotation


# instance fields
.field final diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

.field final document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

.field final identity:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

.field final index:I

.field final receivedMs:J

.field final revision:J

.field final selection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;JLcom/hozonauto/netahome/dockcard/media/LyricDocument;I)V
    .registers 7

    .line 751
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 745
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->selection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 746
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->selection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 752
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->identity:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iput-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->revision:J

    iput-object p4, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    iput p5, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->index:I

    .line 753
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PendingNative;->receivedMs:J

    .line 754
    return-void
.end method
