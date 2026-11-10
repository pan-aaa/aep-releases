.class public abstract Lhozonauto/carlan/IDisplayCallback$Stub;
.super Landroid/os/Binder;
.source "IDisplayCallback.java"

# interfaces
.implements Lhozonauto/carlan/IDisplayCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lhozonauto/carlan/IDisplayCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lhozonauto/carlan/IDisplayCallback$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "hozonauto.carlan.IDisplayCallback"

.field static final TRANSACTION_onDisplayFocusChanged:I = 0x1


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 26
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "hozonauto.carlan.IDisplayCallback"

    .line 27
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lhozonauto/carlan/IDisplayCallback;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const-string v0, "hozonauto.carlan.IDisplayCallback"

    .line 38
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 39
    instance-of v1, v0, Lhozonauto/carlan/IDisplayCallback;

    if-eqz v1, :cond_13

    .line 40
    check-cast v0, Lhozonauto/carlan/IDisplayCallback;

    return-object v0

    .line 42
    :cond_13
    new-instance v0, Lhozonauto/carlan/IDisplayCallback$Stub$Proxy;

    invoke-direct {v0, p0}, Lhozonauto/carlan/IDisplayCallback$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Lhozonauto/carlan/IDisplayCallback;
    .registers 1

    .line 123
    sget-object v0, Lhozonauto/carlan/IDisplayCallback$Stub$Proxy;->sDefaultImpl:Lhozonauto/carlan/IDisplayCallback;

    return-object v0
.end method

.method public static setDefaultImpl(Lhozonauto/carlan/IDisplayCallback;)Z
    .registers 2

    .line 113
    sget-object v0, Lhozonauto/carlan/IDisplayCallback$Stub$Proxy;->sDefaultImpl:Lhozonauto/carlan/IDisplayCallback;

    if-nez v0, :cond_c

    if-eqz p0, :cond_a

    .line 117
    sput-object p0, Lhozonauto/carlan/IDisplayCallback$Stub$Proxy;->sDefaultImpl:Lhozonauto/carlan/IDisplayCallback;

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0

    .line 114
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

    const-string v1, "hozonauto.carlan.IDisplayCallback"

    if-eq p1, v0, :cond_13

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_f

    .line 70
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 55
    :cond_f
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v0

    .line 60
    :cond_13
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 62
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 64
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 65
    invoke-interface {p0, p1, p2}, Lhozonauto/carlan/IDisplayCallback;->onDisplayFocusChanged(II)V

    return v0
.end method
