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

    .line 364
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 12

    .line 366
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$000()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 367
    :try_start_5
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$900()Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    move-result-object v0

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    if-eq v0, v2, :cond_f

    monitor-exit v1

    return-void

    .line 368
    :cond_f
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    const/4 v2, 0x1

    iput-boolean v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->expired:Z

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$902(Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;)Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$1000()Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->getQueue()Ljava/util/concurrent/BlockingQueue;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->clear()V

    .line 369
    monitor-exit v1
    :try_end_24
    .catchall {:try_start_5 .. :try_end_24} :catchall_4f

    .line 370
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    iget-wide v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->traceSequence:J

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget-wide v3, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget v7, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    iget-object v8, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    iget-wide v9, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->at:J

    const/16 v5, 0xd

    const/4 v6, 0x1

    invoke-static/range {v1 .. v10}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->access$1100(JJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    .line 371
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot$Request;->notice:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    const/16 v1, 0x1b

    const/4 v2, 0x0

    invoke-static {v1, v0, v2, v2, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    .line 372
    return-void

    .line 369
    :catchall_4f
    move-exception v0

    :try_start_50
    monitor-exit v1
    :try_end_51
    .catchall {:try_start_50 .. :try_end_51} :catchall_4f

    throw v0
.end method
