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
    .registers 4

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
    .catchall {:try_start_5 .. :try_end_12} :catchall_16

    .line 46
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$500(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Packet;)V

    .line 47
    return-void

    .line 45
    :catchall_16
    move-exception v1

    :try_start_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_17 .. :try_end_18} :catchall_16

    throw v1
.end method
