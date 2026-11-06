.class public interface abstract Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService;
.super Ljava/lang/Object;
.source "IAutoSimilarWidgetViewService.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService$Stub;,
        Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService$Default;
    }
.end annotation


# virtual methods
.method public abstract addSurface(IILandroid/view/Surface;Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract dispatchTouchEvent(Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;Landroid/view/MotionEvent;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract removeSurface(Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
