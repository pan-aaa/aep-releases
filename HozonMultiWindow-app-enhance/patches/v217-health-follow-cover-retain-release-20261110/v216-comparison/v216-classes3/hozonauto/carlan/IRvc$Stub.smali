.class public abstract Lhozonauto/carlan/IRvc$Stub;
.super Landroid/os/Binder;
.source "IRvc.java"

# interfaces
.implements Lhozonauto/carlan/IRvc;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lhozonauto/carlan/IRvc;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lhozonauto/carlan/IRvc$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "hozonauto.carlan.IRvc"

.field static final TRANSACTION_get:I = 0x5

.field static final TRANSACTION_op:I = 0x3

.field static final TRANSACTION_registerRvcListener:I = 0x1

.field static final TRANSACTION_set:I = 0x4

.field static final TRANSACTION_unregisterRvcListener:I = 0x2


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 55
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "hozonauto.carlan.IRvc"

    .line 56
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lhozonauto/carlan/IRvc;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const-string v0, "hozonauto.carlan.IRvc"

    .line 67
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 68
    instance-of v1, v0, Lhozonauto/carlan/IRvc;

    if-eqz v1, :cond_13

    .line 69
    check-cast v0, Lhozonauto/carlan/IRvc;

    return-object v0

    .line 71
    :cond_13
    new-instance v0, Lhozonauto/carlan/IRvc$Stub$Proxy;

    invoke-direct {v0, p0}, Lhozonauto/carlan/IRvc$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Lhozonauto/carlan/IRvc;
    .registers 1

    .line 300
    sget-object v0, Lhozonauto/carlan/IRvc$Stub$Proxy;->sDefaultImpl:Lhozonauto/carlan/IRvc;

    return-object v0
.end method

.method public static setDefaultImpl(Lhozonauto/carlan/IRvc;)Z
    .registers 2

    .line 290
    sget-object v0, Lhozonauto/carlan/IRvc$Stub$Proxy;->sDefaultImpl:Lhozonauto/carlan/IRvc;

    if-nez v0, :cond_c

    if-eqz p0, :cond_a

    .line 294
    sput-object p0, Lhozonauto/carlan/IRvc$Stub$Proxy;->sDefaultImpl:Lhozonauto/carlan/IRvc;

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0

    .line 291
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

    const-string v1, "hozonauto.carlan.IRvc"

    if-eq p1, v0, :cond_6f

    const/4 v2, 0x2

    if-eq p1, v2, :cond_5d

    const/4 v2, 0x3

    if-eq p1, v2, :cond_47

    const/4 v2, 0x4

    if-eq p1, v2, :cond_31

    const/4 v2, 0x5

    if-eq p1, v2, :cond_1f

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_1b

    .line 141
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 84
    :cond_1b
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v0

    .line 131
    :cond_1f
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 133
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 134
    invoke-interface {p0, p1}, Lhozonauto/carlan/IRvc;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 135
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 136
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v0

    .line 119
    :cond_31
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 121
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 123
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    .line 124
    invoke-interface {p0, p1, p2}, Lhozonauto/carlan/IRvc;->set(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    .line 125
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 126
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v0

    .line 107
    :cond_47
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 109
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 111
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 112
    invoke-interface {p0, p1, p2}, Lhozonauto/carlan/IRvc;->op(Ljava/lang/String;I)Z

    move-result p1

    .line 113
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 114
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v0

    .line 98
    :cond_5d
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 100
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lhozonauto/carlan/IRvcCallback$Stub;->asInterface(Landroid/os/IBinder;)Lhozonauto/carlan/IRvcCallback;

    move-result-object p1

    .line 101
    invoke-interface {p0, p1}, Lhozonauto/carlan/IRvc;->unregisterRvcListener(Lhozonauto/carlan/IRvcCallback;)V

    .line 102
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0

    .line 89
    :cond_6f
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 91
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lhozonauto/carlan/IRvcCallback$Stub;->asInterface(Landroid/os/IBinder;)Lhozonauto/carlan/IRvcCallback;

    move-result-object p1

    .line 92
    invoke-interface {p0, p1}, Lhozonauto/carlan/IRvc;->registerRvcListener(Lhozonauto/carlan/IRvcCallback;)V

    .line 93
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0
.end method
