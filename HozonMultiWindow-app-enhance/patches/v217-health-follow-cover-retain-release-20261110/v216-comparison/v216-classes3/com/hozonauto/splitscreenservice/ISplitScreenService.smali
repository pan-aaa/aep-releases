.class public interface abstract Lcom/hozonauto/splitscreenservice/ISplitScreenService;
.super Ljava/lang/Object;
.source "ISplitScreenService.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/splitscreenservice/ISplitScreenService$Stub;,
        Lcom/hozonauto/splitscreenservice/ISplitScreenService$Default;
    }
.end annotation


# virtual methods
.method public abstract splitDragEnd(FF)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract splitDragStart(FF)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract splitDragging(FF)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
