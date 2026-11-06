.class public interface abstract Lhozonauto/carlan/ICarLanConnectionListener;
.super Ljava/lang/Object;
.source "ICarLanConnectionListener.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lhozonauto/carlan/ICarLanConnectionListener$Stub;,
        Lhozonauto/carlan/ICarLanConnectionListener$Default;
    }
.end annotation


# virtual methods
.method public abstract onConnected()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract onDisconnected()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
