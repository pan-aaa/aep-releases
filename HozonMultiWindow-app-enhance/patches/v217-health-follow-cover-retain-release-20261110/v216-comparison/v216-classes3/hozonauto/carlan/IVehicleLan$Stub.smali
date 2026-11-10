.class public abstract Lhozonauto/carlan/IVehicleLan$Stub;
.super Landroid/os/Binder;
.source "IVehicleLan.java"

# interfaces
.implements Lhozonauto/carlan/IVehicleLan;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lhozonauto/carlan/IVehicleLan;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lhozonauto/carlan/IVehicleLan$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "hozonauto.carlan.IVehicleLan"

.field static final TRANSACTION_getVehicleLanService:I = 0x1


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 33
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "hozonauto.carlan.IVehicleLan"

    .line 34
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lhozonauto/carlan/IVehicleLan;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const-string v0, "hozonauto.carlan.IVehicleLan"

    .line 45
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 46
    instance-of v1, v0, Lhozonauto/carlan/IVehicleLan;

    if-eqz v1, :cond_13

    .line 47
    check-cast v0, Lhozonauto/carlan/IVehicleLan;

    return-object v0

    .line 49
    :cond_13
    new-instance v0, Lhozonauto/carlan/IVehicleLan$Stub$Proxy;

    invoke-direct {v0, p0}, Lhozonauto/carlan/IVehicleLan$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Lhozonauto/carlan/IVehicleLan;
    .registers 1

    .line 140
    sget-object v0, Lhozonauto/carlan/IVehicleLan$Stub$Proxy;->sDefaultImpl:Lhozonauto/carlan/IVehicleLan;

    return-object v0
.end method

.method public static setDefaultImpl(Lhozonauto/carlan/IVehicleLan;)Z
    .registers 2

    .line 130
    sget-object v0, Lhozonauto/carlan/IVehicleLan$Stub$Proxy;->sDefaultImpl:Lhozonauto/carlan/IVehicleLan;

    if-nez v0, :cond_c

    if-eqz p0, :cond_a

    .line 134
    sput-object p0, Lhozonauto/carlan/IVehicleLan$Stub$Proxy;->sDefaultImpl:Lhozonauto/carlan/IVehicleLan;

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0

    .line 131
    :cond_c
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "setDefaultImpl() called twice"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x1

    const-string v1, "hozonauto.carlan.IVehicleLan"

    if-eq p1, v0, :cond_13

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_f

    .line 77
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 62
    :cond_f
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v0

    .line 67
    :cond_13
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 69
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 70
    invoke-interface {p0, p1}, Lhozonauto/carlan/IVehicleLan;->getVehicleLanService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object p1

    .line 71
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 72
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    return v0
.end method
