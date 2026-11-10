.class public Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;
.super Lcom/hozonauto/maplibs/navi/NavManagerBase;
.source "NavInfoServiceManager.java"


# instance fields
.field private mListeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/hozonauto/maplibs/navi/listener/ITbtInfoListener;",
            ">;"
        }
    .end annotation
.end field

.field private mService:Lcom/hozonauto/maplibs/navinfo/INavInfoService;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/content/Context;Landroid/os/Handler;)V
    .registers 4

    .line 33
    invoke-direct {p0, p1, p2, p3}, Lcom/hozonauto/maplibs/navi/NavManagerBase;-><init>(Ljava/lang/String;Landroid/content/Context;Landroid/os/Handler;)V

    .line 30
    new-instance p1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;->mListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .registers 1

    .line 28
    iget-object p0, p0, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;->mListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method


# virtual methods
.method public addListener(Lcom/hozonauto/maplibs/navi/listener/ITbtInfoListener;)V
    .registers 3

    .line 37
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;->mListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    .line 38
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;->mListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    :cond_d
    return-void
.end method

.method public getLastLocation()Lcom/hozonauto/maplibs/navinfo/AidlLocation;
    .registers 2

    .line 154
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;->mService:Lcom/hozonauto/maplibs/navinfo/INavInfoService;

    if-eqz v0, :cond_d

    .line 156
    :try_start_4
    invoke-interface {v0}, Lcom/hozonauto/maplibs/navinfo/INavInfoService;->getLastLocation()Lcom/hozonauto/maplibs/navinfo/AidlLocation;

    move-result-object v0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_8} :catch_9

    return-object v0

    :catch_9
    move-exception v0

    .line 158
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_d
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCarDisconnected()V
    .registers 1

    return-void
.end method

.method protected onInit(Landroid/os/IBinder;)V
    .registers 3

    .line 48
    invoke-static {p1}, Lcom/hozonauto/maplibs/navinfo/INavInfoService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/hozonauto/maplibs/navinfo/INavInfoService;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;->mService:Lcom/hozonauto/maplibs/navinfo/INavInfoService;

    .line 50
    :try_start_6
    new-instance v0, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager$1;-><init>(Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;)V

    invoke-interface {p1, v0}, Lcom/hozonauto/maplibs/navinfo/INavInfoService;->registerListener(Lcom/hozonauto/maplibs/navinfo/INavInfoListener;)V
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_e} :catch_f

    goto :goto_13

    :catch_f
    move-exception p1

    .line 137
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :goto_13
    return-void
.end method

.method public removeListener(Lcom/hozonauto/maplibs/navi/listener/ITbtInfoListener;)V
    .registers 3

    .line 43
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;->mListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method
