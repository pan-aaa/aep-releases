.class public interface abstract Lhozonauto/carlan/IRvcCallback;
.super Ljava/lang/Object;
.source "IRvcCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lhozonauto/carlan/IRvcCallback$Stub;,
        Lhozonauto/carlan/IRvcCallback$Default;
    }
.end annotation


# virtual methods
.method public abstract onRvcStatusChanged(Z)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract onVedioStatusChanged(Z)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
