.class final Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;
.super Ljava/lang/Object;
.source "McLyricEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PausedDisplay"
.end annotation


# instance fields
.field final diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

.field final document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

.field final host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

.field final ingress:J

.field final owner:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

.field final positionMs:J

.field final progressMs:J

.field final sample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

.field final selection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field final track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V
    .registers 6

    .line 782
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 783
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;->owner:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$100()Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$000()Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;->host:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    .line 784
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$2900()Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;->document:Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;->sample:Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;->selection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 785
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 786
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$200()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;->ingress:J

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$3000()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;->progressMs:J

    iput-wide p4, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$PausedDisplay;->positionMs:J

    .line 787
    return-void
.end method
