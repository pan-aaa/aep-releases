.class public abstract Lhozonauto/carlan/IUpdateCallback$Stub;
.super Landroid/os/Binder;
.source "IUpdateCallback.java"

# interfaces
.implements Lhozonauto/carlan/IUpdateCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lhozonauto/carlan/IUpdateCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lhozonauto/carlan/IUpdateCallback$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "hozonauto.carlan.IUpdateCallback"

.field static final TRANSACTION_onDownLoadStatuschanged:I = 0x1

.field static final TRANSACTION_onResetFactoryStatusChanged:I = 0x5

.field static final TRANSACTION_onUpdateProgressChanged:I = 0x3

.field static final TRANSACTION_onUpdateStatusChanged:I = 0x4


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 35
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "hozonauto.carlan.IUpdateCallback"

    .line 36
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lhozonauto/carlan/IUpdateCallback;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const-string v0, "hozonauto.carlan.IUpdateCallback"

    .line 47
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 48
    instance-of v1, v0, Lhozonauto/carlan/IUpdateCallback;

    if-eqz v1, :cond_13

    .line 49
    check-cast v0, Lhozonauto/carlan/IUpdateCallback;

    return-object v0

    .line 51
    :cond_13
    new-instance v0, Lhozonauto/carlan/IUpdateCallback$Stub$Proxy;

    invoke-direct {v0, p0}, Lhozonauto/carlan/IUpdateCallback$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Lhozonauto/carlan/IUpdateCallback;
    .registers 1

    .line 210
    sget-object v0, Lhozonauto/carlan/IUpdateCallback$Stub$Proxy;->sDefaultImpl:Lhozonauto/carlan/IUpdateCallback;

    return-object v0
.end method

.method public static setDefaultImpl(Lhozonauto/carlan/IUpdateCallback;)Z
    .registers 2

    .line 200
    sget-object v0, Lhozonauto/carlan/IUpdateCallback$Stub$Proxy;->sDefaultImpl:Lhozonauto/carlan/IUpdateCallback;

    if-nez v0, :cond_c

    if-eqz p0, :cond_a

    .line 204
    sput-object p0, Lhozonauto/carlan/IUpdateCallback$Stub$Proxy;->sDefaultImpl:Lhozonauto/carlan/IUpdateCallback;

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0

    .line 201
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

    const-string v1, "hozonauto.carlan.IUpdateCallback"

    if-eq p1, v0, :cond_45

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_41

    const/4 v2, 0x3

    if-eq p1, v2, :cond_32

    const/4 v2, 0x4

    if-eq p1, v2, :cond_23

    const/4 v2, 0x5

    if-eq p1, v2, :cond_18

    .line 105
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 97
    :cond_18
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 99
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 100
    invoke-interface {p0, p1}, Lhozonauto/carlan/IUpdateCallback;->onResetFactoryStatusChanged(I)V

    return v0

    .line 87
    :cond_23
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 89
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 91
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 92
    invoke-interface {p0, p1, p2}, Lhozonauto/carlan/IUpdateCallback;->onUpdateStatusChanged(II)V

    return v0

    .line 77
    :cond_32
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 79
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 81
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 82
    invoke-interface {p0, p1, p2}, Lhozonauto/carlan/IUpdateCallback;->onUpdateProgressChanged(II)V

    return v0

    .line 64
    :cond_41
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v0

    .line 69
    :cond_45
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 71
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 72
    invoke-interface {p0, p1}, Lhozonauto/carlan/IUpdateCallback;->onDownLoadStatuschanged(I)V

    return v0
.end method
