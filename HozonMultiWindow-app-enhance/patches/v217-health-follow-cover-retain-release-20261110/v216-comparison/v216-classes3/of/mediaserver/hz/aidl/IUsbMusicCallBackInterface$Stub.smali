.class public abstract Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface$Stub;
.super Landroid/os/Binder;
.source "IUsbMusicCallBackInterface.java"

# interfaces
.implements Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "of.mediaserver.hz.aidl.IUsbMusicCallBackInterface"

.field static final TRANSACTION_onActionFeedBack:I = 0x5

.field static final TRANSACTION_onLyricListChanged:I = 0x6

.field static final TRANSACTION_onMediaInfoChanged:I = 0x1

.field static final TRANSACTION_onPlayStateChanged:I = 0x3

.field static final TRANSACTION_onProgressChanged:I = 0x2

.field static final TRANSACTION_onRepeatModeChanged:I = 0x4


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 77
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "of.mediaserver.hz.aidl.IUsbMusicCallBackInterface"

    .line 78
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "obj"
        }
    .end annotation

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const-string v0, "of.mediaserver.hz.aidl.IUsbMusicCallBackInterface"

    .line 89
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 90
    instance-of v1, v0, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;

    if-eqz v1, :cond_13

    .line 91
    check-cast v0, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;

    return-object v0

    .line 93
    :cond_13
    new-instance v0, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface$Stub$Proxy;

    invoke-direct {v0, p0}, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;
    .registers 1

    .line 381
    sget-object v0, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface$Stub$Proxy;->sDefaultImpl:Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;

    return-object v0
.end method

.method public static setDefaultImpl(Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;)Z
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "impl"
        }
    .end annotation

    .line 371
    sget-object v0, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface$Stub$Proxy;->sDefaultImpl:Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;

    if-nez v0, :cond_c

    if-eqz p0, :cond_a

    .line 375
    sput-object p0, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface$Stub$Proxy;->sDefaultImpl:Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0

    .line 372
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
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "code",
            "data",
            "reply",
            "flags"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const v0, 0x5f4e5446

    const/4 v1, 0x1

    const-string v2, "of.mediaserver.hz.aidl.IUsbMusicCallBackInterface"

    if-eq p1, v0, :cond_85

    packed-switch p1, :pswitch_data_8a

    .line 178
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 167
    :pswitch_10
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 169
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 171
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object p2

    .line 172
    invoke-interface {p0, p1, p2}, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;->onLyricListChanged(ILjava/util/List;)V

    .line 173
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 152
    :pswitch_22
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 154
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 156
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 158
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    .line 160
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 161
    invoke-interface {p0, p1, p4, v0, p2}, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;->onActionFeedBack(IILjava/lang/String;I)V

    .line 162
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 143
    :pswitch_3c
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 145
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 146
    invoke-interface {p0, p1}, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;->onRepeatModeChanged(I)V

    .line 147
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 134
    :pswitch_4a
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 136
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_55

    move p1, v1

    goto :goto_56

    :cond_55
    const/4 p1, 0x0

    .line 137
    :goto_56
    invoke-interface {p0, p1}, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;->onPlayStateChanged(Z)V

    .line 138
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 125
    :pswitch_5d
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 127
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 128
    invoke-interface {p0, p1}, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;->onProgressChanged(I)V

    .line 129
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 111
    :pswitch_6b
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 113
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_7d

    .line 114
    sget-object p1, Lof/mediaserver/hz/HzMediaInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lof/mediaserver/hz/HzMediaInfo;

    goto :goto_7e

    :cond_7d
    const/4 p1, 0x0

    .line 119
    :goto_7e
    invoke-interface {p0, p1}, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;->onMediaInfoChanged(Lof/mediaserver/hz/HzMediaInfo;)V

    .line 120
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 106
    :cond_85
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    nop

    :pswitch_data_8a
    .packed-switch 0x1
        :pswitch_6b
        :pswitch_5d
        :pswitch_4a
        :pswitch_3c
        :pswitch_22
        :pswitch_10
    .end packed-switch
.end method
