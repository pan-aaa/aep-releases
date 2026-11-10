.class public Lics/com/runtime/ComTransportManager;
.super Ljava/lang/Object;
.source "ComTransportManager.java"


# static fields
.field protected static final TAG:Ljava/lang/String; = "ics_com_TransportManager"

.field private static final lk:Ljava/util/concurrent/locks/Lock;

.field private static mInstance:Lics/com/runtime/ComTransportManager;


# instance fields
.field private bindings:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lics/com/runtime/ComTransportBinding;",
            ">;"
        }
    .end annotation
.end field

.field private lock:Ljava/util/concurrent/locks/ReadWriteLock;

.field private mFindInstance:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lics/com/runtime/FindInstance;",
            ">;"
        }
    .end annotation
.end field

.field private mServiceInfo:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lics/com/runtime/ComTransportManifest;",
            ">;"
        }
    .end annotation
.end field

.field private serviceBindings:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lics/com/runtime/ComTransportBinding;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 25
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    sput-object v0, Lics/com/runtime/ComTransportManager;->lk:Ljava/util/concurrent/locks/Lock;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lics/com/runtime/ComTransportManager;->bindings:Ljava/util/Map;

    .line 21
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lics/com/runtime/ComTransportManager;->serviceBindings:Ljava/util/Map;

    .line 22
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lics/com/runtime/ComTransportManager;->mServiceInfo:Ljava/util/Map;

    .line 23
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lics/com/runtime/ComTransportManager;->mFindInstance:Ljava/util/Map;

    .line 24
    new-instance v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;-><init>()V

    iput-object v0, p0, Lics/com/runtime/ComTransportManager;->lock:Ljava/util/concurrent/locks/ReadWriteLock;

    return-void
.end method

.method public static instance()Lics/com/runtime/ComTransportManager;
    .registers 2

    const-string v0, "ics_com_TransportManager"

    const-string v1, "instance: "

    .line 28
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 30
    sget-object v0, Lics/com/runtime/ComTransportManager;->lk:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 32
    :try_start_c
    sget-object v0, Lics/com/runtime/ComTransportManager;->mInstance:Lics/com/runtime/ComTransportManager;

    if-nez v0, :cond_17

    .line 33
    new-instance v0, Lics/com/runtime/ComTransportManager;

    invoke-direct {v0}, Lics/com/runtime/ComTransportManager;-><init>()V

    sput-object v0, Lics/com/runtime/ComTransportManager;->mInstance:Lics/com/runtime/ComTransportManager;
    :try_end_17
    .catchall {:try_start_c .. :try_end_17} :catchall_1f

    .line 36
    :cond_17
    sget-object v0, Lics/com/runtime/ComTransportManager;->lk:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 39
    sget-object v0, Lics/com/runtime/ComTransportManager;->mInstance:Lics/com/runtime/ComTransportManager;

    return-object v0

    :catchall_1f
    move-exception v0

    .line 36
    sget-object v1, Lics/com/runtime/ComTransportManager;->lk:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 37
    throw v0
.end method


# virtual methods
.method public addFindInstance(Lics/com/runtime/FindInstance;Lics/com/runtime/FindHandle;)V
    .registers 5

    .line 113
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "addFindInstance: uuid is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p2, Lics/com/runtime/FindHandle;->uuid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_TransportManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    iget-object v0, p0, Lics/com/runtime/ComTransportManager;->lock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 115
    iget-object v0, p0, Lics/com/runtime/ComTransportManager;->mFindInstance:Ljava/util/Map;

    if-eqz v0, :cond_53

    .line 117
    :try_start_25
    iget-object v1, p2, Lics/com/runtime/FindHandle;->uuid:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0
    :try_end_2b
    .catchall {:try_start_25 .. :try_end_2b} :catchall_48

    if-eqz v0, :cond_37

    .line 125
    iget-object p1, p0, Lics/com/runtime/ComTransportManager;->lock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    .line 121
    :cond_37
    :try_start_37
    iget-object v0, p0, Lics/com/runtime/ComTransportManager;->mFindInstance:Ljava/util/Map;

    iget-object p2, p2, Lics/com/runtime/FindHandle;->uuid:Ljava/lang/String;

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3e
    .catchall {:try_start_37 .. :try_end_3e} :catchall_48

    .line 125
    iget-object p1, p0, Lics/com/runtime/ComTransportManager;->lock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    goto :goto_53

    :catchall_48
    move-exception p1

    iget-object p2, p0, Lics/com/runtime/ComTransportManager;->lock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p2}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 126
    throw p1

    :cond_53
    :goto_53
    return-void
.end method

