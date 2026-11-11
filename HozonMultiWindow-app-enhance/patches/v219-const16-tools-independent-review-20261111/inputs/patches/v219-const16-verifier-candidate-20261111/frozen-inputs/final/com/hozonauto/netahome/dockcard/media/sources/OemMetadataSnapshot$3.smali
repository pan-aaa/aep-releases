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

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 45
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$000()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    :try_start_5
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$300()Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$302(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;)Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;

    const/4 v2, 0x0

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$402(Z)Z

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_5 .. :try_end_12} :catchall_52

    .line 46
    if-eqz v1, :cond_51

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_51

    iget v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->allowOemMetadata(I)Z

    move-result v0

    if-eqz v0, :cond_51

    .line 47
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->at:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0xbb8

    cmp-long v0, v2, v4

    if-lez v0, :cond_32

    goto :goto_51

    .line 48
    :cond_32
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$000()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    :try_start_37
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$500()[Ljava/lang/Object;

    move-result-object v2

    iget v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->id:I

    aget-object v2, v2, v3

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->revision:Ljava/lang/Object;

    if-eq v2, v3, :cond_45

    monitor-exit v0

    return-void

    :cond_45
    monitor-exit v0
    :try_end_46
    .catchall {:try_start_37 .. :try_end_46} :catchall_4e

    .line 49
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->callback:Ljava/lang/Object;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;->value:Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$600(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 50
    return-void

    .line 48
    :catchall_4e
    move-exception v1

    :try_start_4f
    monitor-exit v0
    :try_end_50
    .catchall {:try_start_4f .. :try_end_50} :catchall_4e

    throw v1

    .line 47
    :cond_51
    :goto_51
    return-void

    .line 45
    :catchall_52
    move-exception v1

    :try_start_53
    monitor-exit v0
    :try_end_54
    .catchall {:try_start_53 .. :try_end_54} :catchall_52

    throw v1
.end method
