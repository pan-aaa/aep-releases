.class public abstract Lhozonauto/carlan/ICommonCallback$Stub;
.super Landroid/os/Binder;
.source "ICommonCallback.java"

# interfaces
.implements Lhozonauto/carlan/ICommonCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lhozonauto/carlan/ICommonCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lhozonauto/carlan/ICommonCallback$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "hozonauto.carlan.ICommonCallback"

.field static final TRANSACTION_onMessageChanged:I = 0x1


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 24
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "hozonauto.carlan.ICommonCallback"

    .line 25
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lhozonauto/carlan/ICommonCallback;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const-string v0, "hozonauto.carlan.ICommonCallback"

    .line 36
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 37
    instance-of v1, v0, Lhozonauto/carlan/ICommonCallback;

    if-eqz v1, :cond_13

    .line 38
    check-cast v0, Lhozonauto/carlan/ICommonCallback;

    return-object v0

    .line 40
    :cond_13
    new-instance v0, Lhozonauto/carlan/ICommonCallback$Stub$Proxy;

    invoke-direct {v0, p0}, Lhozonauto/carlan/ICommonCallback$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Lhozonauto/carlan/ICommonCallback;
    .registers 1

    .line 133
    sget-object v0, Lhozonauto/carlan/ICommonCallback$Stub$Proxy;->sDefaultImpl:Lhozonauto/carlan/ICommonCallback;

    return-object v0
.end method

.method public static setDefaultImpl(Lhozonauto/carlan/ICommonCallback;)Z
    .registers 2

    .line 123
    sget-object v0, Lhozonauto/carlan/ICommonCallback$Stub$Proxy;->sDefaultImpl:Lhozonauto/carlan/ICommonCallback;

    if-nez v0, :cond_c

    if-eqz p0, :cond_a

    .line 127
    sput-object p0, Lhozonauto/carlan/ICommonCallback$Stub$Proxy;->sDefaultImpl:Lhozonauto/carlan/ICommonCallback;

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0

    .line 124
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

    const-string v1, "hozonauto.carlan.ICommonCallback"

    if-eq p1, v0, :cond_13

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_f

    .line 72
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 53
    :cond_f
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v0

    .line 58
    :cond_13
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 60
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_25

    .line 61
    sget-object p1, Lhozonauto/carlan/CommonMessage;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lhozonauto/carlan/CommonMessage;

    goto :goto_26

    :cond_25
    const/4 p1, 0x0

    .line 66
    :goto_26
    invoke-interface {p0, p1}, Lhozonauto/carlan/ICommonCallback;->onMessageChanged(Lhozonauto/carlan/CommonMessage;)V

    .line 67
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0
.end method
