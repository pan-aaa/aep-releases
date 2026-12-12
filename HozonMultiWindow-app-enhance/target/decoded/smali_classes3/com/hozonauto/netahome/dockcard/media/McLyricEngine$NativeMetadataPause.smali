.class public final Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;
.super Ljava/lang/Object;
.source "McLyricEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "NativeMetadataPause"
.end annotation


# instance fields
.field private final diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

.field private final expectedIngress:J

.field private final newPlayState:I

.field private final owner:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

.field private final positionMs:J

.field private final receivedMs:J

.field private final selection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field private final song:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;


# direct methods
.method private constructor <init>(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/LyricHost;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JJJI)V
    .registers 11

    .line 190
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 191
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->song:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->owner:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->selection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iput-wide p4, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->receivedMs:J

    .line 192
    iput-wide p6, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->positionMs:J

    iput-wide p8, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->expectedIngress:J

    .line 193
    iput p10, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->newPlayState:I

    .line 194
    invoke-static {p3}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 195
    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/LyricHost;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JJJILcom/hozonauto/netahome/dockcard/media/McLyricEngine$1;)V
    .registers 12

    .line 182
    invoke-direct/range {p0 .. p10}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;-><init>(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Lcom/hozonauto/netahome/dockcard/media/LyricHost;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JJJI)V

    return-void
.end method

.method static synthetic access$2000(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)Lcom/hozonauto/netahome/dockcard/media/LyricHost;
    .registers 1

    .line 182
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->owner:Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    return-object p0
.end method

.method static synthetic access$2100(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;
    .registers 1

    .line 182
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->selection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    return-object p0
.end method

.method static synthetic access$2200(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)J
    .registers 3

    .line 182
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->expectedIngress:J

    return-wide v0
.end method

.method static synthetic access$2300(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;
    .registers 1

    .line 182
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    return-object p0
.end method

.method static synthetic access$2400(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)J
    .registers 3

    .line 182
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->receivedMs:J

    return-wide v0
.end method

.method static synthetic access$2500(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;
    .registers 1

    .line 182
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->song:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    return-object p0
.end method

.method static synthetic access$2600(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)J
    .registers 3

    .line 182
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->positionMs:J

    return-wide v0
.end method

.method static synthetic access$2700(Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;)I
    .registers 1

    .line 182
    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;->newPlayState:I

    return p0
.end method
