.class public abstract Lof/mediaserver/hz/aidl/IUsbMusicAidlInterface$Stub;
.super Landroid/os/Binder;
.source "IUsbMusicAidlInterface.java"

# interfaces
.implements Lof/mediaserver/hz/aidl/IUsbMusicAidlInterface;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lof/mediaserver/hz/aidl/IUsbMusicAidlInterface;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lof/mediaserver/hz/aidl/IUsbMusicAidlInterface$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "of.mediaserver.hz.aidl.IUsbMusicAidlInterface"

.field static final TRANSACTION_getState:I = 0x12

.field static final TRANSACTION_of_getCurrentProgress:I = 0x4

.field static final TRANSACTION_of_getTableName:I = 0xf

.field static final TRANSACTION_of_getUsbMusicItemInfo:I = 0x3

.field static final TRANSACTION_of_getUsbMusicRepeatMode:I = 0xb

.field static final TRANSACTION_of_isUsbMusicEnable:I = 0x2

.field static final TRANSACTION_of_jumpToPosition:I = 0xe

.field static final TRANSACTION_of_pause:I = 0x7

.field static final TRANSACTION_of_play:I = 0x8

.field static final TRANSACTION_of_playByMediaID:I = 0x10

.field static final TRANSACTION_of_registListener:I = 0xc

.field static final TRANSACTION_of_setUsbMusicRepeatMode:I = 0xa

.field static final TRANSACTION_of_skipNext:I = 0x6

.field static final TRANSACTION_of_skipPrev:I = 0x5

.field static final TRANSACTION_of_switchUsbMusicRepeatMode:I = 0x9

.field static final TRANSACTION_of_unregistListener:I = 0xd

.field static final TRANSACTION_of_updatePlaybackState:I = 0x11

.field static final TRANSACTION_of_usbMusicIsPlaying:I = 0x1


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 89
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "of.mediaserver.hz.aidl.IUsbMusicAidlInterface"

    .line 90
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lof/mediaserver/hz/aidl/IUsbMusicAidlInterface;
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
    const-string v0, "of.mediaserver.hz.aidl.IUsbMusicAidlInterface"

    .line 101
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 102
    instance-of v1, v0, Lof/mediaserver/hz/aidl/IUsbMusicAidlInterface;

    if-eqz v1, :cond_13

    .line 103
    check-cast v0, Lof/mediaserver/hz/aidl/IUsbMusicAidlInterface;

    return-object v0

    .line 105
    :cond_13
    new-instance v0, Lof/mediaserver/hz/aidl/IUsbMusicAidlInterface$Stub$Proxy;

    invoke-direct {v0, p0}, Lof/mediaserver/hz/aidl/IUsbMusicAidlInterface$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Lof/mediaserver/hz/aidl/IUsbMusicAidlInterface;
    .registers 1

    .line 706
    sget-object v0, Lof/mediaserver/hz/aidl/IUsbMusicAidlInterface$Stub$Proxy;->sDefaultImpl:Lof/mediaserver/hz/aidl/IUsbMusicAidlInterface;

    return-object v0
.end method

