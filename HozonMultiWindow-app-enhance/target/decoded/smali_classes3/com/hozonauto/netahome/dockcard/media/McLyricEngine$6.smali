.class Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$6;
.super Ljava/lang/Object;
.source "McLyricEngine.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->guardProgressTask(Ljava/lang/Runnable;)Ljava/lang/Runnable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$identity:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

.field final synthetic val$original:Ljava/lang/Runnable;

.field final synthetic val$receivedMs:J

.field final synthetic val$revision:J


# direct methods
.method constructor <init>(JLcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;Ljava/lang/Runnable;J)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 282
    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$6;->val$revision:J

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$6;->val$identity:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iput-object p4, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$6;->val$original:Ljava/lang/Runnable;

    iput-wide p5, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$6;->val$receivedMs:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 285
    :try_start_0
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$6;->val$revision:J

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$300()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-eqz v0, :cond_f

    return-void

    .line 286
    :cond_f
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$000()Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    move-result-object v0

    if-nez v0, :cond_1f

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$6;->val$identity:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-nez v0, :cond_1e

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$6;->val$original:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_1e
    return-void

    .line 287
    :cond_1f
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$700()V

    .line 291
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$6;->val$identity:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$100()Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v1

    if-ne v0, v1, :cond_4d

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$6;->val$revision:J

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$300()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_4d

    .line 292
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$6;->val$receivedMs:J

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$2702(J)J
    :try_end_3d
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_3d} :catch_50
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_3d} :catch_4e

    .line 293
    const-wide/16 v0, -0x1

    :try_start_3f
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$6;->val$original:Ljava/lang/Runnable;

    invoke-interface {v2}, Ljava/lang/Runnable;->run()V
    :try_end_44
    .catchall {:try_start_3f .. :try_end_44} :catchall_48

    :try_start_44
    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$2702(J)J

    goto :goto_4d

    :catchall_48
    move-exception v2

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$2702(J)J

    throw v2
    :try_end_4d
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_44 .. :try_end_4d} :catch_50
    .catch Ljava/lang/RuntimeException; {:try_start_44 .. :try_end_4d} :catch_4e

    .line 295
    :cond_4d
    :goto_4d
    goto :goto_56

    :catch_4e
    move-exception v0

    goto :goto_51

    :catch_50
    move-exception v0

    :goto_51
    const-string v1, "progress_delivery"

    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->diagnostic(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 296
    :goto_56
    return-void
.end method
