.class public abstract Lcom/hozonauto/bridge/MultiWindowInterface$Stub;
.super Landroid/os/Binder;
.source "MultiWindowInterface.java"

# interfaces
.implements Lcom/hozonauto/bridge/MultiWindowInterface;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/bridge/MultiWindowInterface;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/bridge/MultiWindowInterface$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "com.hozonauto.bridge.MultiWindowInterface"

.field static final TRANSACTION_mapSendMsgToUnity:I = 0x3

.field static final TRANSACTION_registerMultiWindowInterface:I = 0x4

.field static final TRANSACTION_sendMsgToUnity:I = 0x1

.field static final TRANSACTION_vcSendMsgToUnity:I = 0x2


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 33
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "com.hozonauto.bridge.MultiWindowInterface"

    .line 34
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/hozonauto/bridge/MultiWindowInterface;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const-string v0, "com.hozonauto.bridge.MultiWindowInterface"

    .line 45
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 46
    instance-of v1, v0, Lcom/hozonauto/bridge/MultiWindowInterface;

    if-eqz v1, :cond_13

    .line 47
    check-cast v0, Lcom/hozonauto/bridge/MultiWindowInterface;

    return-object v0

    .line 49
    :cond_13
    new-instance v0, Lcom/hozonauto/bridge/MultiWindowInterface$Stub$Proxy;

    invoke-direct {v0, p0}, Lcom/hozonauto/bridge/MultiWindowInterface$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Lcom/hozonauto/bridge/MultiWindowInterface;
    .registers 1

    .line 252
    sget-object v0, Lcom/hozonauto/bridge/MultiWindowInterface$Stub$Proxy;->sDefaultImpl:Lcom/hozonauto/bridge/MultiWindowInterface;

    return-object v0
.end method

.method public static setDefaultImpl(Lcom/hozonauto/bridge/MultiWindowInterface;)Z
    .registers 2

    .line 242
    sget-object v0, Lcom/hozonauto/bridge/MultiWindowInterface$Stub$Proxy;->sDefaultImpl:Lcom/hozonauto/bridge/MultiWindowInterface;

    if-nez v0, :cond_c

    if-eqz p0, :cond_a

    .line 246
    sput-object p0, Lcom/hozonauto/bridge/MultiWindowInterface$Stub$Proxy;->sDefaultImpl:Lcom/hozonauto/bridge/MultiWindowInterface;

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0

    .line 243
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

    const/4 v0, 0x1

    const-string v1, "com.hozonauto.bridge.MultiWindowInterface"

    if-eq p1, v0, :cond_6d

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-eq p1, v2, :cond_50

    const/4 v2, 0x3

    if-eq p1, v2, :cond_33

    const/4 v2, 0x4

    if-eq p1, v2, :cond_1d

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_19

    .line 121
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 62
    :cond_19
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v0

    .line 110
    :cond_1d
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 112
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 114
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p2

    invoke-static {p2}, Lcom/hozonauto/bridge/MultiWindowCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/hozonauto/bridge/MultiWindowCallback;

    move-result-object p2

    .line 115
    invoke-interface {p0, p1, p2}, Lcom/hozonauto/bridge/MultiWindowInterface;->registerMultiWindowInterface(Ljava/lang/String;Lcom/hozonauto/bridge/MultiWindowCallback;)V

    .line 116
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0

    .line 94
    :cond_33
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 96
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 98
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    if-eqz p4, :cond_49

    .line 99
    sget-object p4, Lcom/hozonauto/bridge/bean/CarMapData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p4, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p2

    move-object v3, p2

    check-cast v3, Lcom/hozonauto/bridge/bean/CarMapData;

    .line 104
    :cond_49
    invoke-interface {p0, p1, v3}, Lcom/hozonauto/bridge/MultiWindowInterface;->mapSendMsgToUnity(Ljava/lang/String;Lcom/hozonauto/bridge/bean/CarMapData;)V

    .line 105
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0

    .line 78
    :cond_50
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 80
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 82
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    if-eqz p4, :cond_66

    .line 83
    sget-object p4, Lcom/hozonauto/bridge/bean/CarSettingData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p4, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p2

    move-object v3, p2

    check-cast v3, Lcom/hozonauto/bridge/bean/CarSettingData;

    .line 88
    :cond_66
    invoke-interface {p0, p1, v3}, Lcom/hozonauto/bridge/MultiWindowInterface;->vcSendMsgToUnity(Ljava/lang/String;Lcom/hozonauto/bridge/bean/CarSettingData;)V

    .line 89
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0

    .line 67
    :cond_6d
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 69
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 71
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    .line 72
    invoke-interface {p0, p1, p2}, Lcom/hozonauto/bridge/MultiWindowInterface;->sendMsgToUnity(Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0
.end method
