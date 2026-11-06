.class public abstract Landroid/car/ICarBugreportCallback$Stub;
.super Landroid/os/Binder;
.source "ICarBugreportCallback.java"

# interfaces
.implements Landroid/car/ICarBugreportCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/ICarBugreportCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/ICarBugreportCallback$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.ICarBugreportCallback"

.field static final TRANSACTION_onError:I = 0x1

.field static final TRANSACTION_onFinished:I = 0x3

.field static final TRANSACTION_onProgress:I = 0x2


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 46
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "android.car.ICarBugreportCallback"

    .line 47
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/ICarBugreportCallback;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const-string v0, "android.car.ICarBugreportCallback"

    .line 58
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 59
    instance-of v1, v0, Landroid/car/ICarBugreportCallback;

    if-eqz v1, :cond_1

    .line 60
    check-cast v0, Landroid/car/ICarBugreportCallback;

    return-object v0

    .line 62
    :cond_1
    new-instance v0, Landroid/car/ICarBugreportCallback$Stub$Proxy;

    invoke-direct {v0, p0}, Landroid/car/ICarBugreportCallback$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Landroid/car/ICarBugreportCallback;
    .locals 1

    .line 199
    sget-object v0, Landroid/car/ICarBugreportCallback$Stub$Proxy;->sDefaultImpl:Landroid/car/ICarBugreportCallback;

    return-object v0
.end method

.method public static setDefaultImpl(Landroid/car/ICarBugreportCallback;)Z
    .locals 1

    .line 189
    sget-object v0, Landroid/car/ICarBugreportCallback$Stub$Proxy;->sDefaultImpl:Landroid/car/ICarBugreportCallback;

    if-nez v0, :cond_1

    if-eqz p0, :cond_0

    .line 193
    sput-object p0, Landroid/car/ICarBugreportCallback$Stub$Proxy;->sDefaultImpl:Landroid/car/ICarBugreportCallback;

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0

    .line 190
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

    const-string v1, "android.car.ICarBugreportCallback"

    if-eq p1, v0, :cond_3

    const/4 v2, 0x2

    if-eq p1, v2, :cond_2

    const/4 v2, 0x3

    if-eq p1, v2, :cond_1

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_0

    .line 102
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 75
    :cond_0
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v0

    .line 96
    :cond_1
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 97
    invoke-interface {p0}, Landroid/car/ICarBugreportCallback;->onFinished()V

    return v0

    .line 88
    :cond_2
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 90
    invoke-virtual {p2}, Landroid/os/Parcel;->readFloat()F

    move-result p1

    .line 91
    invoke-interface {p0, p1}, Landroid/car/ICarBugreportCallback;->onProgress(F)V

    return v0

    .line 80
    :cond_3
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 82
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 83
    invoke-interface {p0, p1}, Landroid/car/ICarBugreportCallback;->onError(I)V

    return v0
.end method
