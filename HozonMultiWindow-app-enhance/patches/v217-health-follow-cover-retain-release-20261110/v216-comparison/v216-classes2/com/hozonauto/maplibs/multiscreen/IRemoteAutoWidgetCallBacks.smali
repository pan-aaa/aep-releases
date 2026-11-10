.class public interface abstract Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;
.super Ljava/lang/Object;
.source "IRemoteAutoWidgetCallBacks.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks$Stub;,
        Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks$Default;
    }
.end annotation


# virtual methods
.method public abstract onConnectFailed(I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract onConnectSuccess()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
