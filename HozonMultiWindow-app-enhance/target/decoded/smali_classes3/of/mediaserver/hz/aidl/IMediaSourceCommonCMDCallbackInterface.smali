.class public interface abstract Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDCallbackInterface;
.super Ljava/lang/Object;
.source "IMediaSourceCommonCMDCallbackInterface.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDCallbackInterface$Stub;,
        Lof/mediaserver/hz/aidl/IMediaSourceCommonCMDCallbackInterface$Default;
    }
.end annotation


# virtual methods
.method public abstract onActionFeedBack(IILjava/lang/String;I)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "actionType",
            "resultCode",
            "content",
            "controlType"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
