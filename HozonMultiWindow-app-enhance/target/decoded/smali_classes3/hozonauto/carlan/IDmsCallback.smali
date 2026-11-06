.class public interface abstract Lhozonauto/carlan/IDmsCallback;
.super Ljava/lang/Object;
.source "IDmsCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lhozonauto/carlan/IDmsCallback$Stub;,
        Lhozonauto/carlan/IDmsCallback$Default;
    }
.end annotation


# virtual methods
.method public abstract onMessageChanged(ILjava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
