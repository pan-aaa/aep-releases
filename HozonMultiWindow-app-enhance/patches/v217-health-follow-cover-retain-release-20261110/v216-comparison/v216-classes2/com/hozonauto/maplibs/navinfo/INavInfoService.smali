.class public interface abstract Lcom/hozonauto/maplibs/navinfo/INavInfoService;
.super Ljava/lang/Object;
.source "INavInfoService.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/maplibs/navinfo/INavInfoService$Stub;,
        Lcom/hozonauto/maplibs/navinfo/INavInfoService$Default;
    }
.end annotation


# virtual methods
.method public abstract getLastLocation()Lcom/hozonauto/maplibs/navinfo/AidlLocation;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract registerListener(Lcom/hozonauto/maplibs/navinfo/INavInfoListener;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract sendCommand(I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract unRegisterListener(Lcom/hozonauto/maplibs/navinfo/INavInfoListener;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
