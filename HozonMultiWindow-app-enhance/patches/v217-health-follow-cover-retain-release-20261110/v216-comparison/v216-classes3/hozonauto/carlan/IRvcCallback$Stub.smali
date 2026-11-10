.class public abstract Lhozonauto/carlan/IRvcCallback$Stub;
.super Landroid/os/Binder;
.source "IRvcCallback.java"

# interfaces
.implements Lhozonauto/carlan/IRvcCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lhozonauto/carlan/IRvcCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lhozonauto/carlan/IRvcCallback$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "hozonauto.carlan.IRvcCallback"

.field static final TRANSACTION_onRvcStatusChanged:I = 0x1

.field static final TRANSACTION_onVedioStatusChanged:I = 0x2


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 29
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "hozonauto.carlan.IRvcCallback"

    .line 30
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lhozonauto/carlan/IRvcCallback;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const-string v0, "hozonauto.carlan.IRvcCallback"

    .line 41
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 42
    instance-of v1, v0, Lhozonauto/carlan/IRvcCallback;

    if-eqz v1, :cond_13

    .line 43
    check-cast v0, Lhozonauto/carlan/IRvcCallback;

    return-object v0

    .line 45
    :cond_13
    new-instance v0, Lhozonauto/carlan/IRvcCallback$Stub$Proxy;

    invoke-direct {v0, p0}, Lhozonauto/carlan/IRvcCallback$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Lhozonauto/carlan/IRvcCallback;
    .registers 1

    .line 148
    sget-object v0, Lhozonauto/carlan/IRvcCallback$Stub$Proxy;->sDefaultImpl:Lhozonauto/carlan/IRvcCallback;

    return-object v0
.end method

.method public static setDefaultImpl(Lhozonauto/carlan/IRvcCallback;)Z
    .registers 2

    .line 138
    sget-object v0, Lhozonauto/carlan/IRvcCallback$Stub$Proxy;->sDefaultImpl:Lhozonauto/carlan/IRvcCallback;

    if-nez v0, :cond_c

    if-eqz p0, :cond_a

    .line 142
    sput-object p0, Lhozonauto/carlan/IRvcCallback$Stub$Proxy;->sDefaultImpl:Lhozonauto/carlan/IRvcCallback;

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0

    .line 139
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
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    const-string v2, "hozonauto.carlan.IRvcCallback"

    if-eq p1, v1, :cond_25

    const/4 v3, 0x2

    if-eq p1, v3, :cond_17

    const v0, 0x5f4e5446

    if-eq p1, v0, :cond_13

    .line 79
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 58
    :cond_13
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    .line 71
    :cond_17
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 73
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_21

    move v0, v1

    .line 74
    :cond_21
    invoke-interface {p0, v0}, Lhozonauto/carlan/IRvcCallback;->onVedioStatusChanged(Z)V

    return v1

    .line 63
    :cond_25
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 65
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_2f

    move v0, v1

    .line 66
    :cond_2f
    invoke-interface {p0, v0}, Lhozonauto/carlan/IRvcCallback;->onRvcStatusChanged(Z)V

    return v1
.end method
