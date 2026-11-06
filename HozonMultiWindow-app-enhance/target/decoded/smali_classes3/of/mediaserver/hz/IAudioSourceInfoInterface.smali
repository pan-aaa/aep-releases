.class public interface abstract Lof/mediaserver/hz/IAudioSourceInfoInterface;
.super Ljava/lang/Object;
.source "IAudioSourceInfoInterface.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lof/mediaserver/hz/IAudioSourceInfoInterface$Stub;,
        Lof/mediaserver/hz/IAudioSourceInfoInterface$Default;
    }
.end annotation


# virtual methods
.method public abstract of_getCurrentMediaDisplayInfo()Lof/mediaserver/hz/MediaDisplayInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract of_isAudioSourceWork()Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract of_registerAudioSourceCCIIListener(Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract of_unregisterAudioSourceCCIIListener(Lof/mediaserver/hz/IAudioSourceInfoCallbackInterface;)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
