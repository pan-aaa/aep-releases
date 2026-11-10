.class public Lcom/hozonauto/maplibs/navi/manager/RemoteSurfaceManager;
.super Lcom/hozonauto/maplibs/navi/NavManagerBase;
.source "RemoteSurfaceManager.java"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/maplibs/navi/manager/RemoteSurfaceManager$onRemoteViewStatusChangeListener;
    }
.end annotation


# instance fields
.field private mListener:Lcom/hozonauto/maplibs/navi/manager/RemoteSurfaceManager$onRemoteViewStatusChangeListener;

.field private mService:Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService;

.field mW:Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/content/Context;Landroid/os/Handler;)V
    .registers 4

    .line 29
    invoke-direct {p0, p1, p2, p3}, Lcom/hozonauto/maplibs/navi/NavManagerBase;-><init>(Ljava/lang/String;Landroid/content/Context;Landroid/os/Handler;)V

    .line 48
    new-instance p1, Lcom/hozonauto/maplibs/navi/manager/RemoteSurfaceManager$1;

    invoke-direct {p1, p0}, Lcom/hozonauto/maplibs/navi/manager/RemoteSurfaceManager$1;-><init>(Lcom/hozonauto/maplibs/navi/manager/RemoteSurfaceManager;)V

    iput-object p1, p0, Lcom/hozonauto/maplibs/navi/manager/RemoteSurfaceManager;->mW:Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/maplibs/navi/manager/RemoteSurfaceManager;)Lcom/hozonauto/maplibs/navi/manager/RemoteSurfaceManager$onRemoteViewStatusChangeListener;
    .registers 1

    .line 23
    iget-object p0, p0, Lcom/hozonauto/maplibs/navi/manager/RemoteSurfaceManager;->mListener:Lcom/hozonauto/maplibs/navi/manager/RemoteSurfaceManager$onRemoteViewStatusChangeListener;

    return-object p0
.end method

.method private addSurface(IILandroid/view/Surface;)V
    .registers 7

    :try_start_0
    const-string v0, "RemoteSurfaceManager"

    .line 64
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " addSurface mWidth="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " mHei="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/manager/RemoteSurfaceManager;->mService:Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService;

    iget-object v1, p0, Lcom/hozonauto/maplibs/navi/manager/RemoteSurfaceManager;->mW:Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;

    invoke-interface {v0, p1, p2, p3, v1}, Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService;->addSurface(IILandroid/view/Surface;Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;)V
    :try_end_25
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_25} :catch_26

    goto :goto_2a

    :catch_26
    move-exception p1

    .line 67
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :goto_2a
    return-void
.end method


# virtual methods
.method detachSurface()V
    .registers 3

    const-string v0, "RemoteSurfaceManager"

    const-string v1, " detachSurface"

    .line 72
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    :try_start_7
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/manager/RemoteSurfaceManager;->mService:Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService;

    iget-object v1, p0, Lcom/hozonauto/maplibs/navi/manager/RemoteSurfaceManager;->mW:Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;

    invoke-interface {v0, v1}, Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService;->removeSurface(Lcom/hozonauto/maplibs/multiscreen/IRemoteAutoWidgetCallBacks;)V
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_e} :catch_f

    goto :goto_13

    :catch_f
    move-exception v0

    .line 76
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    :goto_13
    return-void
.end method

.method public onCarDisconnected()V
    .registers 3

    const-string v0, "RemoteSurfaceManager"

    const-string v1, " onCarDisconnected "

    .line 102
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected onInit(Landroid/os/IBinder;)V
    .registers 3

    .line 34
    invoke-static {p1}, Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/maplibs/navi/manager/RemoteSurfaceManager;->mService:Lcom/hozonauto/maplibs/multiscreen/IAutoSimilarWidgetViewService;

    const-string p1, "RemoteSurfaceManager"

    const-string v0, " onInit"

    .line 35
    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .registers 5

    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .registers 4

    const-string v0, "RemoteSurfaceManager"

    const-string v1, " surfaceCreated "

    .line 82
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurfaceFrame()Landroid/graphics/Rect;

    move-result-object v0

    .line 84
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    .line 85
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    .line 86
    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object p1

    invoke-direct {p0, v1, v0, p1}, Lcom/hozonauto/maplibs/navi/manager/RemoteSurfaceManager;->addSurface(IILandroid/view/Surface;)V

    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .registers 3

    const-string p1, "RemoteSurfaceManager"

    const-string v0, " surfaceDestroyed "

    .line 96
    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    invoke-virtual {p0}, Lcom/hozonauto/maplibs/navi/manager/RemoteSurfaceManager;->detachSurface()V

    return-void
.end method
