.class Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Stub$Proxy;
.super Ljava/lang/Object;
.source "INavInfoListener.java"

# interfaces
.implements Lcom/hozonauto/maplibs/navinfo/INavInfoListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Stub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Proxy"
.end annotation


# static fields
.field public static sDefaultImpl:Lcom/hozonauto/maplibs/navinfo/INavInfoListener;


# instance fields
.field private mRemote:Landroid/os/IBinder;


# direct methods
.method constructor <init>(Landroid/os/IBinder;)V
    .registers 2

    .line 179
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 180
    iput-object p1, p0, Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 2

    .line 184
    iget-object v0, p0, Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-object v0
.end method

.method public onCardStatusChanged(I)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 246
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 247
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.hozonauto.maplibs.navinfo.INavInfoListener"

    .line 249
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 250
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 251
    iget-object v2, p0, Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x3

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_2e

    .line 252
    invoke-static {}, Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Stub;->getDefaultImpl()Lcom/hozonauto/maplibs/navinfo/INavInfoListener;

    move-result-object v2

    if-eqz v2, :cond_2e

    .line 253
    invoke-static {}, Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Stub;->getDefaultImpl()Lcom/hozonauto/maplibs/navinfo/INavInfoListener;

    move-result-object v2

    invoke-interface {v2, p1}, Lcom/hozonauto/maplibs/navinfo/INavInfoListener;->onCardStatusChanged(I)V
    :try_end_27
    .catchall {:try_start_8 .. :try_end_27} :catchall_38

    .line 259
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 260
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 256
    :cond_2e
    :try_start_2e
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_31
    .catchall {:try_start_2e .. :try_end_31} :catchall_38

    .line 259
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 260
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_38
    move-exception p1

    .line 259
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 260
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 261
    throw p1
.end method

