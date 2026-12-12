.class Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request$1;
.super Ljava/lang/Object;
.source "OemMetadataSnapshot.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;)V
    .registers 2

    .line 153
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 155
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$000()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 156
    :try_start_5
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$600()Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    if-eq v1, v2, :cond_f

    monitor-exit v0

    return-void

    .line 157
    :cond_f
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->expired:Z

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$602(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;)Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$700()Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/ThreadPoolExecutor;->getQueue()Ljava/util/concurrent/BlockingQueue;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/concurrent/BlockingQueue;->clear()V

    .line 158
    monitor-exit v0
    :try_end_24
    .catchall {:try_start_5 .. :try_end_24} :catchall_31

    .line 159
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    const/16 v1, 0x1b

    const/4 v2, 0x0

    invoke-static {v1, v0, v2, v2, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    .line 160
    return-void

    .line 158
    :catchall_31
    move-exception v1

    :try_start_32
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_32 .. :try_end_33} :catchall_31

    throw v1
.end method
