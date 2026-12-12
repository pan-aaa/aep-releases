.class Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlDiagnostics$2;
.super Ljava/lang/Object;
.source "NetaControlDiagnostics.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JJJILcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$row:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 44
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlDiagnostics$2;->val$row:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 45
    :try_start_0
    const-string v0, "neta_control"

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlDiagnostics$2;->val$row:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_8

    goto :goto_10

    :catchall_8
    move-exception v0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlDiagnostics;->access$000()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 46
    :goto_10
    return-void
.end method