.method public onHighWayInfo(Lcom/hozonauto/maplibs/navinfo/NeHighInfo;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 286
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 287
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.hozonauto.maplibs.navinfo.INavInfoListener"

    .line 289
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    if-eqz p1, :cond_18

    const/4 v3, 0x1

    .line 291
    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 292
    invoke-virtual {p1, v0, v2}, Lcom/hozonauto/maplibs/navinfo/NeHighInfo;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_1b

    .line 295
    :cond_18
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 297
    :goto_1b
    iget-object v3, p0, Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v4, 0x5

    invoke-interface {v3, v4, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_38

    .line 298
    invoke-static {}, Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Stub;->getDefaultImpl()Lcom/hozonauto/maplibs/navinfo/INavInfoListener;

    move-result-object v2

    if-eqz v2, :cond_38

    .line 299
    invoke-static {}, Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Stub;->getDefaultImpl()Lcom/hozonauto/maplibs/navinfo/INavInfoListener;

    move-result-object v2

    invoke-interface {v2, p1}, Lcom/hozonauto/maplibs/navinfo/INavInfoListener;->onHighWayInfo(Lcom/hozonauto/maplibs/navinfo/NeHighInfo;)V
    :try_end_31
    .catchall {:try_start_8 .. :try_end_31} :catchall_42

    .line 305
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 306
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 302
    :cond_38
    :try_start_38
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_3b
    .catchall {:try_start_38 .. :try_end_3b} :catchall_42

    .line 305
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 306
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_42
    move-exception p1

    .line 305
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 306
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 307
    throw p1
.end method

.method public onLaneInfo(Lcom/hozonauto/maplibs/navinfo/LaneInfo;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 221
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 222
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.hozonauto.maplibs.navinfo.INavInfoListener"

    .line 224
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    if-eqz p1, :cond_18

    const/4 v3, 0x1

    .line 226
    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 227
    invoke-virtual {p1, v0, v2}, Lcom/hozonauto/maplibs/navinfo/LaneInfo;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_1b

    .line 230
    :cond_18
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 232
    :goto_1b
    iget-object v3, p0, Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v4, 0x2

    invoke-interface {v3, v4, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_38

    .line 233
    invoke-static {}, Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Stub;->getDefaultImpl()Lcom/hozonauto/maplibs/navinfo/INavInfoListener;

    move-result-object v2

    if-eqz v2, :cond_38

    .line 234
    invoke-static {}, Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Stub;->getDefaultImpl()Lcom/hozonauto/maplibs/navinfo/INavInfoListener;

    move-result-object v2

    invoke-interface {v2, p1}, Lcom/hozonauto/maplibs/navinfo/INavInfoListener;->onLaneInfo(Lcom/hozonauto/maplibs/navinfo/LaneInfo;)V
    :try_end_31
    .catchall {:try_start_8 .. :try_end_31} :catchall_42

    .line 240
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 241
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 237
    :cond_38
    :try_start_38
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_3b
    .catchall {:try_start_38 .. :try_end_3b} :catchall_42

    .line 240
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 241
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_42
    move-exception p1

    .line 240
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 241
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 242
    throw p1
.end method

.method public onNePointInfo(Lcom/hozonauto/maplibs/navinfo/NePointInfo;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 311
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 312
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.hozonauto.maplibs.navinfo.INavInfoListener"

    .line 314
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    if-eqz p1, :cond_18

    const/4 v3, 0x1

    .line 316
    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 317
    invoke-virtual {p1, v0, v2}, Lcom/hozonauto/maplibs/navinfo/NePointInfo;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_1b

    .line 320
    :cond_18
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 322
    :goto_1b
    iget-object v3, p0, Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v4, 0x6

    invoke-interface {v3, v4, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_38

    .line 323
    invoke-static {}, Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Stub;->getDefaultImpl()Lcom/hozonauto/maplibs/navinfo/INavInfoListener;

    move-result-object v2

    if-eqz v2, :cond_38

    .line 324
    invoke-static {}, Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Stub;->getDefaultImpl()Lcom/hozonauto/maplibs/navinfo/INavInfoListener;

    move-result-object v2

    invoke-interface {v2, p1}, Lcom/hozonauto/maplibs/navinfo/INavInfoListener;->onNePointInfo(Lcom/hozonauto/maplibs/navinfo/NePointInfo;)V
    :try_end_31
    .catchall {:try_start_8 .. :try_end_31} :catchall_42

    .line 330
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 331
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 327
    :cond_38
    :try_start_38
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_3b
    .catchall {:try_start_38 .. :try_end_3b} :catchall_42

    .line 330
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 331
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_42
    move-exception p1

    .line 330
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 331
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 332
    throw p1
.end method

.method public onSignalInfo(II)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 336
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 337
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.hozonauto.maplibs.navinfo.INavInfoListener"

    .line 339
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 340
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 341
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 342
    iget-object v2, p0, Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x7

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_31

    .line 343
    invoke-static {}, Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Stub;->getDefaultImpl()Lcom/hozonauto/maplibs/navinfo/INavInfoListener;

    move-result-object v2

    if-eqz v2, :cond_31

    .line 344
    invoke-static {}, Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Stub;->getDefaultImpl()Lcom/hozonauto/maplibs/navinfo/INavInfoListener;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Lcom/hozonauto/maplibs/navinfo/INavInfoListener;->onSignalInfo(II)V
    :try_end_2a
    .catchall {:try_start_8 .. :try_end_2a} :catchall_3b

    .line 350
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 351
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 347
    :cond_31
    :try_start_31
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_34
    .catchall {:try_start_31 .. :try_end_34} :catchall_3b

    .line 350
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 351
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_3b
    move-exception p1

    .line 350
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 351
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 352
    throw p1
.end method

.method public onSpeedLimit(IZI)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 265
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 266
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.hozonauto.maplibs.navinfo.INavInfoListener"

    .line 268
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 269
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v2, 0x0

    if-eqz p2, :cond_15

    const/4 v3, 0x1

    goto :goto_16

    :cond_15
    move v3, v2

    .line 270
    :goto_16
    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 271
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 272
    iget-object v3, p0, Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v4, 0x4

    invoke-interface {v3, v4, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_39

    .line 273
    invoke-static {}, Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Stub;->getDefaultImpl()Lcom/hozonauto/maplibs/navinfo/INavInfoListener;

    move-result-object v2

    if-eqz v2, :cond_39

    .line 274
    invoke-static {}, Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Stub;->getDefaultImpl()Lcom/hozonauto/maplibs/navinfo/INavInfoListener;

    move-result-object v2

    invoke-interface {v2, p1, p2, p3}, Lcom/hozonauto/maplibs/navinfo/INavInfoListener;->onSpeedLimit(IZI)V
    :try_end_32
    .catchall {:try_start_8 .. :try_end_32} :catchall_43

    .line 280
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 281
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 277
    :cond_39
    :try_start_39
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_3c
    .catchall {:try_start_39 .. :try_end_3c} :catchall_43

    .line 280
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 281
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_43
    move-exception p1

    .line 280
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 281
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 282
    throw p1
.end method

.method public onTbtInfo(Lcom/hozonauto/maplibs/navinfo/TbtInfo;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 196
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 197
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.hozonauto.maplibs.navinfo.INavInfoListener"

    .line 199
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz p1, :cond_18

    .line 201
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 202
    invoke-virtual {p1, v0, v3}, Lcom/hozonauto/maplibs/navinfo/TbtInfo;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_1b

    .line 205
    :cond_18
    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 207
    :goto_1b
    iget-object v4, p0, Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    invoke-interface {v4, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_37

    .line 208
    invoke-static {}, Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Stub;->getDefaultImpl()Lcom/hozonauto/maplibs/navinfo/INavInfoListener;

    move-result-object v2

    if-eqz v2, :cond_37

    .line 209
    invoke-static {}, Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Stub;->getDefaultImpl()Lcom/hozonauto/maplibs/navinfo/INavInfoListener;

    move-result-object v2

    invoke-interface {v2, p1}, Lcom/hozonauto/maplibs/navinfo/INavInfoListener;->onTbtInfo(Lcom/hozonauto/maplibs/navinfo/TbtInfo;)V
    :try_end_30
    .catchall {:try_start_8 .. :try_end_30} :catchall_41

    .line 215
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 216
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    .line 212
    :cond_37
    :try_start_37
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_3a
    .catchall {:try_start_37 .. :try_end_3a} :catchall_41

    .line 215
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 216
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_41
    move-exception p1

    .line 215
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 216
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 217
    throw p1
.end method