.method public static setDefaultImpl(Lof/mediaserver/hz/aidl/IUsbMusicAidlInterface;)Z
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "impl"
        }
    .end annotation

    .line 696
    sget-object v0, Lof/mediaserver/hz/aidl/IUsbMusicAidlInterface$Stub$Proxy;->sDefaultImpl:Lof/mediaserver/hz/aidl/IUsbMusicAidlInterface;

    if-nez v0, :cond_c

    if-eqz p0, :cond_a

    .line 700
    sput-object p0, Lof/mediaserver/hz/aidl/IUsbMusicAidlInterface$Stub$Proxy;->sDefaultImpl:Lof/mediaserver/hz/aidl/IUsbMusicAidlInterface;

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0

    .line 697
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

    const-string v2, "of.mediaserver.hz.aidl.IUsbMusicAidlInterface"

    if-eq p1, v0, :cond_12a

    packed-switch p1, :pswitch_data_12e

    .line 289
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 281
    :pswitch_10
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 282
    invoke-interface {p0}, Lof/mediaserver/hz/aidl/IUsbMusicAidlInterface;->getState()I

    move-result p1

    .line 283
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 284
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 274
    :pswitch_1e
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 275
    invoke-interface {p0}, Lof/mediaserver/hz/aidl/IUsbMusicAidlInterface;->of_updatePlaybackState()V

    .line 276
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 263
    :pswitch_28
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 265
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 267
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    .line 268
    invoke-interface {p0, p1, p2}, Lof/mediaserver/hz/aidl/IUsbMusicAidlInterface;->of_playByMediaID(Ljava/lang/String;Ljava/lang/String;)V

    .line 269
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 255
    :pswitch_3a
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 256
    invoke-interface {p0}, Lof/mediaserver/hz/aidl/IUsbMusicAidlInterface;->of_getTableName()Ljava/lang/String;

    move-result-object p1

    .line 257
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 258
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    .line 243
    :pswitch_48
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 245
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 247
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2

    .line 248
    invoke-interface {p0, p1, v2, v3}, Lof/mediaserver/hz/aidl/IUsbMusicAidlInterface;->of_jumpToPosition(IJ)I

    move-result p1

    .line 249
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 250
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 234
    :pswitch_5e
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 236
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface$Stub;->asInterface(Landroid/os/IBinder;)Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;

    move-result-object p1

    .line 237
    invoke-interface {p0, p1}, Lof/mediaserver/hz/aidl/IUsbMusicAidlInterface;->of_unregistListener(Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;)V

    .line 238
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 225
    :pswitch_70
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 227
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface$Stub;->asInterface(Landroid/os/IBinder;)Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;

    move-result-object p1

    .line 228
    invoke-interface {p0, p1}, Lof/mediaserver/hz/aidl/IUsbMusicAidlInterface;->of_registListener(Lof/mediaserver/hz/aidl/IUsbMusicCallBackInterface;)V

    .line 229
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 217
    :pswitch_82
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 218
    invoke-interface {p0}, Lof/mediaserver/hz/aidl/IUsbMusicAidlInterface;->of_getUsbMusicRepeatMode()I

    move-result p1

    .line 219
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 220
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 206
    :pswitch_90
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 208
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 210
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 211
    invoke-interface {p0, p1, p2}, Lof/mediaserver/hz/aidl/IUsbMusicAidlInterface;->of_setUsbMusicRepeatMode(II)V

    .line 212
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 197
    :pswitch_a2
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 199
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 200
    invoke-interface {p0, p1}, Lof/mediaserver/hz/aidl/IUsbMusicAidlInterface;->of_switchUsbMusicRepeatMode(I)V

    .line 201
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 188
    :pswitch_b0
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 190
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 191
    invoke-interface {p0, p1}, Lof/mediaserver/hz/aidl/IUsbMusicAidlInterface;->of_play(I)V

    .line 192
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 179
    :pswitch_be
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 181
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 182
    invoke-interface {p0, p1}, Lof/mediaserver/hz/aidl/IUsbMusicAidlInterface;->of_pause(I)V

    .line 183
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 170
    :pswitch_cc
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 172
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 173
    invoke-interface {p0, p1}, Lof/mediaserver/hz/aidl/IUsbMusicAidlInterface;->of_skipNext(I)V

    .line 174
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 161
    :pswitch_da
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 163
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 164
    invoke-interface {p0, p1}, Lof/mediaserver/hz/aidl/IUsbMusicAidlInterface;->of_skipPrev(I)V

    .line 165
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 153
    :pswitch_e8
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 154
    invoke-interface {p0}, Lof/mediaserver/hz/aidl/IUsbMusicAidlInterface;->of_getCurrentProgress()I

    move-result p1

    .line 155
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 156
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 139
    :pswitch_f6
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 140
    invoke-interface {p0}, Lof/mediaserver/hz/aidl/IUsbMusicAidlInterface;->of_getUsbMusicItemInfo()Lof/mediaserver/hz/aidl/UsbMusicItemInfo;

    move-result-object p1

    .line 141
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_109

    .line 143
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 144
    invoke-virtual {p1, p3, v1}, Lof/mediaserver/hz/aidl/UsbMusicItemInfo;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_10d

    :cond_109
    const/4 p1, 0x0

    .line 147
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    :goto_10d
    return v1

    .line 131
    :pswitch_10e
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 132
    invoke-interface {p0}, Lof/mediaserver/hz/aidl/IUsbMusicAidlInterface;->of_isUsbMusicEnable()Z

    move-result p1

    .line 133
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 134
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 123
    :pswitch_11c
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 124
    invoke-interface {p0}, Lof/mediaserver/hz/aidl/IUsbMusicAidlInterface;->of_usbMusicIsPlaying()Z

    move-result p1

    .line 125
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 126
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 118
    :cond_12a
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    :pswitch_data_12e
    .packed-switch 0x1
        :pswitch_11c
        :pswitch_10e
        :pswitch_f6
        :pswitch_e8
        :pswitch_da
        :pswitch_cc
        :pswitch_be
        :pswitch_b0
        :pswitch_a2
        :pswitch_90
        :pswitch_82
        :pswitch_70
        :pswitch_5e
        :pswitch_48
        :pswitch_3a
        :pswitch_28
        :pswitch_1e
        :pswitch_10
    .end packed-switch
.end method
