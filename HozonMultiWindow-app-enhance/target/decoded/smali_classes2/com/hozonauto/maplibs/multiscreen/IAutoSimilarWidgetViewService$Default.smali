.class public Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService$Default;
.super Ljava/lang/Object;
.source "IAutoSimilarWidgetViewService.java"

# interfaces
.implements Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public addSurface(IILandroid/view/Surface;Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    return-void
.end method

.method public asBinder()Landroid/os/IBinder;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public dispatchTouchEvent(Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;Landroid/view/MotionEvent;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    return-void
.end method

.method public removeSurface(Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    return-void
.end method
