.class public abstract Lhozonauto/carlan/ICarLanServiceHelper$Stub;
.super Landroid/os/Binder;
.source "ICarLanServiceHelper.java"

# interfaces
.implements Lhozonauto/carlan/ICarLanServiceHelper;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lhozonauto/carlan/ICarLanServiceHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lhozonauto/carlan/ICarLanServiceHelper$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "hozonauto.carlan.ICarLanServiceHelper"

.field static final TRANSACTION_basicTypes:I = 0x1


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 30
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "hozonauto.carlan.ICarLanServiceHelper"

    .line 31
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lhozonauto/carlan/ICarLanServiceHelper;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const-string v0, "hozonauto.carlan.ICarLanServiceHelper"

    .line 42
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 43
    instance-of v1, v0, Lhozonauto/carlan/ICarLanServiceHelper;

    if-eqz v1, :cond_13

    .line 44
    check-cast v0, Lhozonauto/carlan/ICarLanServiceHelper;

    return-object v0

    .line 46
    :cond_13
    new-instance v0, Lhozonauto/carlan/ICarLanServiceHelper$Stub$Proxy;

    invoke-direct {v0, p0}, Lhozonauto/carlan/ICarLanServiceHelper$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Lhozonauto/carlan/ICarLanServiceHelper;
    .registers 1

    .line 147
    sget-object v0, Lhozonauto/carlan/ICarLanServiceHelper$Stub$Proxy;->sDefaultImpl:Lhozonauto/carlan/ICarLanServiceHelper;

    return-object v0
.end method

.method public static setDefaultImpl(Lhozonauto/carlan/ICarLanServiceHelper;)Z
    .registers 2

    .line 137
    sget-object v0, Lhozonauto/carlan/ICarLanServiceHelper$Stub$Proxy;->sDefaultImpl:Lhozonauto/carlan/ICarLanServiceHelper;

    if-nez v0, :cond_c

    if-eqz p0, :cond_a

    .line 141
    sput-object p0, Lhozonauto/carlan/ICarLanServiceHelper$Stub$Proxy;->sDefaultImpl:Lhozonauto/carlan/ICarLanServiceHelper;

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0

    .line 138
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
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x1

    const-string v1, "hozonauto.carlan.ICarLanServiceHelper"

    if-eq p1, v0, :cond_13

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_f

    .line 83
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 59
    :cond_f
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v0

    .line 64
    :cond_13
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 66
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 68
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v3

    .line 70
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_26

    move v5, v0

    goto :goto_28

    :cond_26
    const/4 p1, 0x0

    move v5, p1

    .line 72
    :goto_28
    invoke-virtual {p2}, Landroid/os/Parcel;->readFloat()F

    move-result v6

    .line 74
    invoke-virtual {p2}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v7

    .line 76
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v9

    move-object v1, p0

    .line 77
    invoke-interface/range {v1 .. v9}, Lhozonauto/carlan/ICarLanServiceHelper;->basicTypes(IJZFDLjava/lang/String;)V

    .line 78
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0
.end method
