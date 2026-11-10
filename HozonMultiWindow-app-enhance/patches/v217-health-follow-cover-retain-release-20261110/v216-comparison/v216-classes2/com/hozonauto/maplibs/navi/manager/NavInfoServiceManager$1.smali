.class Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;
.super Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Stub;
.source "NavInfoServiceManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;->onInit(Landroid/os/IBinder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;


# direct methods
.method constructor <init>(Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;)V
    .registers 2

    .line 50
    iput-object p1, p0, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;->this$0:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;

    invoke-direct {p0}, Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic lambda$onCardStatusChanged$2$NavInfoServiceManager$1(I)V
    .registers 4

    .line 82
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;->this$0:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;

    invoke-static {v0}, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;->access$000(Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/maplibs/navi/listener/ITbtInfoListener;

    .line 83
    invoke-interface {v1, p1}, Lcom/hozonauto/maplibs/navi/listener/ITbtInfoListener;->onCardStatusChanged(I)V

    goto :goto_a

    :cond_1a
    return-void
.end method

.method public synthetic lambda$onHighWayInfo$4$NavInfoServiceManager$1(Lcom/hozonauto/maplibs/navinfo/NeHighInfo;)V
    .registers 4

    .line 106
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;->this$0:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;

    invoke-static {v0}, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;->access$000(Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/maplibs/navi/listener/ITbtInfoListener;

    .line 107
    invoke-interface {v1, p1}, Lcom/hozonauto/maplibs/navi/listener/ITbtInfoListener;->onHighWayInfo(Lcom/hozonauto/maplibs/navinfo/NeHighInfo;)V

    goto :goto_a

    :cond_1a
    return-void
.end method

.method public synthetic lambda$onLaneInfo$1$NavInfoServiceManager$1(Lcom/hozonauto/maplibs/navinfo/LaneInfo;)V
    .registers 4

    .line 70
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;->this$0:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;

    invoke-static {v0}, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;->access$000(Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/maplibs/navi/listener/ITbtInfoListener;

    .line 71
    invoke-interface {v1, p1}, Lcom/hozonauto/maplibs/navi/listener/ITbtInfoListener;->onUpdateLaneInfo(Lcom/hozonauto/maplibs/navinfo/LaneInfo;)V

    goto :goto_a

    :cond_1a
    return-void
.end method

.method public synthetic lambda$onNePointInfo$5$NavInfoServiceManager$1(Lcom/hozonauto/maplibs/navinfo/NePointInfo;)V
    .registers 4

    .line 118
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;->this$0:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;

    invoke-static {v0}, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;->access$000(Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/maplibs/navi/listener/ITbtInfoListener;

    .line 119
    invoke-interface {v1, p1}, Lcom/hozonauto/maplibs/navi/listener/ITbtInfoListener;->onNePointInfo(Lcom/hozonauto/maplibs/navinfo/NePointInfo;)V

    goto :goto_a

    :cond_1a
    return-void
.end method

.method public synthetic lambda$onSignalInfo$6$NavInfoServiceManager$1(II)V
    .registers 5

    .line 130
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;->this$0:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;

    invoke-static {v0}, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;->access$000(Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/maplibs/navi/listener/ITbtInfoListener;

    .line 131
    invoke-interface {v1, p1, p2}, Lcom/hozonauto/maplibs/navi/listener/ITbtInfoListener;->onSignalInfo(II)V

    goto :goto_a

    :cond_1a
    return-void
.end method

.method public synthetic lambda$onSpeedLimit$3$NavInfoServiceManager$1(IZI)V
    .registers 6

    .line 94
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;->this$0:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;

    invoke-static {v0}, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;->access$000(Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/maplibs/navi/listener/ITbtInfoListener;

    .line 95
    invoke-interface {v1, p1, p2, p3}, Lcom/hozonauto/maplibs/navi/listener/ITbtInfoListener;->onSpeedLimit(IZI)V

    goto :goto_a

    :cond_1a
    return-void
.end method

.method public synthetic lambda$onTbtInfo$0$NavInfoServiceManager$1(Lcom/hozonauto/maplibs/navinfo/TbtInfo;)V
    .registers 4

    .line 57
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;->this$0:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;

    invoke-static {v0}, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;->access$000(Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/maplibs/navi/listener/ITbtInfoListener;

    .line 58
    invoke-interface {v1, p1}, Lcom/hozonauto/maplibs/navi/listener/ITbtInfoListener;->onUpdateTbtInfo(Lcom/hozonauto/maplibs/navinfo/TbtInfo;)V

    goto :goto_a

    :cond_1a
    return-void
.end method

.method public onCardStatusChanged(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 78
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;->this$0:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;

    invoke-static {v0}, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;->access$000(Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    .line 81
    :cond_d
    new-instance v0, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$4pT1PVOrsry_XOsROreFvIXMYlk;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$4pT1PVOrsry_XOsROreFvIXMYlk;-><init>(Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;I)V

    invoke-static {v0}, Lcom/hozonauto/maplibs/utils/ThreadUtils;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onHighWayInfo(Lcom/hozonauto/maplibs/navinfo/NeHighInfo;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 102
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;->this$0:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;

    invoke-static {v0}, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;->access$000(Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    .line 105
    :cond_d
    new-instance v0, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$A3RO0a9LNKjP68YOaMvAyvI7xC4;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$A3RO0a9LNKjP68YOaMvAyvI7xC4;-><init>(Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;Lcom/hozonauto/maplibs/navinfo/NeHighInfo;)V

    invoke-static {v0}, Lcom/hozonauto/maplibs/utils/ThreadUtils;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onLaneInfo(Lcom/hozonauto/maplibs/navinfo/LaneInfo;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 66
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;->this$0:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;

    invoke-static {v0}, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;->access$000(Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    .line 69
    :cond_d
    new-instance v0, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$yKgh-_1NTXwnKaBorXyFxM9RBYI;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$yKgh-_1NTXwnKaBorXyFxM9RBYI;-><init>(Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;Lcom/hozonauto/maplibs/navinfo/LaneInfo;)V

    invoke-static {v0}, Lcom/hozonauto/maplibs/utils/ThreadUtils;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onNePointInfo(Lcom/hozonauto/maplibs/navinfo/NePointInfo;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 114
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;->this$0:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;

    invoke-static {v0}, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;->access$000(Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    .line 117
    :cond_d
    new-instance v0, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$kOG0Imn5WVEjAloJZ-ZG3mcY3nM;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$kOG0Imn5WVEjAloJZ-ZG3mcY3nM;-><init>(Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;Lcom/hozonauto/maplibs/navinfo/NePointInfo;)V

    invoke-static {v0}, Lcom/hozonauto/maplibs/utils/ThreadUtils;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onSignalInfo(II)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 126
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;->this$0:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;

    invoke-static {v0}, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;->access$000(Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    .line 129
    :cond_d
    new-instance v0, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$TV9AIjeA-TRBCTaTgPozwCmjE0Q;

    invoke-direct {v0, p0, p1, p2}, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$TV9AIjeA-TRBCTaTgPozwCmjE0Q;-><init>(Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;II)V

    invoke-static {v0}, Lcom/hozonauto/maplibs/utils/ThreadUtils;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onSpeedLimit(IZI)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 90
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;->this$0:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;

    invoke-static {v0}, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;->access$000(Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    .line 93
    :cond_d
    new-instance v0, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$GpQB3YpdbDMwxpbb5mvcZ_sgq0A;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$GpQB3YpdbDMwxpbb5mvcZ_sgq0A;-><init>(Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;IZI)V

    invoke-static {v0}, Lcom/hozonauto/maplibs/utils/ThreadUtils;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onTbtInfo(Lcom/hozonauto/maplibs/navinfo/TbtInfo;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 53
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;->this$0:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;

    invoke-static {v0}, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;->access$000(Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    .line 56
    :cond_d
    new-instance v0, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$KcnNDOcbcMQE6IImW8qGNZEIHcU;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/maplibs/navi/manager/-$$Lambda$NavInfoServiceManager$1$KcnNDOcbcMQE6IImW8qGNZEIHcU;-><init>(Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;Lcom/hozonauto/maplibs/navinfo/TbtInfo;)V

    invoke-static {v0}, Lcom/hozonauto/maplibs/utils/ThreadUtils;->post(Ljava/lang/Runnable;)V

    return-void
.end method
