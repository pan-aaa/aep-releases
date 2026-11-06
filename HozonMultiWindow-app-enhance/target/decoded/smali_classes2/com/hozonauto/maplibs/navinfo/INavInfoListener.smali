.class public interface abstract Lcom/hozonauto/maplibs/navinfo/INavInfoListener;
.super Ljava/lang/Object;
.source "INavInfoListener.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Stub;,
        Lcom/hozonauto/maplibs/navinfo/INavInfoListener$Default;
    }
.end annotation


# virtual methods
.method public abstract onCardStatusChanged(I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract onHighWayInfo(Lcom/hozonauto/maplibs/navinfo/NeHighInfo;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract onLaneInfo(Lcom/hozonauto/maplibs/navinfo/LaneInfo;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract onNePointInfo(Lcom/hozonauto/maplibs/navinfo/NePointInfo;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract onSignalInfo(II)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract onSpeedLimit(IZI)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract onTbtInfo(Lcom/hozonauto/maplibs/navinfo/TbtInfo;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
