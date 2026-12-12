.class Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;
.super Ljava/lang/Object;
.source "FollowDiagnostics.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->chainTask(IJLjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$kind:I

.field final synthetic val$seq:J

.field final synthetic val$task:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/lang/Runnable;IJ)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 173
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$task:Ljava/lang/Runnable;

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$kind:I

    iput-wide p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$seq:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 174
    :try_start_0
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$task:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    goto :goto_16

    :catchall_6
    move-exception v0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->access$000()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$kind:I

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$seq:J

    const/4 v3, 0x2

    invoke-static {v0, v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->loss(IJI)V

    .line 175
    :goto_16
    return-void
.end method
