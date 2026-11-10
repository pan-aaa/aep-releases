.class public interface abstract Lhozonauto/carlan/IDisplay;
.super Ljava/lang/Object;
.source "IDisplay.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lhozonauto/carlan/IDisplay$Stub;,
        Lhozonauto/carlan/IDisplay$Default;
    }
.end annotation


# virtual methods
.method public abstract registerDisplayListener(Lhozonauto/carlan/IDisplayCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract releaseDisplay(I)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract requestDisplay(I)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract unregisterDisplayListener(Lhozonauto/carlan/IDisplayCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
