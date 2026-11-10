.class public Lics/com/runtime/ComTransportSomeipMonitor;
.super Lics/com/runtime/ComTransportMonitor;
.source "ComTransportSomeipMonitor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lics/com/runtime/ComTransportSomeipMonitor$ComTransportSomeipMonitorCallback;
    }
.end annotation


# static fields
.field private static TAG:Ljava/lang/String; = "ComTransportSomeipMonitor"


# instance fields
.field private m_instanceHandle:Lics/com/runtime/InstanceHandle;

.field private m_someipBindingMonitor:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingMonitor;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingMonitor;Lics/com/runtime/InstanceHandle;)V
    .registers 4

    .line 18
    invoke-direct {p0}, Lics/com/runtime/ComTransportMonitor;-><init>()V

    const/4 v0, 0x0

    .line 15
    iput-object v0, p0, Lics/com/runtime/ComTransportSomeipMonitor;->m_someipBindingMonitor:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingMonitor;

    .line 16
    iput-object v0, p0, Lics/com/runtime/ComTransportSomeipMonitor;->m_instanceHandle:Lics/com/runtime/InstanceHandle;

    .line 19
    iput-object p1, p0, Lics/com/runtime/ComTransportSomeipMonitor;->m_someipBindingMonitor:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingMonitor;

    .line 20
    iput-object p2, p0, Lics/com/runtime/ComTransportSomeipMonitor;->m_instanceHandle:Lics/com/runtime/InstanceHandle;

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .registers 1

    .line 10
    sget-object v0, Lics/com/runtime/ComTransportSomeipMonitor;->TAG:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public query()[Lics/com/runtime/InstanceHandle;
    .registers 8

    .line 50
    iget-object v0, p0, Lics/com/runtime/ComTransportSomeipMonitor;->m_someipBindingMonitor:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingMonitor;

    const/4 v1, 0x0

    if-eqz v0, :cond_42

    .line 52
    :try_start_5
    invoke-interface {v0}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingMonitor;->query()Ljava/util/ArrayList;

    move-result-object v0

    .line 54
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [Lics/com/runtime/InstanceHandle;

    move v3, v1

    .line 56
    :goto_10
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_2a

    .line 57
    new-instance v4, Lics/com/runtime/InstanceHandle;

    iget-object v5, p0, Lics/com/runtime/ComTransportSomeipMonitor;->m_instanceHandle:Lics/com/runtime/InstanceHandle;

    iget-object v5, v5, Lics/com/runtime/InstanceHandle;->serviceInfo:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-direct {v4, v5, v6}, Lics/com/runtime/InstanceHandle;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    aput-object v4, v2, v3
    :try_end_27
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_27} :catch_2b

    add-int/lit8 v3, v3, 0x1

    goto :goto_10

    :cond_2a
    return-object v2

    :catch_2b
    move-exception v0

    .line 62
    sget-object v2, Lics/com/runtime/ComTransportSomeipMonitor;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " ComTransportSomeipMonitor query() Exception "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_42
    new-array v0, v1, [Lics/com/runtime/InstanceHandle;

    return-object v0
.end method

.method public start(Lics/com/runtime/FindHandleCallback;)I
    .registers 5

    .line 25
    new-instance v0, Lics/com/runtime/ComTransportSomeipMonitor$ComTransportSomeipMonitorCallback;

    invoke-direct {v0, p0, p1}, Lics/com/runtime/ComTransportSomeipMonitor$ComTransportSomeipMonitorCallback;-><init>(Lics/com/runtime/ComTransportSomeipMonitor;Lics/com/runtime/FindHandleCallback;)V

    .line 26
    iget-object p1, p0, Lics/com/runtime/ComTransportSomeipMonitor;->m_someipBindingMonitor:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingMonitor;

    if-eqz p1, :cond_24

    .line 28
    :try_start_9
    invoke-interface {p1, v0}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingMonitor;->start(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingMonitorCallback;)V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_c} :catch_d

    goto :goto_24

    :catch_d
    move-exception p1

    .line 30
    sget-object v0, Lics/com/runtime/ComTransportSomeipMonitor;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " ComTransportSomeipMonitor start() Exception "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_24
    :goto_24
    const/4 p1, 0x0

    return p1
.end method

.method public stop()V
    .registers 5

    .line 38
    iget-object v0, p0, Lics/com/runtime/ComTransportSomeipMonitor;->m_someipBindingMonitor:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingMonitor;

    if-eqz v0, :cond_1f

    .line 40
    :try_start_4
    invoke-interface {v0}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBindingMonitor;->stop()V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_7} :catch_8

    goto :goto_1f

    :catch_8
    move-exception v0

    .line 42
    sget-object v1, Lics/com/runtime/ComTransportSomeipMonitor;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " ComTransportSomeipMonitor stop() Exception "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1f
    :goto_1f
    return-void
.end method
