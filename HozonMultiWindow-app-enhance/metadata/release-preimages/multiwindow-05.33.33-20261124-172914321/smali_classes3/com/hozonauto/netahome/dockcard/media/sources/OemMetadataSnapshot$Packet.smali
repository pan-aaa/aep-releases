.class final Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;
.super Ljava/lang/Object;
.source "OemMetadataSnapshot.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Packet"
.end annotation


# instance fields
.field final at:J

.field final callback:Ljava/lang/Object;

.field final display:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

.field final id:I

.field final nativeOrder:J

.field final pause:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;

.field final rawPlaying:Z

.field revision:Ljava/lang/Object;

.field final sourceAuthority:Z

.field final stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field final traceSequence:J

.field final value:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/Object;ILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/Object;J)V
    .registers 21

    .line 341
    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-wide/from16 v6, p6

    invoke-direct/range {v0 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/Object;JLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;ZZJ)V

    .line 342
    return-void
.end method

.method constructor <init>(Ljava/lang/Object;Ljava/lang/Object;ILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/Object;JLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;ZZJ)V
    .registers 13

    .line 344
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 345
    iput-object p8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->display:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    iput-boolean p9, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->rawPlaying:Z

    iput-boolean p10, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->sourceAuthority:Z

    iput-wide p11, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->nativeOrder:J

    .line 346
    if-nez p8, :cond_12

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p8

    goto :goto_16

    :cond_12
    invoke-static {p8}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayReceived(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)J

    move-result-wide p8

    :goto_16
    iput-wide p8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->at:J

    .line 347
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->callback:Ljava/lang/Object;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->value:Ljava/lang/Object;

    iput p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    iput-object p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iput-object p5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->revision:Ljava/lang/Object;

    iput-wide p6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->traceSequence:J

    .line 348
    iget-wide p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->at:J

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {p2, p3, p4, p1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->captureNativeMetadataPause(Ljava/lang/Object;JLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->pause:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;

    .line 349
    return-void
.end method
