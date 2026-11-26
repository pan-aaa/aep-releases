.class Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$3;
.super Ljava/lang/Object;
.source "OemMetadataSnapshot.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 72
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$000()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 73
    :try_start_5
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$300()Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$302(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;)Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    const/4 v2, 0x0

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$402(Z)Z

    .line 74
    if-eqz v1, :cond_42

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->display:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    if-eqz v2, :cond_42

    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->nativeOrder:J

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$500()[J

    move-result-object v4

    iget v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    aget-wide v4, v4, v5

    cmp-long v2, v2, v4

    if-nez v2, :cond_42

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->revision:Ljava/lang/Object;

    .line 75
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$600()[Ljava/lang/Object;

    move-result-object v3

    iget v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    aget-object v3, v3, v4

    if-ne v2, v3, :cond_42

    .line 78
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->revision:Ljava/lang/Object;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$600()[Ljava/lang/Object;

    move-result-object v2

    iget v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->revision:Ljava/lang/Object;

    aput-object v4, v2, v3

    .line 80
    :cond_42
    monitor-exit v0
    :try_end_43
    .catchall {:try_start_5 .. :try_end_43} :catchall_47

    .line 81
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$700(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;)V

    .line 82
    return-void

    .line 80
    :catchall_47
    move-exception v1

    :try_start_48
    monitor-exit v0
    :try_end_49
    .catchall {:try_start_48 .. :try_end_49} :catchall_47

    throw v1
.end method
