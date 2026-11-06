.class public abstract Landroid/car/drivingstate/ICarUxRestrictionsChangeListener$Stub;
.super Landroid/os/Binder;
.source "ICarUxRestrictionsChangeListener.java"

# interfaces
.implements Landroid/car/drivingstate/ICarUxRestrictionsChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/drivingstate/ICarUxRestrictionsChangeListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/drivingstate/ICarUxRestrictionsChangeListener$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.drivingstate.ICarUxRestrictionsChangeListener"

.field static final TRANSACTION_onUxRestrictionsChanged:I = 0x1


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 27
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "android.car.drivingstate.ICarUxRestrictionsChangeListener"

    .line 28
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/drivingstate/ICarUxRestrictionsChangeListener;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const-string v0, "android.car.drivingstate.ICarUxRestrictionsChangeListener"

    .line 39
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 40
    instance-of v1, v0, Landroid/car/drivingstate/ICarUxRestrictionsChangeListener;

    if-eqz v1, :cond_1

    .line 41
    check-cast v0, Landroid/car/drivingstate/ICarUxRestrictionsChangeListener;

    return-object v0

    .line 43
    :cond_1
    new-instance v0, Landroid/car/drivingstate/ICarUxRestrictionsChangeListener$Stub$Proxy;

    invoke-direct {v0, p0}, Landroid/car/drivingstate/ICarUxRestrictionsChangeListener$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Landroid/car/drivingstate/ICarUxRestrictionsChangeListener;
    .locals 1

    .line 132
    sget-object v0, Landroid/car/drivingstate/ICarUxRestrictionsChangeListener$Stub$Proxy;->sDefaultImpl:Landroid/car/drivingstate/ICarUxRestrictionsChangeListener;

    return-object v0
.end method

.method public static setDefaultImpl(Landroid/car/drivingstate/ICarUxRestrictionsChangeListener;)Z
    .locals 1

    .line 122
    sget-object v0, Landroid/car/drivingstate/ICarUxRestrictionsChangeListener$Stub$Proxy;->sDefaultImpl:Landroid/car/drivingstate/ICarUxRestrictionsChangeListener;

    if-nez v0, :cond_1

    if-eqz p0, :cond_0

    .line 126
    sput-object p0, Landroid/car/drivingstate/ICarUxRestrictionsChangeListener$Stub$Proxy;->sDefaultImpl:Landroid/car/drivingstate/ICarUxRestrictionsChangeListener;

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0

    .line 123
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
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x1

    const-string v1, "android.car.drivingstate.ICarUxRestrictionsChangeListener"

    if-eq p1, v0, :cond_1

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_0

    .line 74
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 56
    :cond_0
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v0

    .line 61
    :cond_1
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 63
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_2

    .line 64
    sget-object p1, Landroid/car/drivingstate/CarUxRestrictions;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/car/drivingstate/CarUxRestrictions;

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    .line 69
    :goto_0
    invoke-interface {p0, p1}, Landroid/car/drivingstate/ICarUxRestrictionsChangeListener;->onUxRestrictionsChanged(Landroid/car/drivingstate/CarUxRestrictions;)V

    return v0
.end method
