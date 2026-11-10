.class public abstract Lhozonauto/carlan/IUpdate$Stub;
.super Landroid/os/Binder;
.source "IUpdate.java"

# interfaces
.implements Lhozonauto/carlan/IUpdate;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lhozonauto/carlan/IUpdate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lhozonauto/carlan/IUpdate$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "hozonauto.carlan.IUpdate"

.field static final TRANSACTION_applyUpdate:I = 0x4

.field static final TRANSACTION_download:I = 0x3

.field static final TRANSACTION_factoryReset:I = 0x5

.field static final TRANSACTION_reboot:I = 0x6

.field static final TRANSACTION_registerUpdateListener:I = 0x1

.field static final TRANSACTION_unregisterUpdateListener:I = 0x2


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 66
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "hozonauto.carlan.IUpdate"

    .line 67
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lhozonauto/carlan/IUpdate;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const-string v0, "hozonauto.carlan.IUpdate"

    .line 78
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 79
    instance-of v1, v0, Lhozonauto/carlan/IUpdate;

    if-eqz v1, :cond_13

    .line 80
    check-cast v0, Lhozonauto/carlan/IUpdate;

    return-object v0

    .line 82
    :cond_13
    new-instance v0, Lhozonauto/carlan/IUpdate$Stub$Proxy;

    invoke-direct {v0, p0}, Lhozonauto/carlan/IUpdate$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Lhozonauto/carlan/IUpdate;
    .registers 1

    .line 341
    sget-object v0, Lhozonauto/carlan/IUpdate$Stub$Proxy;->sDefaultImpl:Lhozonauto/carlan/IUpdate;

    return-object v0
.end method

.method public static setDefaultImpl(Lhozonauto/carlan/IUpdate;)Z
    .registers 2

    .line 331
    sget-object v0, Lhozonauto/carlan/IUpdate$Stub$Proxy;->sDefaultImpl:Lhozonauto/carlan/IUpdate;

    if-nez v0, :cond_c

    if-eqz p0, :cond_a

    .line 335
    sput-object p0, Lhozonauto/carlan/IUpdate$Stub$Proxy;->sDefaultImpl:Lhozonauto/carlan/IUpdate;

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0

    .line 332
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

    const v0, 0x5f4e5446

    const/4 v1, 0x1

    const-string v2, "hozonauto.carlan.IUpdate"

    if-eq p1, v0, :cond_78

    packed-switch p1, :pswitch_data_7c

    .line 156
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 148
    :pswitch_10
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 149
    invoke-interface {p0}, Lhozonauto/carlan/IUpdate;->reboot()I

    move-result p1

    .line 150
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 151
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 140
    :pswitch_1e
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 141
    invoke-interface {p0}, Lhozonauto/carlan/IUpdate;->factoryReset()I

    move-result p1

    .line 142
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 143
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 128
    :pswitch_2c
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 130
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 132
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    .line 133
    invoke-interface {p0, p1, p2}, Lhozonauto/carlan/IUpdate;->applyUpdate(ILjava/lang/String;)I

    move-result p1

    .line 134
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 135
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 118
    :pswitch_42
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 120
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 121
    invoke-interface {p0, p1}, Lhozonauto/carlan/IUpdate;->download(Ljava/lang/String;)I

    move-result p1

    .line 122
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 123
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 109
    :pswitch_54
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 111
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lhozonauto/carlan/IUpdateCallback$Stub;->asInterface(Landroid/os/IBinder;)Lhozonauto/carlan/IUpdateCallback;

    move-result-object p1

    .line 112
    invoke-interface {p0, p1}, Lhozonauto/carlan/IUpdate;->unregisterUpdateListener(Lhozonauto/carlan/IUpdateCallback;)V

    .line 113
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 100
    :pswitch_66
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 102
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lhozonauto/carlan/IUpdateCallback$Stub;->asInterface(Landroid/os/IBinder;)Lhozonauto/carlan/IUpdateCallback;

    move-result-object p1

    .line 103
    invoke-interface {p0, p1}, Lhozonauto/carlan/IUpdate;->registerUpdateListener(Lhozonauto/carlan/IUpdateCallback;)V

    .line 104
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 95
    :cond_78
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    :pswitch_data_7c
    .packed-switch 0x1
        :pswitch_66
        :pswitch_54
        :pswitch_42
        :pswitch_2c
        :pswitch_1e
        :pswitch_10
    .end packed-switch
.end method
