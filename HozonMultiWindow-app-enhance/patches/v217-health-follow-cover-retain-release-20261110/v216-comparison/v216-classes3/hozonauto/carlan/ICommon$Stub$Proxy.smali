.class Lhozonauto/carlan/ICommon$Stub$Proxy;
.super Ljava/lang/Object;
.source "ICommon.java"

# interfaces
.implements Lhozonauto/carlan/ICommon;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lhozonauto/carlan/ICommon$Stub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Proxy"
.end annotation


# static fields
.field public static sDefaultImpl:Lhozonauto/carlan/ICommon;


# instance fields
.field private mRemote:Landroid/os/IBinder;


# direct methods
.method constructor <init>(Landroid/os/IBinder;)V
    .registers 2

    .line 156
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 157
    iput-object p1, p0, Lhozonauto/carlan/ICommon$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 2

    .line 161
    iget-object v0, p0, Lhozonauto/carlan/ICommon$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-object v0
.end method

.method public getMessage(Lhozonauto/carlan/CommonMessage;)Lhozonauto/carlan/CommonMessage;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 257
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 258
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "hozonauto.carlan.ICommon"

    .line 261
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    if-eqz p1, :cond_18

    const/4 v3, 0x1

    .line 263
    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 264
    invoke-virtual {p1, v0, v2}, Lhozonauto/carlan/CommonMessage;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_1b

    .line 267
    :cond_18
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 269
    :goto_1b
    iget-object v3, p0, Lhozonauto/carlan/ICommon$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v4, 0x4

    invoke-interface {v3, v4, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_39

    .line 270
    invoke-static {}, Lhozonauto/carlan/ICommon$Stub;->getDefaultImpl()Lhozonauto/carlan/ICommon;

    move-result-object v2

    if-eqz v2, :cond_39

    .line 271
    invoke-static {}, Lhozonauto/carlan/ICommon$Stub;->getDefaultImpl()Lhozonauto/carlan/ICommon;

    move-result-object v2

    invoke-interface {v2, p1}, Lhozonauto/carlan/ICommon;->getMessage(Lhozonauto/carlan/CommonMessage;)Lhozonauto/carlan/CommonMessage;

    move-result-object p1
    :try_end_32
    .catchall {:try_start_8 .. :try_end_32} :catchall_53

    .line 282
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 283
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p1

    .line 273
    :cond_39
    :try_start_39
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 274
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_4b

    .line 275
    sget-object p1, Lhozonauto/carlan/CommonMessage;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, v1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lhozonauto/carlan/CommonMessage;
    :try_end_4a
    .catchall {:try_start_39 .. :try_end_4a} :catchall_53

    goto :goto_4c

    :cond_4b
    const/4 p1, 0x0

    .line 282
    :goto_4c
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 283
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p1

    :catchall_53
    move-exception p1

    .line 282
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 283
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 284
    throw p1
.end method

.method public setMessage(Lhozonauto/carlan/CommonMessage;)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 225
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 226
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "hozonauto.carlan.ICommon"

    .line 229
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    if-eqz p1, :cond_18

    const/4 v3, 0x1

    .line 231
    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 232
    invoke-virtual {p1, v0, v2}, Lhozonauto/carlan/CommonMessage;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_1b

    .line 235
    :cond_18
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 237
    :goto_1b
    iget-object v3, p0, Lhozonauto/carlan/ICommon$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v4, 0x3

    invoke-interface {v3, v4, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_39

    .line 238
    invoke-static {}, Lhozonauto/carlan/ICommon$Stub;->getDefaultImpl()Lhozonauto/carlan/ICommon;

    move-result-object v2

    if-eqz v2, :cond_39

    .line 239
    invoke-static {}, Lhozonauto/carlan/ICommon$Stub;->getDefaultImpl()Lhozonauto/carlan/ICommon;

    move-result-object v2

    invoke-interface {v2, p1}, Lhozonauto/carlan/ICommon;->setMessage(Lhozonauto/carlan/CommonMessage;)I

    move-result p1
    :try_end_32
    .catchall {:try_start_8 .. :try_end_32} :catchall_47

    .line 245
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 246
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p1

    .line 241
    :cond_39
    :try_start_39
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 242
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p1
    :try_end_40
    .catchall {:try_start_39 .. :try_end_40} :catchall_47

    .line 245
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 246
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p1

    :catchall_47
    move-exception p1

    .line 245
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 246
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 247
    throw p1
.end method

.method public subscribeMessage(ILhozonauto/carlan/ICommonCallback;)I
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 173
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 174
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "hozonauto.carlan.ICommon"

    .line 177
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 178
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    if-eqz p2, :cond_17

    .line 179
    invoke-interface {p2}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    goto :goto_18

    :cond_17
    const/4 v2, 0x0

    :goto_18
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 180
    iget-object v2, p0, Lhozonauto/carlan/ICommon$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_3a

    .line 181
    invoke-static {}, Lhozonauto/carlan/ICommon$Stub;->getDefaultImpl()Lhozonauto/carlan/ICommon;

    move-result-object v2

    if-eqz v2, :cond_3a

    .line 182
    invoke-static {}, Lhozonauto/carlan/ICommon$Stub;->getDefaultImpl()Lhozonauto/carlan/ICommon;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Lhozonauto/carlan/ICommon;->subscribeMessage(ILhozonauto/carlan/ICommonCallback;)I

    move-result p1
    :try_end_33
    .catchall {:try_start_8 .. :try_end_33} :catchall_48

    .line 188
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 189
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p1

    .line 184
    :cond_3a
    :try_start_3a
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 185
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p1
    :try_end_41
    .catchall {:try_start_3a .. :try_end_41} :catchall_48

    .line 188
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 189
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p1

    :catchall_48
    move-exception p1

    .line 188
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 189
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 190
    throw p1
.end method

.method public unsubscribeMessage(ILhozonauto/carlan/ICommonCallback;)I
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 199
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 200
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "hozonauto.carlan.ICommon"

    .line 203
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 204
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    if-eqz p2, :cond_17

    .line 205
    invoke-interface {p2}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    goto :goto_18

    :cond_17
    const/4 v2, 0x0

    :goto_18
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 206
    iget-object v2, p0, Lhozonauto/carlan/ICommon$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_3a

    .line 207
    invoke-static {}, Lhozonauto/carlan/ICommon$Stub;->getDefaultImpl()Lhozonauto/carlan/ICommon;

    move-result-object v2

    if-eqz v2, :cond_3a

    .line 208
    invoke-static {}, Lhozonauto/carlan/ICommon$Stub;->getDefaultImpl()Lhozonauto/carlan/ICommon;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Lhozonauto/carlan/ICommon;->unsubscribeMessage(ILhozonauto/carlan/ICommonCallback;)I

    move-result p1
    :try_end_33
    .catchall {:try_start_8 .. :try_end_33} :catchall_48

    .line 214
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 215
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p1

    .line 210
    :cond_3a
    :try_start_3a
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 211
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p1
    :try_end_41
    .catchall {:try_start_3a .. :try_end_41} :catchall_48

    .line 214
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 215
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p1

    :catchall_48
    move-exception p1

    .line 214
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 215
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 216
    throw p1
.end method
