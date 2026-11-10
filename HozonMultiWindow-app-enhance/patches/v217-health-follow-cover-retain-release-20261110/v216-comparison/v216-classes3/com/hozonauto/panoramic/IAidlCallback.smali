.class public interface abstract Lcom/hozonauto/panoramic/IAidlCallback;
.super Ljava/lang/Object;
.source "IAidlCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/panoramic/IAidlCallback$Stub;,
        Lcom/hozonauto/panoramic/IAidlCallback$Default;
    }
.end annotation


# virtual methods
.method public abstract onActionResult(IIIILjava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
