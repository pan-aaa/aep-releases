.class public Lcom/hozonauto/maplibs/navi/NavServiceManager;
.super Ljava/lang/Object;
.source "NavServiceManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/maplibs/navi/NavServiceManager$ConnectListener;,
        Lcom/hozonauto/maplibs/navi/NavServiceManager$LazyHolder;
    }
.end annotation


# instance fields
.field private final mH:Landroid/os/Handler;

.field public mListenerList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hozonauto/maplibs/navi/NavServiceManager$ConnectListener;",
            ">;"
        }
    .end annotation
.end field

.field private mNaviImpl:Lcom/hozonauto/maplibs/navi/Navi;

.field private final mRetryRunnable:Ljava/lang/Runnable;

.field private final mServiceConnection:Landroid/content/ServiceConnection;


# direct methods
.method private constructor <init>()V
    .registers 3

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/maplibs/navi/NavServiceManager;->mListenerList:Ljava/util/List;

    .line 70
    new-instance v0, Lcom/hozonauto/maplibs/navi/NavServiceManager$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/maplibs/navi/NavServiceManager$1;-><init>(Lcom/hozonauto/maplibs/navi/NavServiceManager;)V

    iput-object v0, p0, Lcom/hozonauto/maplibs/navi/NavServiceManager;->mServiceConnection:Landroid/content/ServiceConnection;

    .line 95
    new-instance v0, Lcom/hozonauto/maplibs/navi/NavServiceManager$2;

    invoke-direct {v0, p0}, Lcom/hozonauto/maplibs/navi/NavServiceManager$2;-><init>(Lcom/hozonauto/maplibs/navi/NavServiceManager;)V

    iput-object v0, p0, Lcom/hozonauto/maplibs/navi/NavServiceManager;->mRetryRunnable:Ljava/lang/Runnable;

    .line 59
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "NaviService_HandlerThread"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 60
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 61
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/hozonauto/maplibs/navi/NavServiceManager;->mH:Landroid/os/Handler;

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/maplibs/navi/NavServiceManager$1;)V
    .registers 2

    .line 25
    invoke-direct {p0}, Lcom/hozonauto/maplibs/navi/NavServiceManager;-><init>()V

    return-void
.end method

.method static synthetic access$200(Lcom/hozonauto/maplibs/navi/NavServiceManager;)Ljava/lang/Runnable;
    .registers 1

    .line 25
    iget-object p0, p0, Lcom/hozonauto/maplibs/navi/NavServiceManager;->mRetryRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$300(Lcom/hozonauto/maplibs/navi/NavServiceManager;)Landroid/os/Handler;
    .registers 1

    .line 25
    iget-object p0, p0, Lcom/hozonauto/maplibs/navi/NavServiceManager;->mH:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$400(Lcom/hozonauto/maplibs/navi/NavServiceManager;)Lcom/hozonauto/maplibs/navi/Navi;
    .registers 1

    .line 25
    iget-object p0, p0, Lcom/hozonauto/maplibs/navi/NavServiceManager;->mNaviImpl:Lcom/hozonauto/maplibs/navi/Navi;

    return-object p0
.end method

.method public static get()Lcom/hozonauto/maplibs/navi/NavServiceManager;
    .registers 1

    .line 55
    invoke-static {}, Lcom/hozonauto/maplibs/navi/NavServiceManager$LazyHolder;->access$100()Lcom/hozonauto/maplibs/navi/NavServiceManager;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public addConnectListener(Lcom/hozonauto/maplibs/navi/NavServiceManager$ConnectListener;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    .line 35
    :cond_3
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/NavServiceManager;->mListenerList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    .line 36
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/NavServiceManager;->mListenerList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 38
    :cond_10
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/NavServiceManager;->mNaviImpl:Lcom/hozonauto/maplibs/navi/Navi;

    if-eqz v0, :cond_1d

    invoke-virtual {v0}, Lcom/hozonauto/maplibs/navi/Navi;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 39
    invoke-interface {p1}, Lcom/hozonauto/maplibs/navi/NavServiceManager$ConnectListener;->onServiceConnected()V

    :cond_1d
    return-void
.end method

.method public getNavInfoServiceManager()Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;
    .registers 3

    .line 108
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/NavServiceManager;->mNaviImpl:Lcom/hozonauto/maplibs/navi/Navi;

    if-eqz v0, :cond_d

    const-string v1, "info"

    .line 109
    invoke-virtual {v0, v1}, Lcom/hozonauto/maplibs/navi/Navi;->getNavManager(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;

    return-object v0

    :cond_d
    const/4 v0, 0x0

    return-object v0
.end method

.method public init(Landroid/content/Context;)V
    .registers 4

    .line 65
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/NavServiceManager;->mServiceConnection:Landroid/content/ServiceConnection;

    iget-object v1, p0, Lcom/hozonauto/maplibs/navi/NavServiceManager;->mH:Landroid/os/Handler;

    invoke-static {p1, v0, v1}, Lcom/hozonauto/maplibs/navi/Navi;->create(Landroid/content/Context;Landroid/content/ServiceConnection;Landroid/os/Handler;)Lcom/hozonauto/maplibs/navi/Navi;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/maplibs/navi/NavServiceManager;->mNaviImpl:Lcom/hozonauto/maplibs/navi/Navi;

    .line 66
    invoke-virtual {p1}, Lcom/hozonauto/maplibs/navi/Navi;->connect()V

    return-void
.end method

.method public removeConnectListener(Lcom/hozonauto/maplibs/navi/NavServiceManager$ConnectListener;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    .line 47
    :cond_3
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/NavServiceManager;->mListenerList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method
