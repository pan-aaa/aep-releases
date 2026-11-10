.class public abstract Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Stub;
.super Landroid/os/Binder;
.source "INavInfoListener.java"

# interfaces
.implements Lcom/hozonauto/maplibs/navinfo/INavInfoListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/maplibs/navinfo/INavInfoListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "com.hozonauto.maplibs.navinfo.INavInfoListener"

.field static final TRANSACTION_onCardStatusChanged:I = 0x3

.field static final TRANSACTION_onHighWayInfo:I = 0x5

.field static final TRANSACTION_onLaneInfo:I = 0x2

.field static final TRANSACTION_onNePointInfo:I = 0x6

.field static final TRANSACTION_onSignalInfo:I = 0x7

.field static final TRANSACTION_onSpeedLimit:I = 0x4

.field static final TRANSACTION_onTbtInfo:I = 0x1


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 48
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "com.hozonauto.maplibs.navinfo.INavInfoListener"

    .line 49
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/hozonauto/maplibs/navinfo/INavInfoListener;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const-string v0, "com.hozonauto.maplibs.navinfo.INavInfoListener"

    .line 60
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 61
    instance-of v1, v0, Lcom/hozonauto/maplibs/navinfo/INavInfoListener;

    if-eqz v1, :cond_13

    .line 62
    check-cast v0, Lcom/hozonauto/maplibs/navinfo/INavInfoListener;

    return-object v0

    .line 64
    :cond_13
    new-instance v0, Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Stub$Proxy;

    invoke-direct {v0, p0}, Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Lcom/hozonauto/maplibs/navinfo/INavInfoListener;
    .registers 1

    .line 377
    sget-object v0, Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Stub$Proxy;->sDefaultImpl:Lcom/hozonauto/maplibs/navinfo/INavInfoListener;

    return-object v0
.end method

.method public static setDefaultImpl(Lcom/hozonauto/maplibs/navinfo/INavInfoListener;)Z
    .registers 2

    .line 367
    sget-object v0, Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Stub$Proxy;->sDefaultImpl:Lcom/hozonauto/maplibs/navinfo/INavInfoListener;

    if-nez v0, :cond_c

    if-eqz p0, :cond_a

    .line 371
    sput-object p0, Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Stub$Proxy;->sDefaultImpl:Lcom/hozonauto/maplibs/navinfo/INavInfoListener;

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0

    .line 368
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

    const-string v2, "com.hozonauto.maplibs.navinfo.INavInfoListener"

    if-eq p1, v0, :cond_b0

    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_b4

    .line 171
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 160
    :pswitch_11
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 162
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 164
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 165
    invoke-interface {p0, p1, p2}, Lcom/hozonauto/maplibs/navinfo/INavInfoListener;->onSignalInfo(II)V

    .line 166
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 146
    :pswitch_23
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 148
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_35

    .line 149
    sget-object p1, Lcom/hozonauto/maplibs/navinfo/NePointInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    move-object v0, p1

    check-cast v0, Lcom/hozonauto/maplibs/navinfo/NePointInfo;

    .line 154
    :cond_35
    invoke-interface {p0, v0}, Lcom/hozonauto/maplibs/navinfo/INavInfoListener;->onNePointInfo(Lcom/hozonauto/maplibs/navinfo/NePointInfo;)V

    .line 155
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 132
    :pswitch_3c
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 134
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_4e

    .line 135
    sget-object p1, Lcom/hozonauto/maplibs/navinfo/NeHighInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    move-object v0, p1

    check-cast v0, Lcom/hozonauto/maplibs/navinfo/NeHighInfo;

    .line 140
    :cond_4e
    invoke-interface {p0, v0}, Lcom/hozonauto/maplibs/navinfo/INavInfoListener;->onHighWayInfo(Lcom/hozonauto/maplibs/navinfo/NeHighInfo;)V

    .line 141
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 119
    :pswitch_55
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 121
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 123
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    if-eqz p4, :cond_64

    move p4, v1

    goto :goto_65

    :cond_64
    const/4 p4, 0x0

    .line 125
    :goto_65
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 126
    invoke-interface {p0, p1, p4, p2}, Lcom/hozonauto/maplibs/navinfo/INavInfoListener;->onSpeedLimit(IZI)V

    .line 127
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 110
    :pswitch_70
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 112
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 113
    invoke-interface {p0, p1}, Lcom/hozonauto/maplibs/navinfo/INavInfoListener;->onCardStatusChanged(I)V

    .line 114
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 96
    :pswitch_7e
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 98
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_90

    .line 99
    sget-object p1, Lcom/hozonauto/maplibs/navinfo/LaneInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    move-object v0, p1

    check-cast v0, Lcom/hozonauto/maplibs/navinfo/LaneInfo;

    .line 104
    :cond_90
    invoke-interface {p0, v0}, Lcom/hozonauto/maplibs/navinfo/INavInfoListener;->onLaneInfo(Lcom/hozonauto/maplibs/navinfo/LaneInfo;)V

    .line 105
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 82
    :pswitch_97
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 84
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_a9

    .line 85
    sget-object p1, Lcom/hozonauto/maplibs/navinfo/TbtInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    move-object v0, p1

    check-cast v0, Lcom/hozonauto/maplibs/navinfo/TbtInfo;

    .line 90
    :cond_a9
    invoke-interface {p0, v0}, Lcom/hozonauto/maplibs/navinfo/INavInfoListener;->onTbtInfo(Lcom/hozonauto/maplibs/navinfo/TbtInfo;)V

    .line 91
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 77
    :cond_b0
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    :pswitch_data_b4
    .packed-switch 0x1
        :pswitch_97
        :pswitch_7e
        :pswitch_70
        :pswitch_55
        :pswitch_3c
        :pswitch_23
        :pswitch_11
    .end packed-switch
.end method
