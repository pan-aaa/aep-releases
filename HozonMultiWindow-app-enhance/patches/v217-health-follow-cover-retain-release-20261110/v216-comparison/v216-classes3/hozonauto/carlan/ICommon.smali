.class public interface abstract Lhozonauto/carlan/ICommon;
.super Ljava/lang/Object;
.source "ICommon.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lhozonauto/carlan/ICommon$Stub;,
        Lhozonauto/carlan/ICommon$Default;
    }
.end annotation


# virtual methods
.method public abstract getMessage(Lhozonauto/carlan/CommonMessage;)Lhozonauto/carlan/CommonMessage;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract setMessage(Lhozonauto/carlan/CommonMessage;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract subscribeMessage(ILhozonauto/carlan/ICommonCallback;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract unsubscribeMessage(ILhozonauto/carlan/ICommonCallback;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
