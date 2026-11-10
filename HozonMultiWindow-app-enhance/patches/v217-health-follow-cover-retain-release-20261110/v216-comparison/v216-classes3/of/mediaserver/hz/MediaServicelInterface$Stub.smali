.class public abstract Lof/mediaserver/hz/MediaServicelInterface$Stub;
.super Landroid/os/Binder;
.source "MediaServicelInterface.java"

# interfaces
.implements Lof/mediaserver/hz/MediaServicelInterface;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lof/mediaserver/hz/MediaServicelInterface;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lof/mediaserver/hz/MediaServicelInterface$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "of.mediaserver.hz.MediaServicelInterface"

.field static final TRANSACTION_getBtMetaData:I = 0x5

.field static final TRANSACTION_getBtPlayState:I = 0x4

.field static final TRANSACTION_getCurrentAudioSourceWork:I = 0x2

.field static final TRANSACTION_getMediaSourceState:I = 0x6

.field static final TRANSACTION_isUsbMusicWork:I = 0x1

.field static final TRANSACTION_onUsbDisconnected:I = 0x3


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 72
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "of.mediaserver.hz.MediaServicelInterface"

    .line 73
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lof/mediaserver/hz/MediaServicelInterface;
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
    const-string v0, "of.mediaserver.hz.MediaServicelInterface"

    .line 84
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 85
    instance-of v1, v0, Lof/mediaserver/hz/MediaServicelInterface;

    if-eqz v1, :cond_13

    .line 86
    check-cast v0, Lof/mediaserver/hz/MediaServicelInterface;

    return-object v0

    .line 88
    :cond_13
    new-instance v0, Lof/mediaserver/hz/MediaServicelInterface$Stub$Proxy;

    invoke-direct {v0, p0}, Lof/mediaserver/hz/MediaServicelInterface$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Lof/mediaserver/hz/MediaServicelInterface;
    .registers 1

    .line 363
    sget-object v0, Lof/mediaserver/hz/MediaServicelInterface$Stub$Proxy;->sDefaultImpl:Lof/mediaserver/hz/MediaServicelInterface;

    return-object v0
.end method

.method public static setDefaultImpl(Lof/mediaserver/hz/MediaServicelInterface;)Z
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "impl"
        }
    .end annotation

    .line 353
    sget-object v0, Lof/mediaserver/hz/MediaServicelInterface$Stub$Proxy;->sDefaultImpl:Lof/mediaserver/hz/MediaServicelInterface;

    if-nez v0, :cond_c

    if-eqz p0, :cond_a

    .line 357
    sput-object p0, Lof/mediaserver/hz/MediaServicelInterface$Stub$Proxy;->sDefaultImpl:Lof/mediaserver/hz/MediaServicelInterface;

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0

    .line 354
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

    const-string v2, "of.mediaserver.hz.MediaServicelInterface"

    if-eq p1, v0, :cond_77

    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_7c

    .line 167
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 157
    :pswitch_11
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 159
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 160
    invoke-interface {p0, p1}, Lof/mediaserver/hz/MediaServicelInterface;->getMediaSourceState(I)I

    move-result p1

    .line 161
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 162
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 143
    :pswitch_23
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 144
    invoke-interface {p0}, Lof/mediaserver/hz/MediaServicelInterface;->getBtMetaData()Landroid/support/v4/media/MediaMetadataCompat;

    move-result-object p1

    .line 145
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_36

    .line 147
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 148
    invoke-virtual {p1, p3, v1}, Landroid/support/v4/media/MediaMetadataCompat;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_39

    .line 151
    :cond_36
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeInt(I)V

    :goto_39
    return v1

    .line 129
    :pswitch_3a
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 130
    invoke-interface {p0}, Lof/mediaserver/hz/MediaServicelInterface;->getBtPlayState()Landroid/os/Bundle;

    move-result-object p1

    .line 131
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_4d

    .line 133
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 134
    invoke-virtual {p1, p3, v1}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_50

    .line 137
    :cond_4d
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeInt(I)V

    :goto_50
    return v1

    .line 122
    :pswitch_51
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 123
    invoke-interface {p0}, Lof/mediaserver/hz/MediaServicelInterface;->onUsbDisconnected()V

    .line 124
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    .line 114
    :pswitch_5b
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 115
    invoke-interface {p0}, Lof/mediaserver/hz/MediaServicelInterface;->getCurrentAudioSourceWork()I

    move-result p1

    .line 116
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 117
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 106
    :pswitch_69
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 107
    invoke-interface {p0}, Lof/mediaserver/hz/MediaServicelInterface;->isUsbMusicWork()Z

    move-result p1

    .line 108
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 109
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    .line 101
    :cond_77
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    nop

    :pswitch_data_7c
    .packed-switch 0x1
        :pswitch_69
        :pswitch_5b
        :pswitch_51
        :pswitch_3a
        :pswitch_23
        :pswitch_11
    .end packed-switch
.end method
