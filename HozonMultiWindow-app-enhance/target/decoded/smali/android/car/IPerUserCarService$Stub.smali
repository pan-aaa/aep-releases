.class public abstract Landroid/car/IPerUserCarService$Stub;
.super Landroid/os/Binder;
.source "IPerUserCarService.java"

# interfaces
.implements Landroid/car/IPerUserCarService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/IPerUserCarService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/IPerUserCarService$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.IPerUserCarService"

.field static final TRANSACTION_getBluetoothUserService:I = 0x1

.field static final TRANSACTION_getLocationManagerProxy:I = 0x2


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 30
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "android.car.IPerUserCarService"

    .line 31
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/IPerUserCarService;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const-string v0, "android.car.IPerUserCarService"

    .line 42
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 43
    instance-of v1, v0, Landroid/car/IPerUserCarService;

    if-eqz v1, :cond_1

    .line 44
    check-cast v0, Landroid/car/IPerUserCarService;

    return-object v0

    .line 46
    :cond_1
    new-instance v0, Landroid/car/IPerUserCarService$Stub$Proxy;

    invoke-direct {v0, p0}, Landroid/car/IPerUserCarService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Landroid/car/IPerUserCarService;
    .locals 1

    .line 157
    sget-object v0, Landroid/car/IPerUserCarService$Stub$Proxy;->sDefaultImpl:Landroid/car/IPerUserCarService;

    return-object v0
.end method

.method public static setDefaultImpl(Landroid/car/IPerUserCarService;)Z
    .locals 1

    .line 147
    sget-object v0, Landroid/car/IPerUserCarService$Stub$Proxy;->sDefaultImpl:Landroid/car/IPerUserCarService;

    if-nez v0, :cond_1

    if-eqz p0, :cond_0

    .line 151
    sput-object p0, Landroid/car/IPerUserCarService$Stub$Proxy;->sDefaultImpl:Landroid/car/IPerUserCarService;

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0

    .line 148
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "setDefaultImpl() called twice"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    const-string v2, "android.car.IPerUserCarService"

    if-eq p1, v1, :cond_3

    const/4 v3, 0x2

    if-eq p1, v3, :cond_1

    const v0, 0x5f4e5446

    if-eq p1, v0, :cond_0

    .line 80
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 59
    :cond_0
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    .line 72
    :cond_1
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 73
    invoke-interface {p0}, Landroid/car/IPerUserCarService;->getLocationManagerProxy()Landroid/car/ILocationManagerProxy;

    move-result-object p1

    .line 74
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_2

    .line 75
    invoke-interface {p1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    :cond_2
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    return v1

    .line 64
    :cond_3
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 65
    invoke-interface {p0}, Landroid/car/IPerUserCarService;->getBluetoothUserService()Landroid/car/ICarBluetoothUserService;

    move-result-object p1

    .line 66
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_4

    .line 67
    invoke-interface {p1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    :cond_4
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    return v1
.end method
