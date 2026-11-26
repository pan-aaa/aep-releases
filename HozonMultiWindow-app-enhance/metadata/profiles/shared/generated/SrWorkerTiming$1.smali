.class Lcom/hozonauto/sr/util/SrWorkerTiming$1;
.super Ljava/lang/Object;
.source "SrWorkerTiming.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/sr/util/SrWorkerTiming;->wrap(Ljava/lang/Runnable;J)Ljava/lang/Runnable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$callbackNs:J

.field final synthetic val$original:Ljava/lang/Runnable;

.field final synthetic val$preparedNs:J


# direct methods
.method constructor <init>(JJLjava/lang/Runnable;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 12
    iput-wide p1, p0, Lcom/hozonauto/sr/util/SrWorkerTiming$1;->val$callbackNs:J

    iput-wide p3, p0, Lcom/hozonauto/sr/util/SrWorkerTiming$1;->val$preparedNs:J

    iput-object p5, p0, Lcom/hozonauto/sr/util/SrWorkerTiming$1;->val$original:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 14
    iget-wide v0, p0, Lcom/hozonauto/sr/util/SrWorkerTiming$1;->val$callbackNs:J

    iget-wide v2, p0, Lcom/hozonauto/sr/util/SrWorkerTiming$1;->val$preparedNs:J

    invoke-static {v0, v1, v2, v3}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssPerfWorker(JJ)J

    move-result-wide v0

    .line 15
    nop

    .line 17
    :try_start_9
    iget-object v2, p0, Lcom/hozonauto/sr/util/SrWorkerTiming$1;->val$original:Ljava/lang/Runnable;

    invoke-interface {v2}, Ljava/lang/Runnable;->run()V
    :try_end_e
    .catchall {:try_start_9 .. :try_end_e} :catchall_15

    .line 18
    nop

    .line 20
    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssPerfWorkerEnd(JZ)V

    .line 21
    nop

    .line 22
    return-void

    .line 20
    :catchall_15
    move-exception v2

    const/4 v3, 0x0

    invoke-static {v0, v1, v3}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssPerfWorkerEnd(JZ)V

    .line 21
    throw v2
.end method
