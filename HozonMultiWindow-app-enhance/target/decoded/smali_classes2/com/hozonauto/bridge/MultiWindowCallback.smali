.class public interface abstract Lcom/hozonauto/bridge/MultiWindowCallback;
.super Ljava/lang/Object;
.source "MultiWindowCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/bridge/MultiWindowCallback$Stub;,
        Lcom/hozonauto/bridge/MultiWindowCallback$Default;
    }
.end annotation


# virtual methods
.method public abstract sendInitData(Ljava/lang/String;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract testMethod(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
