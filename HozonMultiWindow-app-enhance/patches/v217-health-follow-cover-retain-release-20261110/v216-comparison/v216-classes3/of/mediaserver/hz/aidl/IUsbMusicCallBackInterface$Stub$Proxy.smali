.class Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface$Stub$Proxy;
.super Ljava/lang/Object;
.source "IUsbMusicCallBackInterface.java"

# interfaces
.implements Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface$Stub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Proxy"
.end annotation


# static fields
.field public static sDefaultImpl:Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;


# instance fields
.field private mRemote:Landroid/os/IBinder;


# direct methods
.method constructor <init>(Landroid/os/IBinder;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "remote"
        }
    .end annotation

    .line 186
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 187
    iput-object p1, p0, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 2

    .line 191
    iget-object v0, p0, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-object v0
.end method

.method public onActionFeedBack(IILjava/lang/String;I)V
    .registers 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "actionType",
            "resultCode",
            "content",
            "controlType"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 317
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 318
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "of.mediaserver.hz.aidl.IUsbMusicCallBackInterface"

    .line 320
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 321
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 322
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 323
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 324
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 325
    iget-object v2, p0, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x5

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_37

    .line 326
    invoke-static {}, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;

    move-result-object v2

    if-eqz v2, :cond_37

    .line 327
    invoke-static {}, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;

    move-result-object v2

    invoke-interface {v2, p1, p2, p3, p4}, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;->onActionFeedBack(IILjava/lang/String;I)V
    :try_end_30
    .catchall {:try_start_8 .. :try_end_30} :catchall_41

    .line 333
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 334
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 330
    :cond_37
    :try_start_37
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_3a
    .catchall {:try_start_37 .. :try_end_3a} :catchall_41

    .line 333
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 334
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_41
    move-exception p1

    .line 333
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 334
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 335
    throw p1
.end method

.method public onLyricListChanged(ILjava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "index",
            "lyricList"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 341
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 342
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "of.mediaserver.hz.aidl.IUsbMusicCallBackInterface"

    .line 344
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 345
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 346
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 347
    iget-object v2, p0, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x6

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_31

    .line 348
    invoke-static {}, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;

    move-result-object v2

    if-eqz v2, :cond_31

    .line 349
    invoke-static {}, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;->onLyricListChanged(ILjava/util/List;)V
    :try_end_2a
    .catchall {:try_start_8 .. :try_end_2a} :catchall_3b

    .line 355
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 356
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 352
    :cond_31
    :try_start_31
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_34
    .catchall {:try_start_31 .. :try_end_34} :catchall_3b

    .line 355
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 356
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_3b
    move-exception p1

    .line 355
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 356
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 357
    throw p1
.end method

.method public onMediaInfoChanged(Lof/mediaserver/hz/HzMediaInfo;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mediaInfo"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 201
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 202
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "of.mediaserver.hz.aidl.IUsbMusicCallBackInterface"

    .line 204
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz p1, :cond_18

    .line 206
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 207
    invoke-virtual {p1, v0, v3}, Lof/mediaserver/hz/HzMediaInfo;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_1b

    .line 210
    :cond_18
    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 212
    :goto_1b
    iget-object v4, p0, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    invoke-interface {v4, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_37

    .line 213
    invoke-static {}, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;

    move-result-object v2

    if-eqz v2, :cond_37

    .line 214
    invoke-static {}, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;

    move-result-object v2

    invoke-interface {v2, p1}, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;->onMediaInfoChanged(Lof/mediaserver/hz/HzMediaInfo;)V
    :try_end_30
    .catchall {:try_start_8 .. :try_end_30} :catchall_41

    .line 220
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 221
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 217
    :cond_37
    :try_start_37
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_3a
    .catchall {:try_start_37 .. :try_end_3a} :catchall_41

    .line 220
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 221
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_41
    move-exception p1

    .line 220
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 221
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 222
    throw p1
.end method

.method public onPlayStateChanged(Z)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "state"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 249
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 250
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "of.mediaserver.hz.aidl.IUsbMusicCallBackInterface"

    .line 252
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    if-eqz p1, :cond_12

    const/4 v3, 0x1

    goto :goto_13

    :cond_12
    move v3, v2

    .line 253
    :goto_13
    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 254
    iget-object v3, p0, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v4, 0x3

    invoke-interface {v3, v4, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_33

    .line 255
    invoke-static {}, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;

    move-result-object v2

    if-eqz v2, :cond_33

    .line 256
    invoke-static {}, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;

    move-result-object v2

    invoke-interface {v2, p1}, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;->onPlayStateChanged(Z)V
    :try_end_2c
    .catchall {:try_start_8 .. :try_end_2c} :catchall_3d

    .line 262
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 263
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 259
    :cond_33
    :try_start_33
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_36
    .catchall {:try_start_33 .. :try_end_36} :catchall_3d

    .line 262
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 263
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_3d
    move-exception p1

    .line 262
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 263
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 264
    throw p1
.end method

.method public onProgressChanged(I)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "progress"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 228
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 229
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "of.mediaserver.hz.aidl.IUsbMusicCallBackInterface"

    .line 231
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 232
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 233
    iget-object v2, p0, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_2e

    .line 234
    invoke-static {}, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;

    move-result-object v2

    if-eqz v2, :cond_2e

    .line 235
    invoke-static {}, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;

    move-result-object v2

    invoke-interface {v2, p1}, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;->onProgressChanged(I)V
    :try_end_27
    .catchall {:try_start_8 .. :try_end_27} :catchall_38

    .line 241
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 242
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 238
    :cond_2e
    :try_start_2e
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_31
    .catchall {:try_start_2e .. :try_end_31} :catchall_38

    .line 241
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 242
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_38
    move-exception p1

    .line 241
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 242
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 243
    throw p1
.end method

.method public onRepeatModeChanged(I)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "repeatMode"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 270
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 271
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "of.mediaserver.hz.aidl.IUsbMusicCallBackInterface"

    .line 273
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 274
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 275
    iget-object v2, p0, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x4

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_2e

    .line 276
    invoke-static {}, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;

    move-result-object v2

    if-eqz v2, :cond_2e

    .line 277
    invoke-static {}, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface$Stub;->getDefaultImpl()Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;

    move-result-object v2

    invoke-interface {v2, p1}, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;->onRepeatModeChanged(I)V
    :try_end_27
    .catchall {:try_start_8 .. :try_end_27} :catchall_38

    .line 283
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 284
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 280
    :cond_2e
    :try_start_2e
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_31
    .catchall {:try_start_2e .. :try_end_31} :catchall_38

    .line 283
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 284
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_38
    move-exception p1

    .line 283
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 284
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 285
    throw p1
.end method