.method public getFindInstance(Lics/com/runtime/FindHandle;)Lics/com/runtime/FindInstance;
    .registers 6

    const-string v0, "ics_com_TransportManager"

    const-string v1, "getFindInstance: "

    .line 148
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    iget-object v1, p0, Lics/com/runtime/ComTransportManager;->mFindInstance:Ljava/util/Map;

    const/4 v2, 0x0

    if-eqz v1, :cond_55

    .line 151
    iget-object v1, p0, Lics/com/runtime/ComTransportManager;->lock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 153
    :try_start_15
    iget-object v1, p0, Lics/com/runtime/ComTransportManager;->mFindInstance:Ljava/util/Map;

    iget-object v3, p1, Lics/com/runtime/FindHandle;->uuid:Ljava/lang/String;

    invoke-interface {v1, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_40

    .line 154
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getFindInstance: uuid is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lics/com/runtime/FindHandle;->uuid:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    iget-object v0, p0, Lics/com/runtime/ComTransportManager;->mFindInstance:Ljava/util/Map;

    iget-object p1, p1, Lics/com/runtime/FindHandle;->uuid:Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lics/com/runtime/FindInstance;
    :try_end_3f
    .catchall {:try_start_15 .. :try_end_3f} :catchall_4a

    move-object v2, p1

    .line 159
    :cond_40
    iget-object p1, p0, Lics/com/runtime/ComTransportManager;->lock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    goto :goto_55

    :catchall_4a
    move-exception p1

    iget-object v0, p0, Lics/com/runtime/ComTransportManager;->lock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 160
    throw p1

    :cond_55
    :goto_55
    return-object v2
.end method

.method public loadManifest(Ljava/lang/String;Lics/com/runtime/ComTransportManifest;)V
    .registers 7

    .line 43
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "loadManifest: serviceInfo is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_TransportManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 44
    sget-object v0, Lics/com/runtime/ComTransportManager;->lk:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 46
    :try_start_1b
    iget-object v0, p0, Lics/com/runtime/ComTransportManager;->mServiceInfo:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    iget-object v0, p0, Lics/com/runtime/ComTransportManager;->bindings:Ljava/util/Map;

    iget-object v2, p2, Lics/com/runtime/ComTransportManifest;->bindingName:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_50

    const-string v0, "loadManifest:binding name is not exist"

    .line 49
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 50
    new-instance v0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/BindingHandler;

    invoke-direct {v0}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/BindingHandler;-><init>()V

    .line 51
    invoke-static {}, Lcom/iauto/SomeipHidlManager/SomeipHidlManager;->GetInstance()Lcom/iauto/SomeipHidlManager/SomeipHidlManager;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/iauto/SomeipHidlManager/SomeipHidlManager;->makeSomeipBinding(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/BindingHandler;)Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBinding;

    move-result-object v0

    if-nez v0, :cond_43

    const-string v2, "loadManifest: SomeipHidlManager.GetInstance().makeSomeipBinding error!!"

    .line 53
    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 55
    :cond_43
    new-instance v2, Lics/com/runtime/ComTransportSomeipBinding;

    invoke-direct {v2, v0}, Lics/com/runtime/ComTransportSomeipBinding;-><init>(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBinding;)V

    .line 56
    iget-object v0, p0, Lics/com/runtime/ComTransportManager;->bindings:Ljava/util/Map;

    iget-object v3, p2, Lics/com/runtime/ComTransportManifest;->bindingName:Ljava/lang/String;

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_60

    :cond_50
    const-string v0, "loadManifest:binding name is exist"

    .line 60
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    iget-object v0, p0, Lics/com/runtime/ComTransportManager;->bindings:Ljava/util/Map;

    iget-object v2, p2, Lics/com/runtime/ComTransportManifest;->bindingName:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lics/com/runtime/ComTransportBinding;

    .line 63
    :goto_60
    iget-object v0, p0, Lics/com/runtime/ComTransportManager;->serviceBindings:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_75

    const-string v0, "loadManifest: serviceinfo is not exist"

    .line 64
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    iget-object v0, p0, Lics/com/runtime/ComTransportManager;->serviceBindings:Ljava/util/Map;

    invoke-interface {v0, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    invoke-virtual {v2, p1, p2}, Lics/com/runtime/ComTransportBinding;->loadManifest(Ljava/lang/String;Lics/com/runtime/ComTransportManifest;)V

    :cond_75
    const-string p1, "loadManifest: end"

    .line 69
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7a
    .catchall {:try_start_1b .. :try_end_7a} :catchall_80

    .line 71
    sget-object p1, Lics/com/runtime/ComTransportManager;->lk:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :catchall_80
    move-exception p1

    sget-object p2, Lics/com/runtime/ComTransportManager;->lk:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 72
    throw p1
.end method

.method public makeMonitor(Lics/com/runtime/InstanceHandle;)Lics/com/runtime/ComTransportMonitor;
    .registers 5

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "makeMonitor: service info is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lics/com/runtime/InstanceHandle;->serviceInfo:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_TransportManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    iget-object v0, p0, Lics/com/runtime/ComTransportManager;->serviceBindings:Ljava/util/Map;

    iget-object v2, p1, Lics/com/runtime/InstanceHandle;->serviceInfo:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_29

    const-string p1, "makeMonitor: mService Info  is not exist"

    .line 88
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return-object p1

    .line 91
    :cond_29
    iget-object v0, p0, Lics/com/runtime/ComTransportManager;->serviceBindings:Ljava/util/Map;

    iget-object v1, p1, Lics/com/runtime/InstanceHandle;->serviceInfo:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lics/com/runtime/ComTransportBinding;

    invoke-virtual {v0, p1}, Lics/com/runtime/ComTransportBinding;->makeMonitor(Lics/com/runtime/InstanceHandle;)Lics/com/runtime/ComTransportMonitor;

    move-result-object p1

    return-object p1
.end method

.method public makeProxy(Lics/com/runtime/InstanceHandle;)Lics/com/runtime/ComTransportProxy;
    .registers 5

    .line 95
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "makeProxy: service info is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lics/com/runtime/InstanceHandle;->serviceInfo:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_TransportManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    iget-object v0, p0, Lics/com/runtime/ComTransportManager;->serviceBindings:Ljava/util/Map;

    iget-object v2, p1, Lics/com/runtime/InstanceHandle;->serviceInfo:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_29

    const-string p1, "makeProxy: mService Info  is not exist"

    .line 97
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return-object p1

    .line 100
    :cond_29
    iget-object v0, p0, Lics/com/runtime/ComTransportManager;->serviceBindings:Ljava/util/Map;

    iget-object v1, p1, Lics/com/runtime/InstanceHandle;->serviceInfo:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lics/com/runtime/ComTransportBinding;

    invoke-virtual {v0, p1}, Lics/com/runtime/ComTransportBinding;->makeProxy(Lics/com/runtime/InstanceHandle;)Lics/com/runtime/ComTransportProxy;

    move-result-object p1

    return-object p1
.end method

.method public makeSkeleton(Lics/com/runtime/InstanceHandle;)Lics/com/runtime/ComTransportSkeleton;
    .registers 5

    .line 104
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "makeSkeleton: service info is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lics/com/runtime/InstanceHandle;->serviceInfo:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_TransportManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    iget-object v0, p0, Lics/com/runtime/ComTransportManager;->serviceBindings:Ljava/util/Map;

    iget-object v2, p1, Lics/com/runtime/InstanceHandle;->serviceInfo:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_29

    const-string p1, "makeSkeleton: mService Info  is not exist"

    .line 106
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return-object p1

    .line 109
    :cond_29
    iget-object v0, p0, Lics/com/runtime/ComTransportManager;->serviceBindings:Ljava/util/Map;

    iget-object v1, p1, Lics/com/runtime/InstanceHandle;->serviceInfo:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lics/com/runtime/ComTransportBinding;

    invoke-virtual {v0, p1}, Lics/com/runtime/ComTransportBinding;->makeSkeleton(Lics/com/runtime/InstanceHandle;)Lics/com/runtime/ComTransportSkeleton;

    move-result-object p1

    return-object p1
.end method

.method public queryManifest(Ljava/lang/String;)Lics/com/runtime/ComTransportManifest;
    .registers 4

    .line 77
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "queryManifest: service info is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_TransportManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    iget-object v0, p0, Lics/com/runtime/ComTransportManager;->mServiceInfo:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_25

    const-string p1, "queryManifest: mServiceInfo is not exist"

    .line 79
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return-object p1

    .line 82
    :cond_25
    iget-object v0, p0, Lics/com/runtime/ComTransportManager;->mServiceInfo:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lics/com/runtime/ComTransportManifest;

    return-object p1
.end method

.method public removeFindInstance(Lics/com/runtime/FindHandle;)V
    .registers 4

    .line 132
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "removeFindInstance: uuid is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lics/com/runtime/FindHandle;->uuid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ics_com_TransportManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 133
    iget-object v0, p0, Lics/com/runtime/ComTransportManager;->lock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 134
    iget-object v0, p0, Lics/com/runtime/ComTransportManager;->mFindInstance:Ljava/util/Map;

    if-eqz v0, :cond_49

    .line 136
    :try_start_25
    iget-object v1, p1, Lics/com/runtime/FindHandle;->uuid:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34

    .line 137
    iget-object v0, p0, Lics/com/runtime/ComTransportManager;->mFindInstance:Ljava/util/Map;

    iget-object p1, p1, Lics/com/runtime/FindHandle;->uuid:Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_34
    .catchall {:try_start_25 .. :try_end_34} :catchall_3e

    .line 141
    :cond_34
    iget-object p1, p0, Lics/com/runtime/ComTransportManager;->lock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    goto :goto_49

    :catchall_3e
    move-exception p1

    iget-object v0, p0, Lics/com/runtime/ComTransportManager;->lock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 142
    throw p1

    :cond_49
    :goto_49
    return-void
.end method
