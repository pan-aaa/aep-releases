.class public abstract Lcom/hozonauto/maplibs/navinfo/INavInfoService$Stub;
.super Landroid/os/Binder;
.source "INavInfoService.java"

# interfaces
.implements Lcom/hozonauto/maplibs/navinfo/INavInfoService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/maplibs/navinfo/INavInfoService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/maplibs/navinfo/INavInfoService$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "com.hozonauto.maplibs.navinfo.INavInfoService"

.field static final TRANSACTION_getLastLocation:I = 0x4

.field static final TRANSACTION_registerListener:I = 0x1

.field static final TRANSACTION_sendCommand:I = 0x3

.field static final TRANSACTION_unRegisterListener:I = 0x2


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 40
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "com.hozonauto.maplibs.navinfo.INavInfoService"

    .line 41
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/hozonauto/maplibs/navinfo/INavInfoService;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const-string v0, "com.hozonauto.maplibs.navinfo.INavInfoService"

    .line 52
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 53
    instance-of v1, v0, Lcom/hozonauto/maplibs/navinfo/INavInfoService;

    if-eqz v1, :cond_13

    .line 54
    check-cast v0, Lcom/hozonauto/maplibs/navinfo/INavInfoService;

    return-object v0

    .line 56
    :cond_13
    new-instance v0, Lcom/hozonauto/maplibs/navinfo/INavInfoService$Stub$Proxy;

    invoke-direct {v0, p0}, Lcom/hozonauto/maplibs/navinfo/INavInfoService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Lcom/hozonauto/maplibs/navinfo/INavInfoService;
    .registers 1

    .line 240
    sget-object v0, Lcom/hozonauto/maplibs/navinfo/INavInfoService$Stub$Proxy;->sDefaultImpl:Lcom/hozonauto/maplibs/navinfo/INavInfoService;

    return-object v0
.end method

.method public static setDefaultImpl(Lcom/hozonauto/maplibs/navinfo/INavInfoService;)Z
    .registers 2

    .line 230
    sget-object v0, Lcom/hozonauto/maplibs/navinfo/INavInfoService$Stub$Proxy;->sDefaultImpl:Lcom/hozonauto/maplibs/navinfo/INavInfoService;

    if-nez v0, :cond_c

    if-eqz p0, :cond_a

    .line 234
    sput-object p0, Lcom/hozonauto/maplibs/navinfo/INavInfoService$Stub$Proxy;->sDefaultImpl:Lcom/hozonauto/maplibs/navinfo/INavInfoService;

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0

    .line 231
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

    const-string v1, "com.hozonauto.maplibs.navinfo.INavInfoService"

    if-eq p1, v0, :cond_54

    const/4 v2, 0x2

    if-eq p1, v2, :cond_42

    const/4 v2, 0x3

    if-eq p1, v2, :cond_34

    const/4 v2, 0x4

    if-eq p1, v2, :cond_1c

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_18

    .line 115
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 69
    :cond_18
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v0

    .line 101
    :cond_1c
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 102
    invoke-interface {p0}, Lcom/hozonauto/maplibs/navinfo/INavInfoService;->getLastLocation()Lcom/hozonauto/maplibs/navinfo/AidlLocation;

    move-result-object p1

    .line 103
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_2f

    .line 105
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 106
    invoke-virtual {p1, p3, v0}, Lcom/hozonauto/maplibs/navinfo/AidlLocation;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_33

    :cond_2f
    const/4 p1, 0x0

    .line 109
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    :goto_33
    return v0

    .line 92
    :cond_34
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 94
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 95
    invoke-interface {p0, p1}, Lcom/hozonauto/maplibs/navinfo/INavInfoService;->sendCommand(I)V

    .line 96
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0

    .line 83
    :cond_42
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 85
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Stub;->asInterface(Landroid/os/IBinder;)Lcom/hozonauto/maplibs/navinfo/INavInfoListener;

    move-result-object p1

    .line 86
    invoke-interface {p0, p1}, Lcom/hozonauto/maplibs/navinfo/INavInfoService;->unRegisterListener(Lcom/hozonauto/maplibs/navinfo/INavInfoListener;)V

    .line 87
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0

    .line 74
    :cond_54
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 76
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Stub;->asInterface(Landroid/os/IBinder;)Lcom/hozonauto/maplibs/navinfo/INavInfoListener;

    move-result-object p1

    .line 77
    invoke-interface {p0, p1}, Lcom/hozonauto/maplibs/navinfo/INavInfoService;->registerListener(Lcom/hozonauto/maplibs/navinfo/INavInfoListener;)V

    .line 78
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0
.end method
