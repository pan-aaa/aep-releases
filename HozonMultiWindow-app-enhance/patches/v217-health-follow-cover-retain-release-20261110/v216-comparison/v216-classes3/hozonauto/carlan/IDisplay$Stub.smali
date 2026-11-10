.class public abstract Lhozonauto/carlan/IDisplay$Stub;
.super Landroid/os/Binder;
.source "IDisplay.java"

# interfaces
.implements Lhozonauto/carlan/IDisplay;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lhozonauto/carlan/IDisplay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lhozonauto/carlan/IDisplay$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "hozonauto.carlan.IDisplay"

.field static final TRANSACTION_registerDisplayListener:I = 0x3

.field static final TRANSACTION_releaseDisplay:I = 0x2

.field static final TRANSACTION_requestDisplay:I = 0x1

.field static final TRANSACTION_unregisterDisplayListener:I = 0x4


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 50
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "hozonauto.carlan.IDisplay"

    .line 51
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lhozonauto/carlan/IDisplay;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const-string v0, "hozonauto.carlan.IDisplay"

    .line 62
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 63
    instance-of v1, v0, Lhozonauto/carlan/IDisplay;

    if-eqz v1, :cond_13

    .line 64
    check-cast v0, Lhozonauto/carlan/IDisplay;

    return-object v0

    .line 66
    :cond_13
    new-instance v0, Lhozonauto/carlan/IDisplay$Stub$Proxy;

    invoke-direct {v0, p0}, Lhozonauto/carlan/IDisplay$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Lhozonauto/carlan/IDisplay;
    .registers 1

    .line 256
    sget-object v0, Lhozonauto/carlan/IDisplay$Stub$Proxy;->sDefaultImpl:Lhozonauto/carlan/IDisplay;

    return-object v0
.end method

.method public static setDefaultImpl(Lhozonauto/carlan/IDisplay;)Z
    .registers 2

    .line 246
    sget-object v0, Lhozonauto/carlan/IDisplay$Stub$Proxy;->sDefaultImpl:Lhozonauto/carlan/IDisplay;

    if-nez v0, :cond_c

    if-eqz p0, :cond_a

    .line 250
    sput-object p0, Lhozonauto/carlan/IDisplay$Stub$Proxy;->sDefaultImpl:Lhozonauto/carlan/IDisplay;

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0

    .line 247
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

    const-string v1, "hozonauto.carlan.IDisplay"

    if-eq p1, v0, :cond_52

    const/4 v2, 0x2

    if-eq p1, v2, :cond_40

    const/4 v2, 0x3

    if-eq p1, v2, :cond_2e

    const/4 v2, 0x4

    if-eq p1, v2, :cond_1c

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_18

    .line 122
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 79
    :cond_18
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v0

    .line 113
    :cond_1c
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 115
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lhozonauto/carlan/IDisplayCallback$Stub;->asInterface(Landroid/os/IBinder;)Lhozonauto/carlan/IDisplayCallback;

    move-result-object p1

    .line 116
    invoke-interface {p0, p1}, Lhozonauto/carlan/IDisplay;->unregisterDisplayListener(Lhozonauto/carlan/IDisplayCallback;)V

    .line 117
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0

    .line 104
    :cond_2e
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 106
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lhozonauto/carlan/IDisplayCallback$Stub;->asInterface(Landroid/os/IBinder;)Lhozonauto/carlan/IDisplayCallback;

    move-result-object p1

    .line 107
    invoke-interface {p0, p1}, Lhozonauto/carlan/IDisplay;->registerDisplayListener(Lhozonauto/carlan/IDisplayCallback;)V

    .line 108
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0

    .line 94
    :cond_40
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 96
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 97
    invoke-interface {p0, p1}, Lhozonauto/carlan/IDisplay;->releaseDisplay(I)I

    move-result p1

    .line 98
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 99
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v0

    .line 84
    :cond_52
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 86
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 87
    invoke-interface {p0, p1}, Lhozonauto/carlan/IDisplay;->requestDisplay(I)I

    move-result p1

    .line 88
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 89
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v0
.end method
