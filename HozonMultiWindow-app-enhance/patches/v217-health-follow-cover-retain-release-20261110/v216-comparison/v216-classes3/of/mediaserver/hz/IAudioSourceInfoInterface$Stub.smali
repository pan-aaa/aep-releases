.class public abstract Lof/mediaserver/hz/IAudioSourceInfoInterface$Stub;
.super Landroid/os/Binder;
.source "IAudioSourceInfoInterface.java"

# interfaces
.implements Lof/mediaserver/hz/IAudioSourceInfoInterface;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lof/mediaserver/hz/IAudioSourceInfoInterface;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lof/mediaserver/hz/IAudioSourceInfoInterface$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "of.mediaserver.hz.IAudioSourceInfoInterface"

.field static final TRANSACTION_of_getCurrentMediaDisplayInfo:I = 0x4

.field static final TRANSACTION_of_isAudioSourceWork:I = 0x3

.field static final TRANSACTION_of_registerAudioSourceCCIIListener:I = 0x1

.field static final TRANSACTION_of_unregisterAudioSourceCCIIListener:I = 0x2


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 46
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "of.mediaserver.hz.IAudioSourceInfoInterface"

    .line 47
    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lof/mediaserver/hz/IAudioSourceInfoInterface;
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
    const-string v0, "of.mediaserver.hz.IAudioSourceInfoInterface"

    .line 58
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 59
    instance-of v1, v0, Lof/mediaserver/hz/IAudioSourceInfoInterface;

    if-eqz v1, :cond_13

    .line 60
    check-cast v0, Lof/mediaserver/hz/IAudioSourceInfoInterface;

    return-object v0

    .line 62
    :cond_13
    new-instance v0, Lof/mediaserver/hz/IAudioSourceInfoInterface$Stub$Proxy;

    invoke-direct {v0, p0}, Lof/mediaserver/hz/IAudioSourceInfoInterface$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static getDefaultImpl()Lof/mediaserver/hz/IAudioSourceInfoInterface;
    .registers 1

    .line 251
    sget-object v0, Lof/mediaserver/hz/IAudioSourceInfoInterface$Stub$Proxy;->sDefaultImpl:Lof/mediaserver/hz/IAudioSourceInfoInterface;

    return-object v0
.end method

.method public static setDefaultImpl(Lof/mediaserver/hz/IAudioSourceInfoInterface;)Z
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "impl"
        }
    .end annotation

    .line 241
    sget-object v0, Lof/mediaserver/hz/IAudioSourceInfoInterface$Stub$Proxy;->sDefaultImpl:Lof/mediaserver/hz/IAudioSourceInfoInterface;

    if-nez v0, :cond_c

    if-eqz p0, :cond_a

    .line 245
    sput-object p0, Lof/mediaserver/hz/IAudioSourceInfoInterface$Stub$Proxy;->sDefaultImpl:Lof/mediaserver/hz/IAudioSourceInfoInterface;

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0

    .line 242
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

    const/4 v0, 0x1

    const-string v1, "of.mediaserver.hz.IAudioSourceInfoInterface"

    if-eq p1, v0, :cond_54

    const/4 v2, 0x2

    if-eq p1, v2, :cond_42

    const/4 v2, 0x3

    if-eq p1, v2, :cond_34

    const/4 v2, 0x4

    if-eq p1, v2, :cond_1c

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_18

    .line 120
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 75
    :cond_18
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v0

    .line 106
    :cond_1c
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 107
    invoke-interface {p0}, Lof/mediaserver/hz/IAudioSourceInfoInterface;->of_getCurrentMediaDisplayInfo()Lof/mediaserver/hz/MediaDisplayInfo;

    move-result-object p1

    .line 108
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_2f

    .line 110
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 111
    invoke-virtual {p1, p3, v0}, Lof/mediaserver/hz/MediaDisplayInfo;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_33

    :cond_2f
    const/4 p1, 0x0

    .line 114
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    :goto_33
    return v0

    .line 98
    :cond_34
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 99
    invoke-interface {p0}, Lof/mediaserver/hz/IAudioSourceInfoInterface;->of_isAudioSourceWork()Z

    move-result p1

    .line 100
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 101
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v0

    .line 89
    :cond_42
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 91
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface$Stub;->asInterface(Landroid/os/IBinder;)Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;

    move-result-object p1

    .line 92
    invoke-interface {p0, p1}, Lof/mediaserver/hz/IAudioSourceInfoInterface;->of_unregisterAudioSourceCCIIListener(Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;)V

    .line 93
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0

    .line 80
    :cond_54
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 82
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface$Stub;->asInterface(Landroid/os/IBinder;)Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;

    move-result-object p1

    .line 83
    invoke-interface {p0, p1}, Lof/mediaserver/hz/IAudioSourceInfoInterface;->of_registerAudioSourceCCIIListener(Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;)V

    .line 84
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0
.end method
