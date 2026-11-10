.class Lhozonauto/carlan/IRvcCallback$Stub$Proxy;
.super Ljava/lang/Object;
.source "IRvcCallback.java"

# interfaces
.implements Lhozonauto/carlan/IRvcCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lhozonauto/carlan/IRvcCallback$Stub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Proxy"
.end annotation


# static fields
.field public static sDefaultImpl:Lhozonauto/carlan/IRvcCallback;


# instance fields
.field private mRemote:Landroid/os/IBinder;


# direct methods
.method constructor <init>(Landroid/os/IBinder;)V
    .registers 2

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    iput-object p1, p0, Lhozonauto/carlan/IRvcCallback$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 2

    .line 92
    iget-object v0, p0, Lhozonauto/carlan/IRvcCallback$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-object v0
.end method

.method public onRvcStatusChanged(Z)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 100
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    :try_start_4
    const-string v1, "hozonauto.carlan.IRvcCallback"

    .line 102
    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v1, 0x1

    if-eqz p1, :cond_e

    move v2, v1

    goto :goto_f

    :cond_e
    const/4 v2, 0x0

    .line 103
    :goto_f
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 104
    iget-object v2, p0, Lhozonauto/carlan/IRvcCallback$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x0

    invoke-interface {v2, v1, v0, v3, v1}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    if-nez v1, :cond_2c

    .line 105
    invoke-static {}, Lhozonauto/carlan/IRvcCallback$Stub;->getDefaultImpl()Lhozonauto/carlan/IRvcCallback;

    move-result-object v1

    if-eqz v1, :cond_2c

    .line 106
    invoke-static {}, Lhozonauto/carlan/IRvcCallback$Stub;->getDefaultImpl()Lhozonauto/carlan/IRvcCallback;

    move-result-object v1

    invoke-interface {v1, p1}, Lhozonauto/carlan/IRvcCallback;->onRvcStatusChanged(Z)V
    :try_end_28
    .catchall {:try_start_4 .. :try_end_28} :catchall_30

    .line 111
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :cond_2c
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_30
    move-exception p1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 112
    throw p1
.end method

.method public onVedioStatusChanged(Z)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 116
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    :try_start_4
    const-string v1, "hozonauto.carlan.IRvcCallback"

    .line 118
    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v1, 0x1

    if-eqz p1, :cond_e

    move v2, v1

    goto :goto_f

    :cond_e
    const/4 v2, 0x0

    .line 119
    :goto_f
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 120
    iget-object v2, p0, Lhozonauto/carlan/IRvcCallback$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v4, v1}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    if-nez v1, :cond_2d

    .line 121
    invoke-static {}, Lhozonauto/carlan/IRvcCallback$Stub;->getDefaultImpl()Lhozonauto/carlan/IRvcCallback;

    move-result-object v1

    if-eqz v1, :cond_2d

    .line 122
    invoke-static {}, Lhozonauto/carlan/IRvcCallback$Stub;->getDefaultImpl()Lhozonauto/carlan/IRvcCallback;

    move-result-object v1

    invoke-interface {v1, p1}, Lhozonauto/carlan/IRvcCallback;->onVedioStatusChanged(Z)V
    :try_end_29
    .catchall {:try_start_4 .. :try_end_29} :catchall_31

    .line 127
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :cond_2d
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_31
    move-exception p1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 128
    throw p1
.end method
