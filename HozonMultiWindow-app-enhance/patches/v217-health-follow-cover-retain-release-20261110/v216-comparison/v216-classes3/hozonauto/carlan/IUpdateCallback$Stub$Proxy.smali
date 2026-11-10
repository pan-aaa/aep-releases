.class Lhozonauto/carlan/IUpdateCallback$Stub$Proxy;
.super Ljava/lang/Object;
.source "IUpdateCallback.java"

# interfaces
.implements Lhozonauto/carlan/IUpdateCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lhozonauto/carlan/IUpdateCallback$Stub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Proxy"
.end annotation


# static fields
.field public static sDefaultImpl:Lhozonauto/carlan/IUpdateCallback;


# instance fields
.field private mRemote:Landroid/os/IBinder;


# direct methods
.method constructor <init>(Landroid/os/IBinder;)V
    .registers 2

    .line 113
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 114
    iput-object p1, p0, Lhozonauto/carlan/IUpdateCallback$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 2

    .line 118
    iget-object v0, p0, Lhozonauto/carlan/IUpdateCallback$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-object v0
.end method

.method public onDownLoadStatuschanged(I)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 126
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    :try_start_4
    const-string v1, "hozonauto.carlan.IUpdateCallback"

    .line 128
    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 129
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 130
    iget-object v1, p0, Lhozonauto/carlan/IUpdateCallback$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-interface {v1, v3, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    if-nez v1, :cond_27

    .line 131
    invoke-static {}, Lhozonauto/carlan/IUpdateCallback$Stub;->getDefaultImpl()Lhozonauto/carlan/IUpdateCallback;

    move-result-object v1

    if-eqz v1, :cond_27

    .line 132
    invoke-static {}, Lhozonauto/carlan/IUpdateCallback$Stub;->getDefaultImpl()Lhozonauto/carlan/IUpdateCallback;

    move-result-object v1

    invoke-interface {v1, p1}, Lhozonauto/carlan/IUpdateCallback;->onDownLoadStatuschanged(I)V
    :try_end_23
    .catchall {:try_start_4 .. :try_end_23} :catchall_2b

    .line 137
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :cond_27
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_2b
    move-exception p1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 138
    throw p1
.end method

.method public onResetFactoryStatusChanged(I)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 176
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    :try_start_4
    const-string v1, "hozonauto.carlan.IUpdateCallback"

    .line 178
    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 179
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 180
    iget-object v1, p0, Lhozonauto/carlan/IUpdateCallback$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x5

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-interface {v1, v2, v0, v3, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    if-nez v1, :cond_28

    .line 181
    invoke-static {}, Lhozonauto/carlan/IUpdateCallback$Stub;->getDefaultImpl()Lhozonauto/carlan/IUpdateCallback;

    move-result-object v1

    if-eqz v1, :cond_28

    .line 182
    invoke-static {}, Lhozonauto/carlan/IUpdateCallback$Stub;->getDefaultImpl()Lhozonauto/carlan/IUpdateCallback;

    move-result-object v1

    invoke-interface {v1, p1}, Lhozonauto/carlan/IUpdateCallback;->onResetFactoryStatusChanged(I)V
    :try_end_24
    .catchall {:try_start_4 .. :try_end_24} :catchall_2c

    .line 187
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :cond_28
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_2c
    move-exception p1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 188
    throw p1
.end method

.method public onUpdateProgressChanged(II)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 142
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    :try_start_4
    const-string v1, "hozonauto.carlan.IUpdateCallback"

    .line 144
    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 145
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 146
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 147
    iget-object v1, p0, Lhozonauto/carlan/IUpdateCallback$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x3

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-interface {v1, v2, v0, v3, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    if-nez v1, :cond_2b

    .line 148
    invoke-static {}, Lhozonauto/carlan/IUpdateCallback$Stub;->getDefaultImpl()Lhozonauto/carlan/IUpdateCallback;

    move-result-object v1

    if-eqz v1, :cond_2b

    .line 149
    invoke-static {}, Lhozonauto/carlan/IUpdateCallback$Stub;->getDefaultImpl()Lhozonauto/carlan/IUpdateCallback;

    move-result-object v1

    invoke-interface {v1, p1, p2}, Lhozonauto/carlan/IUpdateCallback;->onUpdateProgressChanged(II)V
    :try_end_27
    .catchall {:try_start_4 .. :try_end_27} :catchall_2f

    .line 154
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :cond_2b
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_2f
    move-exception p1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 155
    throw p1
.end method

.method public onUpdateStatusChanged(II)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 159
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    :try_start_4
    const-string v1, "hozonauto.carlan.IUpdateCallback"

    .line 161
    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 162
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 163
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 164
    iget-object v1, p0, Lhozonauto/carlan/IUpdateCallback$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x4

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-interface {v1, v2, v0, v3, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    if-nez v1, :cond_2b

    .line 165
    invoke-static {}, Lhozonauto/carlan/IUpdateCallback$Stub;->getDefaultImpl()Lhozonauto/carlan/IUpdateCallback;

    move-result-object v1

    if-eqz v1, :cond_2b

    .line 166
    invoke-static {}, Lhozonauto/carlan/IUpdateCallback$Stub;->getDefaultImpl()Lhozonauto/carlan/IUpdateCallback;

    move-result-object v1

    invoke-interface {v1, p1, p2}, Lhozonauto/carlan/IUpdateCallback;->onUpdateStatusChanged(II)V
    :try_end_27
    .catchall {:try_start_4 .. :try_end_27} :catchall_2f

    .line 171
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :cond_2b
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_2f
    move-exception p1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 172
    throw p1
.end method
