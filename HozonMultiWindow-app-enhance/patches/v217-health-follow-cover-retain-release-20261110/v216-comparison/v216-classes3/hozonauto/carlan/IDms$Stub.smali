.class public abstract Lhozonauto/carlan/IDms$Stub;
.super Landroid/os/Binder;
.source "IDms.java"

# interfaces
.implements Lhozonauto/carlan/IDms;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lhozonauto/carlan/IDms;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lhozonauto/carlan/IDms$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "hozonauto.carlan.IDms"

.field static final TRANSACTION_getMessage:I = 0x4

.field static final TRANSACTION_setMessage:I = 0x3

.field static final TRANSACTION_subscribeMessage:I = 0x1

.field static final TRANSACTION_unsubscribeMessage:I = 0x2


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 52
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "hozonauto.carlan.IDms"

    .line 53
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lhozonauto/carlan/IDms;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const-string v0, "hozonauto.carlan.IDms"

    .line 64
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 65
    instance-of v1, v0, Lhozonauto/carlan/IDms;

    if-eqz v1, :cond_13

    .line 66
    check-cast v0, Lhozonauto/carlan/IDms;

    return-object v0

    .line 68
    :cond_13
    new-instance v0, Lhozonauto/carlan/IDms$Stub$Proxy;

    invoke-direct {v0, p0}, Lhozonauto/carlan/IDms$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Lhozonauto/carlan/IDms;
    .registers 1

    .line 270
    sget-object v0, Lhozonauto/carlan/IDms$Stub$Proxy;->sDefaultImpl:Lhozonauto/carlan/IDms;

    return-object v0
.end method

.method public static setDefaultImpl(Lhozonauto/carlan/IDms;)Z
    .registers 2

    .line 260
    sget-object v0, Lhozonauto/carlan/IDms$Stub$Proxy;->sDefaultImpl:Lhozonauto/carlan/IDms;

    if-nez v0, :cond_c

    if-eqz p0, :cond_a

    .line 264
    sput-object p0, Lhozonauto/carlan/IDms$Stub$Proxy;->sDefaultImpl:Lhozonauto/carlan/IDms;

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0

    .line 261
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

    const-string v1, "hozonauto.carlan.IDms"

    if-eq p1, v0, :cond_5e

    const/4 v2, 0x2

    if-eq p1, v2, :cond_48

    const/4 v2, 0x3

    if-eq p1, v2, :cond_32

    const/4 v2, 0x4

    if-eq p1, v2, :cond_1c

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_18

    .line 130
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 81
    :cond_18
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v0

    .line 118
    :cond_1c
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 120
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 122
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    .line 123
    invoke-interface {p0, p1, p2}, Lhozonauto/carlan/IDms;->getMessage(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 124
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 125
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v0

    .line 106
    :cond_32
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 108
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 110
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    .line 111
    invoke-interface {p0, p1, p2}, Lhozonauto/carlan/IDms;->setMessage(ILjava/lang/String;)I

    move-result p1

    .line 112
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 113
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v0

    .line 96
    :cond_48
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 98
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lhozonauto/carlan/IDmsCallback$Stub;->asInterface(Landroid/os/IBinder;)Lhozonauto/carlan/IDmsCallback;

    move-result-object p1

    .line 99
    invoke-interface {p0, p1}, Lhozonauto/carlan/IDms;->unsubscribeMessage(Lhozonauto/carlan/IDmsCallback;)I

    move-result p1

    .line 100
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 101
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v0

    .line 86
    :cond_5e
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 88
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lhozonauto/carlan/IDmsCallback$Stub;->asInterface(Landroid/os/IBinder;)Lhozonauto/carlan/IDmsCallback;

    move-result-object p1

    .line 89
    invoke-interface {p0, p1}, Lhozonauto/carlan/IDms;->subscribeMessage(Lhozonauto/carlan/IDmsCallback;)I

    move-result p1

    .line 90
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 91
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v0
.end method
