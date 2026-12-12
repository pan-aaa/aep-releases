.class Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;
.super Ljava/lang/Object;
.source "FollowDiagnostics.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->append(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$row:Ljava/lang/String;

.field final synthetic val$tag:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 178
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$tag:Ljava/lang/String;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$row:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 179
    :try_start_0
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$tag:Ljava/lang/String;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics$2;->val$row:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_8

    .line 180
    goto :goto_10

    :catchall_8
    move-exception v0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->access$000()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 181
    :goto_10
    return-void
.end method
