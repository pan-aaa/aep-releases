.class public abstract Lhozonauto/carlan/ICarLan$Stub;
.super Landroid/os/Binder;
.source "ICarLan.java"

# interfaces
.implements Lhozonauto/carlan/ICarLan;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lhozonauto/carlan/ICarLan;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lhozonauto/carlan/ICarLan$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "hozonauto.carlan.ICarLan"

.field static final TRANSACTION_getCarLanConnectionType:I = 0x3

.field static final TRANSACTION_getCarLanService:I = 0x2

.field static final TRANSACTION_setCarLanServiceHelper:I = 0x1


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 34
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "hozonauto.carlan.ICarLan"

    .line 35
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lhozonauto/carlan/ICarLan;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const-string v0, "hozonauto.carlan.ICarLan"

    .line 46
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 47
    instance-of v1, v0, Lhozonauto/carlan/ICarLan;

    if-eqz v1, :cond_13

    .line 48
    check-cast v0, Lhozonauto/carlan/ICarLan;

    return-object v0

    .line 50
    :cond_13
    new-instance v0, Lhozonauto/carlan/ICarLan$Stub$Proxy;

    invoke-direct {v0, p0}, Lhozonauto/carlan/ICarLan$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Lhozonauto/carlan/ICarLan;
    .registers 1

    .line 189
    sget-object v0, Lhozonauto/carlan/ICarLan$Stub$Proxy;->sDefaultImpl:Lhozonauto/carlan/ICarLan;

    return-object v0
.end method

.method public static setDefaultImpl(Lhozonauto/carlan/ICarLan;)Z
    .registers 2

    .line 179
    sget-object v0, Lhozonauto/carlan/ICarLan$Stub$Proxy;->sDefaultImpl:Lhozonauto/carlan/ICarLan;

    if-nez v0, :cond_c

    if-eqz p0, :cond_a

    .line 183
    sput-object p0, Lhozonauto/carlan/ICarLan$Stub$Proxy;->sDefaultImpl:Lhozonauto/carlan/ICarLan;

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0

    .line 180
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

    const-string v1, "hozonauto.carlan.ICarLan"

    if-eq p1, v0, :cond_39

    const/4 v2, 0x2

    if-eq p1, v2, :cond_27

    const/4 v2, 0x3

    if-eq p1, v2, :cond_19

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_15

    .line 94
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 63
    :cond_15
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v0

    .line 86
    :cond_19
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 87
    invoke-interface {p0}, Lhozonauto/carlan/ICarLan;->getCarLanConnectionType()I

    move-result p1

    .line 88
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 89
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v0

    .line 76
    :cond_27
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 78
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 79
    invoke-interface {p0, p1}, Lhozonauto/carlan/ICarLan;->getCarLanService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object p1

    .line 80
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 81
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    return v0

    .line 68
    :cond_39
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 70
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    .line 71
    invoke-interface {p0, p1}, Lhozonauto/carlan/ICarLan;->setCarLanServiceHelper(Landroid/os/IBinder;)V

    return v0
.end method
