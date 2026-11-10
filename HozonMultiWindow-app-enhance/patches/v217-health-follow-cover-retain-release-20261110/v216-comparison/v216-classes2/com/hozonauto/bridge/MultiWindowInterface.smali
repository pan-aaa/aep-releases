.class public interface abstract Lcom/hozonauto/bridge/MultiWindowInterface;
.super Ljava/lang/Object;
.source "MultiWindowInterface.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/bridge/MultiWindowInterface$Stub;,
        Lcom/hozonauto/bridge/MultiWindowInterface$Default;
    }
.end annotation


# virtual methods
.method public abstract mapSendMsgToUnity(Ljava/lang/String;Lcom/hozonauto/bridge/bean/CarMapData;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract registerMultiWindowInterface(Ljava/lang/String;Lcom/hozonauto/bridge/MultiWindowCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract sendMsgToUnity(Ljava/lang/String;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract vcSendMsgToUnity(Ljava/lang/String;Lcom/hozonauto/bridge/bean/CarSettingData;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
