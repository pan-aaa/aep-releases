.class public abstract Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface$Stub;
.super Landroid/os/Binder;
.source "IAudioSourceInfoCallbackInterface.java"

# interfaces
.implements Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "of.mediaserver.hz.IAudioSourceInfoCallbackInterface"

.field static final TRANSACTION_on30SongsNewPlayStateChanged:I = 0x9

.field static final TRANSACTION_on30SongsPerDayChanged:I = 0x6

.field static final TRANSACTION_on30SongsPerDayPlayStateChanged:I = 0x7

.field static final TRANSACTION_onLyricChanged:I = 0x5

.field static final TRANSACTION_onMediaInfoChanged:I = 0x1

.field static final TRANSACTION_onMediaSourceChanged:I = 0x8

.field static final TRANSACTION_onPlayStateChanged:I = 0x3

.field static final TRANSACTION_onProgressChanged:I = 0x2

.field static final TRANSACTION_onRepeatModeChanged:I = 0x4


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 77
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "of.mediaserver.hz.IAudioSourceInfoCallbackInterface"

    .line 78
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;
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
    const-string v0, "of.mediaserver.hz.IAudioSourceInfoCallbackInterface"

    .line 89
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 90
    instance-of v1, v0, Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;

    if-eqz v1, :cond_13

    .line 91
    check-cast v0, Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;

    return-object v0

    .line 93
    :cond_13
    new-instance v0, Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface$Stub$Proxy;

    invoke-direct {v0, p0}, Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;
    .registers 1

    .line 463
    sget-object v0, Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface$Stub$Proxy;->sDefaultImpl:Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;

    return-object v0
.end method

.method public static setDefaultImpl(Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;)Z
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "impl"
        }
    .end annotation

    .line 453
    sget-object v0, Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface$Stub$Proxy;->sDefaultImpl:Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;

    if-nez v0, :cond_c

    if-eqz p0, :cond_a

    .line 457
    sput-object p0, Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface$Stub$Proxy;->sDefaultImpl:Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0

    .line 454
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

    const-string v2, "of.mediaserver.hz.IAudioSourceInfoCallbackInterface"

    if-eq p1, v0, :cond_bb

    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_c0

    .line 209
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 198
    :pswitch_11
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 200
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 202
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 203
    invoke-interface {p0, p1, p2}, Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;->on30SongsNewPlayStateChanged(II)V

    .line 204
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 189
    :pswitch_23
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 191
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 192
    invoke-interface {p0, p1}, Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;->onMediaSourceChanged(I)V

    .line 193
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 178
    :pswitch_31
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 180
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 182
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_3f

    move v0, v1

    .line 183
    :cond_3f
    invoke-interface {p0, p1, v0}, Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;->on30SongsPerDayPlayStateChanged(IZ)V

    .line 184
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 167
    :pswitch_46
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 169
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 171
    sget-object p4, Lof/mediaserver/hz/HzMediaInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p4}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object p2

    .line 172
    invoke-interface {p0, p1, p2}, Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;->on30SongsPerDayChanged(ILjava/util/List;)V

    .line 173
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 156
    :pswitch_5a
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 158
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 160
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object p2

    .line 161
    invoke-interface {p0, p1, p2}, Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;->onLyricChanged(ILjava/util/List;)V

    .line 162
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 145
    :pswitch_6c
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 147
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 149
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 150
    invoke-interface {p0, p1, p2}, Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;->onRepeatModeChanged(II)V

    .line 151
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 134
    :pswitch_7e
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 136
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 138
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_8c

    move v0, v1

    .line 139
    :cond_8c
    invoke-interface {p0, p1, v0}, Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;->onPlayStateChanged(IZ)V

    .line 140
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 125
    :pswitch_93
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 127
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 128
    invoke-interface {p0, p1}, Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;->onProgressChanged(I)V

    .line 129
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 111
    :pswitch_a1
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 113
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_b3

    .line 114
    sget-object p1, Lof/mediaserver/hz/HzMediaInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lof/mediaserver/hz/HzMediaInfo;

    goto :goto_b4

    :cond_b3
    const/4 p1, 0x0

    .line 119
    :goto_b4
    invoke-interface {p0, p1}, Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;->onMediaInfoChanged(Lof/mediaserver/hz/HzMediaInfo;)V

    .line 120
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 106
    :cond_bb
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    nop

    :pswitch_data_c0
    .packed-switch 0x1
        :pswitch_a1
        :pswitch_93
        :pswitch_7e
        :pswitch_6c
        :pswitch_5a
        :pswitch_46
        :pswitch_31
        :pswitch_23
        :pswitch_11
    .end packed-switch
.end method
