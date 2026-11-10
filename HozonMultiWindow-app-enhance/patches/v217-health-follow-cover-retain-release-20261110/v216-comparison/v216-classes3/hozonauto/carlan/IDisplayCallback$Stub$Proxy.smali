.class Lhozonauto/carlan/IDisplayCallback$Stub$Proxy;
.super Ljava/lang/Object;
.source "IDisplayCallback.java"

# interfaces
.implements Lhozonauto/carlan/IDisplayCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lhozonauto/carlan/IDisplayCallback$Stub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Proxy"
.end annotation


# static fields
.field public static sDefaultImpl:Lhozonauto/carlan/IDisplayCallback;


# instance fields
.field private mRemote:Landroid/os/IBinder;


# direct methods
.method constructor <init>(Landroid/os/IBinder;)V
    .registers 2

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 79
    iput-object p1, p0, Lhozonauto/carlan/IDisplayCallback$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 2

    .line 83
    iget-object v0, p0, Lhozonauto/carlan/IDisplayCallback$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-object v0
.end method

.method public onDisplayFocusChanged(II)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 91
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    :try_start_4
    const-string v1, "hozonauto.carlan.IDisplayCallback"

    .line 93
    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 94
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 95
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 96
    iget-object v1, p0, Lhozonauto/carlan/IDisplayCallback$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-interface {v1, v3, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    if-nez v1, :cond_2a

    .line 97
    invoke-static {}, Lhozonauto/carlan/IDisplayCallback$Stub;->getDefaultImpl()Lhozonauto/carlan/IDisplayCallback;

    move-result-object v1

    if-eqz v1, :cond_2a

    .line 98
    invoke-static {}, Lhozonauto/carlan/IDisplayCallback$Stub;->getDefaultImpl()Lhozonauto/carlan/IDisplayCallback;

    move-result-object v1

    invoke-interface {v1, p1, p2}, Lhozonauto/carlan/IDisplayCallback;->onDisplayFocusChanged(II)V
    :try_end_26
    .catchall {:try_start_4 .. :try_end_26} :catchall_2e

    .line 103
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :cond_2a
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_2e
    move-exception p1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 104
    throw p1
.end method
