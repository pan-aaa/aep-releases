.class Lcom/hozonauto/maplibs/navi/manager/RemoteSurfaceManager$1;
.super Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks$Stub;
.source "RemoteSurfaceManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/maplibs/navi/manager/RemoteSurfaceManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/maplibs/navi/manager/RemoteSurfaceManager;


# direct methods
.method constructor <init>(Lcom/hozonauto/maplibs/navi/manager/RemoteSurfaceManager;)V
    .registers 2

    .line 48
    iput-object p1, p0, Lcom/hozonauto/maplibs/navi/manager/RemoteSurfaceManager$1;->this$0:Lcom/hozonauto/maplibs/navi/manager/RemoteSurfaceManager;

    invoke-direct {p0}, Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnectFailed(I)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    return-void
.end method

.method public onConnectSuccess()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 51
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/manager/RemoteSurfaceManager$1;->this$0:Lcom/hozonauto/maplibs/navi/manager/RemoteSurfaceManager;

    invoke-static {v0}, Lcom/hozonauto/maplibs/navi/manager/RemoteSurfaceManager;->access$000(Lcom/hozonauto/maplibs/navi/manager/RemoteSurfaceManager;)Lcom/hozonauto/maplibs/navi/manager/RemoteSurfaceManager$onRemoteViewStatusChangeListener;

    move-result-object v0

    if-eqz v0, :cond_12

    .line 52
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/manager/RemoteSurfaceManager$1;->this$0:Lcom/hozonauto/maplibs/navi/manager/RemoteSurfaceManager;

    invoke-static {v0}, Lcom/hozonauto/maplibs/navi/manager/RemoteSurfaceManager;->access$000(Lcom/hozonauto/maplibs/navi/manager/RemoteSurfaceManager;)Lcom/hozonauto/maplibs/navi/manager/RemoteSurfaceManager$onRemoteViewStatusChangeListener;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/hozonauto/maplibs/navi/manager/RemoteSurfaceManager$onRemoteViewStatusChangeListener;->onVisible(Z)V

    :cond_12
    return-void
.end method
