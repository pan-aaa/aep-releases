.class Lcom/hozonauto/bridge/MultiWindowInterface$Stub$Proxy;
.super Ljava/lang/Object;
.source "MultiWindowInterface.java"

# interfaces
.implements Lcom/hozonauto/bridge/MultiWindowInterface;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/bridge/MultiWindowInterface$Stub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Proxy"
.end annotation


# static fields
.field public static sDefaultImpl:Lcom/hozonauto/bridge/MultiWindowInterface;


# instance fields
.field private mRemote:Landroid/os/IBinder;


# direct methods
.method constructor <init>(Landroid/os/IBinder;)V
    .registers 2

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 130
    iput-object p1, p0, Lcom/hozonauto/bridge/MultiWindowInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 2

    .line 134
    iget-object v0, p0, Lcom/hozonauto/bridge/MultiWindowInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-object v0
.end method

.method public mapSendMsgToUnity(Ljava/lang/String;Lcom/hozonauto/bridge/bean/CarMapData;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 188
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 189
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.hozonauto.bridge.MultiWindowInterface"

    .line 191
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 192
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    const/4 v2, 0x0

    if-eqz p2, :cond_1b

    const/4 v3, 0x1

    .line 194
    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 195
    invoke-virtual {p2, v0, v2}, Lcom/hozonauto/bridge/bean/CarMapData;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_1e

    .line 198
    :cond_1b
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 200
    :goto_1e
    iget-object v3, p0, Lcom/hozonauto/bridge/MultiWindowInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v4, 0x3

    invoke-interface {v3, v4, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_3b

    .line 201
    invoke-static {}, Lcom/hozonauto/bridge/MultiWindowInterface$Stub;->getDefaultImpl()Lcom/hozonauto/bridge/MultiWindowInterface;

    move-result-object v2

    if-eqz v2, :cond_3b

    .line 202
    invoke-static {}, Lcom/hozonauto/bridge/MultiWindowInterface$Stub;->getDefaultImpl()Lcom/hozonauto/bridge/MultiWindowInterface;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Lcom/hozonauto/bridge/MultiWindowInterface;->mapSendMsgToUnity(Ljava/lang/String;Lcom/hozonauto/bridge/bean/CarMapData;)V
    :try_end_34
    .catchall {:try_start_8 .. :try_end_34} :catchall_45

    .line 208
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 209
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 205
    :cond_3b
    :try_start_3b
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_3e
    .catchall {:try_start_3b .. :try_end_3e} :catchall_45

    .line 208
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 209
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_45
    move-exception p1

    .line 208
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 209
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 210
    throw p1
.end method

.method public registerMultiWindowInterface(Ljava/lang/String;Lcom/hozonauto/bridge/MultiWindowCallback;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 214
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 215
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.hozonauto.bridge.MultiWindowInterface"

    .line 217
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 218
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    if-eqz p2, :cond_17

    .line 219
    invoke-interface {p2}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    goto :goto_18

    :cond_17
    const/4 v2, 0x0

    :goto_18
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 220
    iget-object v2, p0, Lcom/hozonauto/bridge/MultiWindowInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x4

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_39

    .line 221
    invoke-static {}, Lcom/hozonauto/bridge/MultiWindowInterface$Stub;->getDefaultImpl()Lcom/hozonauto/bridge/MultiWindowInterface;

    move-result-object v2

    if-eqz v2, :cond_39

    .line 222
    invoke-static {}, Lcom/hozonauto/bridge/MultiWindowInterface$Stub;->getDefaultImpl()Lcom/hozonauto/bridge/MultiWindowInterface;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Lcom/hozonauto/bridge/MultiWindowInterface;->registerMultiWindowInterface(Ljava/lang/String;Lcom/hozonauto/bridge/MultiWindowCallback;)V
    :try_end_32
    .catchall {:try_start_8 .. :try_end_32} :catchall_43

    .line 228
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 229
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 225
    :cond_39
    :try_start_39
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_3c
    .catchall {:try_start_39 .. :try_end_3c} :catchall_43

    .line 228
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 229
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_43
    move-exception p1

    .line 228
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 229
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 230
    throw p1
.end method

.method public sendMsgToUnity(Ljava/lang/String;Ljava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 142
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 143
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.hozonauto.bridge.MultiWindowInterface"

    .line 145
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 146
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 147
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 148
    iget-object v2, p0, Lcom/hozonauto/bridge/MultiWindowInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_31

    .line 149
    invoke-static {}, Lcom/hozonauto/bridge/MultiWindowInterface$Stub;->getDefaultImpl()Lcom/hozonauto/bridge/MultiWindowInterface;

    move-result-object v2

    if-eqz v2, :cond_31

    .line 150
    invoke-static {}, Lcom/hozonauto/bridge/MultiWindowInterface$Stub;->getDefaultImpl()Lcom/hozonauto/bridge/MultiWindowInterface;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Lcom/hozonauto/bridge/MultiWindowInterface;->sendMsgToUnity(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2a
    .catchall {:try_start_8 .. :try_end_2a} :catchall_3b

    .line 156
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 157
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 153
    :cond_31
    :try_start_31
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_34
    .catchall {:try_start_31 .. :try_end_34} :catchall_3b

    .line 156
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 157
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_3b
    move-exception p1

    .line 156
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 157
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 158
    throw p1
.end method

.method public vcSendMsgToUnity(Ljava/lang/String;Lcom/hozonauto/bridge/bean/CarSettingData;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 162
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 163
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.hozonauto.bridge.MultiWindowInterface"

    .line 165
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 166
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    const/4 v2, 0x0

    if-eqz p2, :cond_1b

    const/4 v3, 0x1

    .line 168
    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 169
    invoke-virtual {p2, v0, v2}, Lcom/hozonauto/bridge/bean/CarSettingData;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_1e

    .line 172
    :cond_1b
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 174
    :goto_1e
    iget-object v3, p0, Lcom/hozonauto/bridge/MultiWindowInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v4, 0x2

    invoke-interface {v3, v4, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_3b

    .line 175
    invoke-static {}, Lcom/hozonauto/bridge/MultiWindowInterface$Stub;->getDefaultImpl()Lcom/hozonauto/bridge/MultiWindowInterface;

    move-result-object v2

    if-eqz v2, :cond_3b

    .line 176
    invoke-static {}, Lcom/hozonauto/bridge/MultiWindowInterface$Stub;->getDefaultImpl()Lcom/hozonauto/bridge/MultiWindowInterface;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Lcom/hozonauto/bridge/MultiWindowInterface;->vcSendMsgToUnity(Ljava/lang/String;Lcom/hozonauto/bridge/bean/CarSettingData;)V
    :try_end_34
    .catchall {:try_start_8 .. :try_end_34} :catchall_45

    .line 182
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 183
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 179
    :cond_3b
    :try_start_3b
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_3e
    .catchall {:try_start_3b .. :try_end_3e} :catchall_45

    .line 182
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 183
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_45
    move-exception p1

    .line 182
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 183
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 184
    throw p1
.end method
