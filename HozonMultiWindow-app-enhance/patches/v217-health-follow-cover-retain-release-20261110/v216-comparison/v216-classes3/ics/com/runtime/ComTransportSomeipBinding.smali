.class public Lics/com/runtime/ComTransportSomeipBinding;
.super Lics/com/runtime/ComTransportBinding;
.source "ComTransportSomeipBinding.java"


# static fields
.field private static TAG:Ljava/lang/String; = "ComTransportSomeipBinding"


# instance fields
.field private m_someipBinding:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBinding;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 16
    invoke-direct {p0}, Lics/com/runtime/ComTransportBinding;-><init>()V

    const/4 v0, 0x0

    .line 14
    iput-object v0, p0, Lics/com/runtime/ComTransportSomeipBinding;->m_someipBinding:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBinding;

    return-void
.end method

.method public constructor <init>(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBinding;)V
    .registers 3

    .line 20
    invoke-direct {p0}, Lics/com/runtime/ComTransportBinding;-><init>()V

    const/4 v0, 0x0

    .line 14
    iput-object v0, p0, Lics/com/runtime/ComTransportSomeipBinding;->m_someipBinding:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBinding;

    .line 21
    iput-object p1, p0, Lics/com/runtime/ComTransportSomeipBinding;->m_someipBinding:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBinding;

    return-void
.end method


# virtual methods
.method public loadManifest(Ljava/lang/String;Lics/com/runtime/ComTransportManifest;)V
    .registers 9

    .line 25
    iget-object v0, p0, Lics/com/runtime/ComTransportSomeipBinding;->m_someipBinding:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBinding;

    if-nez v0, :cond_c

    .line 26
    sget-object p1, Lics/com/runtime/ComTransportSomeipBinding;->TAG:Ljava/lang/String;

    const-string p2, " ITransportBindingManager ITransportBindingManager.loadManifest() error!"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4d

    .line 29
    :cond_c
    :try_start_c
    new-instance v2, Ljava/util/ArrayList;

    iget-object v0, p2, Lics/com/runtime/ComTransportManifest;->methods:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 30
    new-instance v3, Ljava/util/ArrayList;

    iget-object v0, p2, Lics/com/runtime/ComTransportManifest;->events:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 31
    new-instance v4, Ljava/util/ArrayList;

    iget-object v0, p2, Lics/com/runtime/ComTransportManifest;->fields:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {v4, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 32
    iget-object v0, p0, Lics/com/runtime/ComTransportSomeipBinding;->m_someipBinding:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBinding;

    iget-object v5, p2, Lics/com/runtime/ComTransportManifest;->deploymentManifest:Ljava/lang/String;

    move-object v1, p1

    invoke-interface/range {v0 .. v5}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBinding;->loadManifest(Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/lang/String;)V
    :try_end_35
    .catch Landroid/os/RemoteException; {:try_start_c .. :try_end_35} :catch_36

    goto :goto_4d

    :catch_36
    move-exception p1

    .line 35
    sget-object p2, Lics/com/runtime/ComTransportSomeipBinding;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " ITransportBindingManager ITransportBindingManager.loadManifest() Exception "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_4d
    return-void
.end method

.method public makeMonitor(Lics/com/runtime/InstanceHandle;)Lics/com/runtime/ComTransportMonitor;
    .registers 6

    .line 44
    iget-object v0, p0, Lics/com/runtime/ComTransportSomeipBinding;->m_someipBinding:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBinding;

    const/4 v1, 0x0

    if-nez v0, :cond_d

    .line 45
    sget-object p1, Lics/com/runtime/ComTransportSomeipBinding;->TAG:Ljava/lang/String;

    const-string v0, " ITransportBindingManager ITransportBindingManager.makeMonitor() error!"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 49
    :cond_d
    :try_start_d
    iget-object v2, p1, Lics/com/runtime/InstanceHandle;->serviceInfo:Ljava/lang/String;

    iget-object v3, p1, Lics/com/runtime/InstanceHandle;->instanceId:Ljava/lang/String;

    invoke-interface {v0, v2, v3}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBinding;->makeMonitor(Ljava/lang/String;Ljava/lang/String;)Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingMonitor;

    move-result-object v0

    .line 50
    new-instance v2, Lics/com/runtime/ComTransportSomeipMonitor;

    invoke-direct {v2, v0, p1}, Lics/com/runtime/ComTransportSomeipMonitor;-><init>(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingMonitor;Lics/com/runtime/InstanceHandle;)V
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_1a} :catch_1b

    return-object v2

    :catch_1b
    move-exception p1

    .line 53
    sget-object v0, Lics/com/runtime/ComTransportSomeipBinding;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " ITransportBindingManager ITransportBindingManager.makeMonitor() Exception "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

