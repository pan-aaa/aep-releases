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

.field final id:I

.field final pause:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;

.field final revision:Ljava/lang/Object;

.field final stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field final traceSequence:J

.field final value:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/Object;ILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/Object;J)V
    .registers 10

    .line 176
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 173
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->at:J

    .line 177
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->callback:Ljava/lang/Object;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->value:Ljava/lang/Object;

    iput p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    iput-object p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iput-object p5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->revision:Ljava/lang/Object;

    iput-wide p6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->traceSequence:J

    .line 178
    iget-wide p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->at:J

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {p2, p3, p4, p1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->captureNativeMetadataPause(Ljava/lang/Object;JLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->pause:Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$NativeMetadataPause;

    .line 179
    return-void
.end method
