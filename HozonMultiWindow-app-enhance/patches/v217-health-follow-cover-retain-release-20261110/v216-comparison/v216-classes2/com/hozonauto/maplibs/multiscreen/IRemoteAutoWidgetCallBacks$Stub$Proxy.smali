.class Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks$Stub$Proxy;
.super Ljava/lang/Object;
.source "IRemoteAutoWidgetCallBacks.java"

# interfaces
.implements Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks$Stub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Proxy"
.end annotation


# static fields
.field public static sDefaultImpl:Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;


# instance fields
.field private mRemote:Landroid/os/IBinder;


# direct methods
.method constructor <init>(Landroid/os/IBinder;)V
    .registers 2

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    iput-object p1, p0, Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 2

    .line 92
    iget-object v0, p0, Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-object v0
.end method

.method public onConnectFailed(I)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 118
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 119
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.hozonauto.maplibs.multiscreen.IRemoteAutoWidgetCallBacks"

    .line 121
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 122
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 123
    iget-object v2, p0, Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_2e

    .line 124
    invoke-static {}, Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks$Stub;->getDefaultImpl()Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;

    move-result-object v2

    if-eqz v2, :cond_2e

    .line 125
    invoke-static {}, Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks$Stub;->getDefaultImpl()Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;

    move-result-object v2

    invoke-interface {v2, p1}, Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;->onConnectFailed(I)V
    :try_end_27
    .catchall {:try_start_8 .. :try_end_27} :catchall_38

    .line 131
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 132
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 128
    :cond_2e
    :try_start_2e
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_31
    .catchall {:try_start_2e .. :try_end_31} :catchall_38

    .line 131
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 132
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_38
    move-exception p1

    .line 131
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 132
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 133
    throw p1
.end method

.method public onConnectSuccess()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 100
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 101
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.hozonauto.maplibs.multiscreen.IRemoteAutoWidgetCallBacks"

    .line 103
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 104
    iget-object v2, p0, Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_2b

    .line 105
    invoke-static {}, Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks$Stub;->getDefaultImpl()Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;

    move-result-object v2

    if-eqz v2, :cond_2b

    .line 106
    invoke-static {}, Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks$Stub;->getDefaultImpl()Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;

    move-result-object v2

    invoke-interface {v2}, Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;->onConnectSuccess()V
    :try_end_24
    .catchall {:try_start_8 .. :try_end_24} :catchall_35

    .line 112
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 113
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 109
    :cond_2b
    :try_start_2b
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_2e
    .catchall {:try_start_2b .. :try_end_2e} :catchall_35

    .line 112
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 113
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_35
    move-exception v2

    .line 112
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 113
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 114
    throw v2
.end method
