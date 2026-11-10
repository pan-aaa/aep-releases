.class public Lcom/iauto/SomeipHidlManager/SomeipHidlManager;
.super Ljava/lang/Object;
.source "SomeipHidlManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/iauto/SomeipHidlManager/SomeipHidlManager$SomeipHidlIManager;
    }
.end annotation


# static fields
.field private static instance:Lcom/iauto/SomeipHidlManager/SomeipHidlManager;


# instance fields
.field private final mLock:Ljava/lang/Object;

.field private m_someipBinding:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBinding;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 44
    new-instance v0, Lcom/iauto/SomeipHidlManager/SomeipHidlManager;

    invoke-direct {v0}, Lcom/iauto/SomeipHidlManager/SomeipHidlManager;-><init>()V

    sput-object v0, Lcom/iauto/SomeipHidlManager/SomeipHidlManager;->instance:Lcom/iauto/SomeipHidlManager/SomeipHidlManager;

    return-void
.end method

.method private constructor <init>()V
    .registers 3

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/iauto/SomeipHidlManager/SomeipHidlManager;->mLock:Ljava/lang/Object;

    const/4 v1, 0x0

    .line 51
    iput-object v1, p0, Lcom/iauto/SomeipHidlManager/SomeipHidlManager;->m_someipBinding:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBinding;

    .line 47
    monitor-enter v0

    .line 48
    :try_start_e
    invoke-static {}, Lcom/iauto/SomeipHidlManager/SomeipHidlManager$SomeipHidlIManager;->get()Lcom/iauto/SomeipHidlManager/SomeipHidlManager$SomeipHidlIManager;

    .line 49
    monitor-exit v0

    return-void

    :catchall_13
    move-exception v1

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_e .. :try_end_15} :catchall_13

    throw v1
.end method

.method public static GetInstance()Lcom/iauto/SomeipHidlManager/SomeipHidlManager;
    .registers 1

    .line 57
    sget-object v0, Lcom/iauto/SomeipHidlManager/SomeipHidlManager;->instance:Lcom/iauto/SomeipHidlManager/SomeipHidlManager;

    return-object v0
.end method


# virtual methods
.method public makeSomeipBinding(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/BindingHandler;)Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBinding;
    .registers 4

    .line 61
    invoke-static {}, Lcom/iauto/SomeipHidlManager/SomeipHidlManager$SomeipHidlIManager;->get()Lcom/iauto/SomeipHidlManager/SomeipHidlManager$SomeipHidlIManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/iauto/SomeipHidlManager/SomeipHidlManager$SomeipHidlIManager;->getSomeipHidlManager()Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportBindingManager;

    move-result-object v0

    if-eqz v0, :cond_30

    .line 63
    iget-object v1, p0, Lcom/iauto/SomeipHidlManager/SomeipHidlManager;->m_someipBinding:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBinding;

    if-nez v1, :cond_2f

    .line 65
    :try_start_e
    invoke-interface {v0, p1}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportBindingManager;->makeSomeipBinding(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/BindingHandler;)Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBinding;

    move-result-object p1

    iput-object p1, p0, Lcom/iauto/SomeipHidlManager/SomeipHidlManager;->m_someipBinding:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBinding;
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_e .. :try_end_14} :catch_15

    goto :goto_2c

    :catch_15
    move-exception p1

    .line 67
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " ITransportBindingManager ITransportBindingManager.makeSomeipBinding() Exception "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SomeipHidlManager"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 69
    :goto_2c
    iget-object p1, p0, Lcom/iauto/SomeipHidlManager/SomeipHidlManager;->m_someipBinding:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/ITransportSomeipBinding;

    return-object p1

    :cond_2f
    return-object v1

    :cond_30
    const/4 p1, 0x0

    return-object p1
.end method