.method public makeProxy(Lics/com/runtime/InstanceHandle;)Lics/com/runtime/ComTransportProxy;
    .registers 6

    .line 60
    iget-object v0, p0, Lics/com/runtime/ComTransportSomeipBinding;->m_someipBinding:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBinding;

    const/4 v1, 0x0

    if-nez v0, :cond_d

    .line 61
    sget-object p1, Lics/com/runtime/ComTransportSomeipBinding;->TAG:Ljava/lang/String;

    const-string v0, " ITransportBindingManager ITransportBindingManager.makeProxy() error!"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 65
    :cond_d
    :try_start_d
    iget-object v2, p1, Lics/com/runtime/InstanceHandle;->serviceInfo:Ljava/lang/String;

    iget-object p1, p1, Lics/com/runtime/InstanceHandle;->instanceId:Ljava/lang/String;

    invoke-interface {v0, v2, p1}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBinding;->makeProxy(Ljava/lang/String;Ljava/lang/String;)Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingProxy;

    move-result-object p1

    .line 66
    new-instance v0, Lics/com/runtime/ComTransportSomeipProxy;

    invoke-direct {v0, p1}, Lics/com/runtime/ComTransportSomeipProxy;-><init>(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingProxy;)V
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_1a} :catch_1b

    return-object v0

    :catch_1b
    move-exception p1

    .line 69
    sget-object v0, Lics/com/runtime/ComTransportSomeipBinding;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " ITransportBindingManager ITransportBindingManager.makeProxy() Exception "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

.method public makeSkeleton(Lics/com/runtime/InstanceHandle;)Lics/com/runtime/ComTransportSkeleton;
    .registers 6

    .line 76
    iget-object v0, p0, Lics/com/runtime/ComTransportSomeipBinding;->m_someipBinding:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBinding;

    const/4 v1, 0x0

    if-nez v0, :cond_d

    .line 77
    sget-object p1, Lics/com/runtime/ComTransportSomeipBinding;->TAG:Ljava/lang/String;

    const-string v0, " ITransportBindingManager ITransportBindingManager.makeSkeleton() error!"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 81
    :cond_d
    :try_start_d
    iget-object v2, p1, Lics/com/runtime/InstanceHandle;->serviceInfo:Ljava/lang/String;

    iget-object p1, p1, Lics/com/runtime/InstanceHandle;->instanceId:Ljava/lang/String;

    invoke-interface {v0, v2, p1}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBinding;->makeSkeleton(Ljava/lang/String;Ljava/lang/String;)Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;

    move-result-object p1

    .line 82
    new-instance v0, Lics/com/runtime/ComTransportSomeipSkeleton;

    invoke-direct {v0, p1}, Lics/com/runtime/ComTransportSomeipSkeleton;-><init>(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingSkeleton;)V
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_1a} :catch_1b

    return-object v0

    :catch_1b
    move-exception p1

    .line 85
    sget-object v0, Lics/com/runtime/ComTransportSomeipBinding;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " ITransportBindingManager ITransportBindingManager.makeSkeleton() Exception "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method
