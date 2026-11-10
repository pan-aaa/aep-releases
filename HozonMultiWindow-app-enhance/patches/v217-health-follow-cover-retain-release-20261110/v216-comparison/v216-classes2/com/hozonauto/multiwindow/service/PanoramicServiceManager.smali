.class public Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;
.super Ljava/lang/Object;
.source "PanoramicServiceManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/service/PanoramicServiceManager$PanoramicCallback;
    }
.end annotation


# static fields
.field private static volatile instance:Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;


# instance fields
.field private callback:Lcom/hozonauto/multiwindow/service/PanoramicServiceManager$PanoramicCallback;

.field private iAidlInterface:Lcom/hozonauto/panoramic/IAidlInterface;

.field private final mConnection:Landroid/content/ServiceConnection;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    new-instance v0, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager$1;-><init>(Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;->mConnection:Landroid/content/ServiceConnection;

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;)Lcom/hozonauto/panoramic/IAidlInterface;
    .registers 1

    .line 18
    iget-object p0, p0, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;->iAidlInterface:Lcom/hozonauto/panoramic/IAidlInterface;

    return-object p0
.end method

.method static synthetic access$002(Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;Lcom/hozonauto/panoramic/IAidlInterface;)Lcom/hozonauto/panoramic/IAidlInterface;
    .registers 2

    .line 18
    iput-object p1, p0, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;->iAidlInterface:Lcom/hozonauto/panoramic/IAidlInterface;

    return-object p1
.end method

.method static synthetic access$100(Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;)Lcom/hozonauto/multiwindow/service/PanoramicServiceManager$PanoramicCallback;
    .registers 1

    .line 18
    iget-object p0, p0, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;->callback:Lcom/hozonauto/multiwindow/service/PanoramicServiceManager$PanoramicCallback;

    return-object p0
.end method

.method static synthetic access$102(Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;Lcom/hozonauto/multiwindow/service/PanoramicServiceManager$PanoramicCallback;)Lcom/hozonauto/multiwindow/service/PanoramicServiceManager$PanoramicCallback;
    .registers 2

    .line 18
    iput-object p1, p0, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;->callback:Lcom/hozonauto/multiwindow/service/PanoramicServiceManager$PanoramicCallback;

    return-object p1
.end method

.method public static getInstance()Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;
    .registers 2

    .line 78
    sget-object v0, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;->instance:Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;

    if-nez v0, :cond_17

    .line 79
    const-class v0, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;

    monitor-enter v0

    .line 80
    :try_start_7
    sget-object v1, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;->instance:Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;

    if-nez v1, :cond_12

    .line 81
    new-instance v1, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;

    invoke-direct {v1}, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;-><init>()V

    sput-object v1, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;->instance:Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;

    .line 83
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw v1

    .line 85
    :cond_17
    :goto_17
    sget-object v0, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;->instance:Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;

    return-object v0
.end method


# virtual methods
.method public bindAccountService(Lcom/hozonauto/multiwindow/service/PanoramicServiceManager$PanoramicCallback;)V
    .registers 5

    .line 39
    iput-object p1, p0, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;->callback:Lcom/hozonauto/multiwindow/service/PanoramicServiceManager$PanoramicCallback;

    .line 40
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 41
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.hozonauto.panoramic"

    const-string v2, "com.hozonauto.panoramic.service.AIDLService"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 43
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;->mConnection:Landroid/content/ServiceConnection;

    const/4 v2, 0x1

    invoke-virtual {v0, p1, v1, v2}, Landroid/app/Application;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    return-void
.end method

.method public checkIsBind()Z
    .registers 2

    .line 47
    iget-object v0, p0, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;->iAidlInterface:Lcom/hozonauto/panoramic/IAidlInterface;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public getiAidlInterface()Lcom/hozonauto/panoramic/IAidlInterface;
    .registers 2

    .line 32
    iget-object v0, p0, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;->iAidlInterface:Lcom/hozonauto/panoramic/IAidlInterface;

    return-object v0
.end method
