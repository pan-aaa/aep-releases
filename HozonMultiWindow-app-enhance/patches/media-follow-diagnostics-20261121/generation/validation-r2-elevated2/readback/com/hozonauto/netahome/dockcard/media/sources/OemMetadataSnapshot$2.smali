.class Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$2;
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

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 54
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$000()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    :try_start_5
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$100()Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$102(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;)Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;

    const/4 v2, 0x0

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$202(Z)Z

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_5 .. :try_end_12} :catchall_1e

    .line 55
    if-eqz v1, :cond_1d

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;->request:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;->value:Ljava/lang/Object;

    iget-boolean v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Result;->failed:Z

    invoke-virtual {v0, v2, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->deliver(Ljava/lang/Object;Z)V

    .line 56
    :cond_1d
    return-void

    .line 54
    :catchall_1e
    move-exception v1

    :try_start_1f
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_1f .. :try_end_20} :catchall_1e

    throw v1
.end method
