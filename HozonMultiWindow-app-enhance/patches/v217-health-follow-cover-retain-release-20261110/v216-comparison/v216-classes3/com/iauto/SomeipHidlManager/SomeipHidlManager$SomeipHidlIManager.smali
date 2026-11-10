.class final Lcom/iauto/SomeipHidlManager/SomeipHidlManager$SomeipHidlIManager;
.super Lara/com/hwservice/HwServiceBase;
.source "SomeipHidlManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/iauto/SomeipHidlManager/SomeipHidlManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SomeipHidlIManager"
.end annotation


# static fields
.field private static final gSomeipHidlIManager:Lcom/iauto/SomeipHidlManager/SomeipHidlManager$SomeipHidlIManager;


# instance fields
.field private final mLock:Ljava/lang/Object;

.field private msomeipmanager:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportBindingManager;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 162
    new-instance v0, Lcom/iauto/SomeipHidlManager/SomeipHidlManager$SomeipHidlIManager;

    invoke-direct {v0}, Lcom/iauto/SomeipHidlManager/SomeipHidlManager$SomeipHidlIManager;-><init>()V

    sput-object v0, Lcom/iauto/SomeipHidlManager/SomeipHidlManager$SomeipHidlIManager;->gSomeipHidlIManager:Lcom/iauto/SomeipHidlManager/SomeipHidlManager$SomeipHidlIManager;

    return-void
.end method

.method private constructor <init>()V
    .registers 3

    .line 171
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "ServiceConnection"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lara/com/hwservice/HwServiceBase;-><init>(Landroid/os/HandlerThread;)V

    .line 164
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/iauto/SomeipHidlManager/SomeipHidlManager$SomeipHidlIManager;->mLock:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 167
    iput-object v0, p0, Lcom/iauto/SomeipHidlManager/SomeipHidlManager$SomeipHidlIManager;->msomeipmanager:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportBindingManager;

    const-string v0, "android.vendor.ics.system.ara.com.src.transportmanager@1.0::ITransportBindingManager"

    .line 172
    invoke-virtual {p0, v0}, Lara/com/hwservice/HwServiceBase;->getService(Ljava/lang/String;)V

    return-void
.end method

.method public static get()Lcom/iauto/SomeipHidlManager/SomeipHidlManager$SomeipHidlIManager;
    .registers 1

    .line 176
    sget-object v0, Lcom/iauto/SomeipHidlManager/SomeipHidlManager$SomeipHidlIManager;->gSomeipHidlIManager:Lcom/iauto/SomeipHidlManager/SomeipHidlManager$SomeipHidlIManager;

    return-object v0
.end method


# virtual methods
.method public getSomeipHidlManager()Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportBindingManager;
    .registers 4

    .line 200
    :try_start_0
    invoke-static {}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportBindingManager;->getService()Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportBindingManager;

    move-result-object v0

    iput-object v0, p0, Lcom/iauto/SomeipHidlManager/SomeipHidlManager$SomeipHidlIManager;->msomeipmanager:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportBindingManager;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_6} :catch_7

    goto :goto_1e

    :catch_7
    move-exception v0

    .line 204
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " ITransportBindingManager ITransportBindingManager.getService() Exception "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SomeipHidlManager"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 207
    :goto_1e
    iget-object v0, p0, Lcom/iauto/SomeipHidlManager/SomeipHidlManager$SomeipHidlIManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 208
    :try_start_21
    iget-object v1, p0, Lcom/iauto/SomeipHidlManager/SomeipHidlManager$SomeipHidlIManager;->msomeipmanager:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportBindingManager;

    if-nez v1, :cond_2c

    const-string v1, "SomeipHidlManager"

    const-string v2, " ITransportBindingManager msomeipmanager null "

    .line 210
    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 213
    :cond_2c
    iget-object v1, p0, Lcom/iauto/SomeipHidlManager/SomeipHidlManager$SomeipHidlIManager;->msomeipmanager:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportBindingManager;

    monitor-exit v0

    return-object v1

    :catchall_30
    move-exception v1

    .line 214
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_21 .. :try_end_32} :catchall_30

    throw v1
.end method

.method public onHwBinderConnected(Landroid/os/IHwBinder;Ljava/lang/String;)V
    .registers 3

    const-string p1, "android.vendor.ics.system.ara.com.src.transportmanager@1.0::ITransportBindingManager"

    if-ne p2, p1, :cond_c

    .line 182
    iget-object p1, p0, Lcom/iauto/SomeipHidlManager/SomeipHidlManager$SomeipHidlIManager;->mLock:Ljava/lang/Object;

    monitor-enter p1

    .line 184
    :try_start_7
    monitor-exit p1

    goto :goto_c

    :catchall_9
    move-exception p2

    monitor-exit p1
    :try_end_b
    .catchall {:try_start_7 .. :try_end_b} :catchall_9

    throw p2

    :cond_c
    :goto_c
    return-void
.end method

.method public onHwBinderDisconnected(Landroid/os/IHwBinder;Ljava/lang/String;)V
    .registers 3

    const-string p1, "android.vendor.ics.system.ara.com.src.transportmanager@1.0::ITransportBindingManager"

    if-ne p2, p1, :cond_c

    .line 192
    iget-object p1, p0, Lcom/iauto/SomeipHidlManager/SomeipHidlManager$SomeipHidlIManager;->mLock:Ljava/lang/Object;

    monitor-enter p1

    .line 194
    :try_start_7
    monitor-exit p1

    goto :goto_c

    :catchall_9
    move-exception p2

    monitor-exit p1
    :try_end_b
    .catchall {:try_start_7 .. :try_end_b} :catchall_9

    throw p2

    :cond_c
    :goto_c
    return-void
.end method
