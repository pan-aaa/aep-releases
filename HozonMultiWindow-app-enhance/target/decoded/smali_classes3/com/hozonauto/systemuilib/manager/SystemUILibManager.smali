.class public Lcom/hozonauto/systemuilib/manager/SystemUILibManager;
.super Ljava/lang/Object;
.source "SystemUILibManager.java"


# static fields
.field private static sSystemUILibManager:Lcom/hozonauto/systemuilib/manager/SystemUILibManager;


# instance fields
.field private final deathRecipient:Landroid/os/IBinder$DeathRecipient;

.field private iSystemUIAidlInterface:Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;

.field protected mContext:Landroid/content/Context;

.field private final mHandler:Landroid/os/Handler;

.field private final mReentrantLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

.field private final observers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hozonauto/systemuilib/manager/ServiceConnectListener;",
            ">;"
        }
    .end annotation
.end field

.field private final readLock:Ljava/util/concurrent/locks/Lock;

.field private final serviceConnection:Landroid/content/ServiceConnection;

.field private final writeLock:Ljava/util/concurrent/locks/Lock;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->observers:Ljava/util/List;

    .line 33
    new-instance v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->mReentrantLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 54
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->readLock:Ljava/util/concurrent/locks/Lock;

    .line 55
    iget-object v0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->mReentrantLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->writeLock:Ljava/util/concurrent/locks/Lock;

    .line 56
    sget-object v0, Lcom/hozonauto/systemuilib/manager/ConnectStatus;->DISCONNECT:Lcom/hozonauto/systemuilib/manager/ConnectStatus;

    .line 57
    new-instance v0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager$1;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager$1;-><init>(Lcom/hozonauto/systemuilib/manager/SystemUILibManager;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->mHandler:Landroid/os/Handler;

    .line 63
    new-instance v0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager$2;

    invoke-direct {v0, p0}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager$2;-><init>(Lcom/hozonauto/systemuilib/manager/SystemUILibManager;)V

    iput-object v0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->serviceConnection:Landroid/content/ServiceConnection;

    .line 84
    new-instance v0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager$3;

    invoke-direct {v0, p0}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager$3;-><init>(Lcom/hozonauto/systemuilib/manager/SystemUILibManager;)V

    iput-object v0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->deathRecipient:Landroid/os/IBinder$DeathRecipient;

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/systemuilib/manager/SystemUILibManager;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->bindService(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Lcom/hozonauto/systemuilib/manager/SystemUILibManager;)Landroid/os/IBinder$DeathRecipient;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->deathRecipient:Landroid/os/IBinder$DeathRecipient;

    return-object p0
.end method

.method static synthetic access$200(Lcom/hozonauto/systemuilib/manager/SystemUILibManager;)Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->iSystemUIAidlInterface:Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;

    return-object p0
.end method

.method static synthetic access$202(Lcom/hozonauto/systemuilib/manager/SystemUILibManager;Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;)Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->iSystemUIAidlInterface:Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;

    return-object p1
.end method

.method static synthetic access$300(Lcom/hozonauto/systemuilib/manager/SystemUILibManager;Lcom/hozonauto/systemuilib/manager/ConnectStatus;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->notifyServiceConnectStatus(Lcom/hozonauto/systemuilib/manager/ConnectStatus;)V

    return-void
.end method

.method static synthetic access$400(Lcom/hozonauto/systemuilib/manager/SystemUILibManager;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->reBindService()V

    return-void
.end method

.method private bindService(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "action",
            "packageName"
        }
    .end annotation

    const-string v0, "SystemUILibManager"

    const-string v1, "bindService---"

    .line 117
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    iget-object v1, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->iSystemUIAidlInterface:Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    const-string p1, "bindService: already bind service!"

    .line 119
    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    iget-object p1, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, v2}, Landroid/os/Handler;->removeMessages(I)V

    goto :goto_0

    .line 122
    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 123
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 124
    invoke-virtual {v0, p2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 126
    iget-object p1, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->mContext:Landroid/content/Context;

    iget-object p2, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->serviceConnection:Landroid/content/ServiceConnection;

    invoke-virtual {p1, v0, p2, v2}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    :goto_0
    return-void
.end method

.method public static getInstance()Lcom/hozonauto/systemuilib/manager/SystemUILibManager;
    .locals 2

    .line 43
    sget-object v0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->sSystemUILibManager:Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    if-nez v0, :cond_1

    .line 44
    const-class v0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    monitor-enter v0

    .line 45
    :try_start_0
    sget-object v1, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->sSystemUILibManager:Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    if-nez v1, :cond_0

    .line 46
    new-instance v1, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    invoke-direct {v1}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;-><init>()V

    sput-object v1, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->sSystemUILibManager:Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    .line 48
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 50
    :cond_1
    :goto_0
    sget-object v0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->sSystemUILibManager:Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    return-object v0
.end method

.method private notifyServiceConnectStatus(Lcom/hozonauto/systemuilib/manager/ConnectStatus;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "connectStatus"
        }
    .end annotation

    .line 236
    iget-object v0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->readLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 238
    :try_start_0
    iget-object v0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->observers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 239
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 240
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/systemuilib/manager/ServiceConnectListener;

    .line 241
    invoke-interface {v1, p1}, Lcom/hozonauto/systemuilib/manager/ServiceConnectListener;->onConnectStatusChange(Lcom/hozonauto/systemuilib/manager/ConnectStatus;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 244
    :cond_0
    iget-object p1, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->readLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :catchall_0
    move-exception p1

    iget-object v0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->readLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 245
    throw p1
.end method

.method private reBindService()V
    .locals 4

    .line 112
    iget-object v0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 113
    iget-object v0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->mHandler:Landroid/os/Handler;

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method


# virtual methods
.method public bindService()V
    .locals 2

    const-string v0, "hozon.intent.bind.SYSTEMUILIBSERVICE"

    const-string v1, "com.hozonauto.systemui"

    .line 104
    invoke-direct {p0, v0, v1}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->bindService(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected getISystemUIInterface(Landroid/os/IBinder;)Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "iBinder"
        }
    .end annotation

    .line 108
    invoke-static {p1}, Lcom/hozonauto/systemuilib/ISystemUIAidlInterface$Stub;->asInterface(Landroid/os/IBinder;)Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;

    move-result-object p1

    return-object p1
.end method

.method public init(Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 99
    iput-object p1, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->mContext:Landroid/content/Context;

    .line 100
    invoke-virtual {p0}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->bindService()V

    return-void
.end method

.method public registerServiceConnectListener(Lcom/hozonauto/systemuilib/manager/ServiceConnectListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .line 249
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "registerServiceConnectLister: listener = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SystemUILibManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 250
    iget-object v0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->writeLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    if-eqz p1, :cond_0

    .line 253
    :try_start_0
    iget-object v0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->observers:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 254
    iget-object v0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->observers:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 257
    iget-object v0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->writeLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 258
    throw p1

    .line 257
    :cond_0
    :goto_0
    iget-object p1, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->writeLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void
.end method

.method public setAdasContainerVisible(Z)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "visible"
        }
    .end annotation

    .line 223
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setAdasContainerVisible  visible: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SystemUILibManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 225
    :try_start_0
    iget-object v0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->iSystemUIAidlInterface:Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;

    if-eqz v0, :cond_0

    .line 226
    iget-object v0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->iSystemUIAidlInterface:Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;

    invoke-interface {v0, p1}, Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;->setAdasContainerVisible(Z)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 229
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    const-string p1, "setVisible: RemoteException"

    .line 230
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void
.end method

.method public setCamera(Ljava/lang/String;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "type",
            "hasCamera"
        }
    .end annotation

    .line 184
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setCamera: iconType = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " hasCamera: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SystemUILibManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    :try_start_0
    iget-object v0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->iSystemUIAidlInterface:Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;

    if-eqz v0, :cond_0

    .line 187
    iget-object v0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->iSystemUIAidlInterface:Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;

    invoke-interface {v0, p1, p2}, Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;->setCamera(Ljava/lang/String;Z)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 190
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    const-string p1, "setCamera: RemoteException"

    .line 191
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void
.end method

.method public setExceed(Ljava/lang/String;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "type",
            "isExceed"
        }
    .end annotation

    .line 197
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setExceed: iconType = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " isExceed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SystemUILibManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    :try_start_0
    iget-object v0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->iSystemUIAidlInterface:Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;

    if-eqz v0, :cond_0

    .line 200
    iget-object v0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->iSystemUIAidlInterface:Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;

    invoke-interface {v0, p1, p2}, Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;->setExceed(Ljava/lang/String;Z)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 203
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    const-string p1, "setExceed: RemoteException"

    .line 204
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void
.end method

.method public setSpeed(Ljava/lang/String;I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "type",
            "speed"
        }
    .end annotation

    .line 171
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setSpeed: iconType = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " speed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SystemUILibManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 173
    :try_start_0
    iget-object v0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->iSystemUIAidlInterface:Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;

    if-eqz v0, :cond_0

    .line 174
    iget-object v0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->iSystemUIAidlInterface:Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;

    invoke-interface {v0, p1, p2}, Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;->setSpeed(Ljava/lang/String;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 177
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    const-string p1, "setSpeed: RemoteException"

    .line 178
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void
.end method

.method public setStatus(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "type",
            "status"
        }
    .end annotation

    .line 158
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setStatus: iconType = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " status"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SystemUILibManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 160
    :try_start_0
    iget-object v0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->iSystemUIAidlInterface:Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;

    if-eqz v0, :cond_0

    .line 161
    iget-object v0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->iSystemUIAidlInterface:Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;

    invoke-interface {v0, p1, p2}, Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;->setStatus(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 164
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    const-string p1, "setStatus: RemoteException"

    .line 165
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void
.end method

.method public setVisible(Ljava/lang/String;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "type",
            "visible"
        }
    .end annotation

    .line 210
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setVisible: iconType = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " visible: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SystemUILibManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    :try_start_0
    iget-object v0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->iSystemUIAidlInterface:Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;

    if-eqz v0, :cond_0

    .line 213
    iget-object v0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->iSystemUIAidlInterface:Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;

    invoke-interface {v0, p1, p2}, Lcom/hozonauto/systemuilib/ISystemUIAidlInterface;->setVisible(Ljava/lang/String;Z)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 216
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    const-string p1, "setVisible: RemoteException"

    .line 217
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void
.end method

.method public unregisterServiceConnectListener(Lcom/hozonauto/systemuilib/manager/ServiceConnectListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .line 262
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "unregisterServiceConnectLister: listener = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SystemUILibManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 263
    iget-object v0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->writeLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    if-eqz p1, :cond_0

    .line 266
    :try_start_0
    iget-object v0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->observers:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 269
    iget-object v0, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->writeLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 270
    throw p1

    .line 269
    :cond_0
    :goto_0
    iget-object p1, p0, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->writeLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void
.end method
