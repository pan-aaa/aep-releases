.class public Lcom/hozonauto/sr/util/SrEnvDebugUtil;
.super Ljava/lang/Object;
.source "SrEnvDebugUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/sr/util/SrEnvDebugUtil$OnReceiveListener;,
        Lcom/hozonauto/sr/util/SrEnvDebugUtil$SrEnvDebugReceiver;,
        Lcom/hozonauto/sr/util/SrEnvDebugUtil$SrEnvDebugUtilHolder;
    }
.end annotation


# instance fields
.field private mDebugReceiver:Lcom/hozonauto/sr/util/SrEnvDebugUtil$SrEnvDebugReceiver;

.field private mEnvLogEnable:Z

.field private mEnvLogFilter:Z

.field private mEnvLogType:Z

.field private mReceiveListener:Lcom/hozonauto/sr/util/SrEnvDebugUtil$OnReceiveListener;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 29
    iput-boolean v0, p0, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->mEnvLogType:Z

    .line 30
    iput-boolean v0, p0, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->mEnvLogFilter:Z

    .line 34
    invoke-virtual {p0}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->init()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/sr/util/SrEnvDebugUtil$1;)V
    .registers 2

    .line 25
    invoke-direct {p0}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;-><init>()V

    return-void
.end method

.method static synthetic access$200(Lcom/hozonauto/sr/util/SrEnvDebugUtil;)Z
    .registers 1

    .line 25
    iget-boolean p0, p0, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->mEnvLogEnable:Z

    return p0
.end method

.method static synthetic access$300(Lcom/hozonauto/sr/util/SrEnvDebugUtil;)V
    .registers 1

    .line 25
    invoke-direct {p0}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->sendEnvLogEnableData()V

    return-void
.end method

.method static synthetic access$400(Lcom/hozonauto/sr/util/SrEnvDebugUtil;)Lcom/hozonauto/sr/util/SrEnvDebugUtil$OnReceiveListener;
    .registers 1

    .line 25
    iget-object p0, p0, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->mReceiveListener:Lcom/hozonauto/sr/util/SrEnvDebugUtil$OnReceiveListener;

    return-object p0
.end method

.method public static getInstance()Lcom/hozonauto/sr/util/SrEnvDebugUtil;
    .registers 1

    .line 38
    invoke-static {}, Lcom/hozonauto/sr/util/SrEnvDebugUtil$SrEnvDebugUtilHolder;->access$000()Lcom/hozonauto/sr/util/SrEnvDebugUtil;

    move-result-object v0

    return-object v0
.end method

.method private sendEnvLogEnableData()V
    .registers 4

    .line 143
    new-instance v0, Lcom/hozonauto/bridge/bean/CarMapData;

    invoke-direct {v0}, Lcom/hozonauto/bridge/bean/CarMapData;-><init>()V

    const-string v1, "UNITY_DEBUG_SWITCH"

    .line 144
    iput-object v1, v0, Lcom/hozonauto/bridge/bean/CarMapData;->action:Ljava/lang/String;

    .line 145
    iget-boolean v1, p0, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->mEnvLogEnable:Z

    if-eqz v1, :cond_10

    const-string v1, "1"

    goto :goto_12

    :cond_10
    const-string v1, "0"

    :goto_12
    iput-object v1, v0, Lcom/hozonauto/bridge/bean/CarMapData;->isEnvLogEnable:Ljava/lang/String;

    .line 146
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object v1

    const-string v2, "SR"

    invoke-virtual {v1, v2, v0}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Unity(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public init()V
    .registers 4

    .line 46
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->getInstance()Lcom/hozonauto/commonbase/utils/XNMmkvUtils;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "env_log_enable"

    invoke-virtual {v0, v2, v1}, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->mEnvLogEnable:Z

    .line 47
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->getInstance()Lcom/hozonauto/commonbase/utils/XNMmkvUtils;

    move-result-object v0

    const-string v2, "env_log_type"

    invoke-virtual {v0, v2, v1}, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->mEnvLogType:Z

    .line 48
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->getInstance()Lcom/hozonauto/commonbase/utils/XNMmkvUtils;

    move-result-object v0

    const-string v2, "env_log_filter"

    invoke-virtual {v0, v2, v1}, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->mEnvLogFilter:Z

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    .line 49
    iget-boolean v2, p0, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->mEnvLogEnable:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    aput-object v2, v0, v1

    iget-boolean v1, p0, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->mEnvLogType:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget-boolean v1, p0, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->mEnvLogFilter:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const-string v1, "SrEnvDebugUtil"

    const-string v2, "mEnvLogEnable:{?}, mEnvLogType:{?} , mEnvLogFilter:{?}"

    invoke-static {v1, v2, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 50
    invoke-direct {p0}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->sendEnvLogEnableData()V

    return-void
.end method

.method public isEnvLogEnable()Z
    .registers 2

    .line 58
    iget-boolean v0, p0, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->mEnvLogEnable:Z

    return v0
.end method

.method public isEnvLogFilter()Z
    .registers 2

    .line 74
    iget-boolean v0, p0, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->mEnvLogFilter:Z

    return v0
.end method

.method public isEnvLogType()Z
    .registers 2

    .line 62
    iget-boolean v0, p0, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->mEnvLogType:Z

    return v0
.end method

.method public registerReceiver()V
    .registers 4

    .line 78
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "com.hozonauto.sr.ACTION_HOZON_DEBUG_SR_ENV"

    .line 79
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 81
    iget-object v1, p0, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->mDebugReceiver:Lcom/hozonauto/sr/util/SrEnvDebugUtil$SrEnvDebugReceiver;

    if-nez v1, :cond_1e

    .line 82
    new-instance v1, Lcom/hozonauto/sr/util/SrEnvDebugUtil$SrEnvDebugReceiver;

    invoke-direct {v1, p0}, Lcom/hozonauto/sr/util/SrEnvDebugUtil$SrEnvDebugReceiver;-><init>(Lcom/hozonauto/sr/util/SrEnvDebugUtil;)V

    iput-object v1, p0, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->mDebugReceiver:Lcom/hozonauto/sr/util/SrEnvDebugUtil$SrEnvDebugReceiver;

    .line 83
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->mDebugReceiver:Lcom/hozonauto/sr/util/SrEnvDebugUtil$SrEnvDebugReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/app/Application;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    :cond_1e
    return-void
.end method

.method public setEnvLogEnable(Z)V
    .registers 2

    .line 54
    iput-boolean p1, p0, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->mEnvLogEnable:Z

    return-void
.end method

.method public setEnvLogFilter(Z)V
    .registers 2

    .line 70
    iput-boolean p1, p0, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->mEnvLogFilter:Z

    return-void
.end method

.method public setEnvLogType(Z)V
    .registers 2

    .line 66
    iput-boolean p1, p0, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->mEnvLogType:Z

    return-void
.end method

.method public setOnReceiveListener(Lcom/hozonauto/sr/util/SrEnvDebugUtil$OnReceiveListener;)V
    .registers 2

    .line 154
    iput-object p1, p0, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->mReceiveListener:Lcom/hozonauto/sr/util/SrEnvDebugUtil$OnReceiveListener;

    return-void
.end method

.method public unregisterReceiver()V
    .registers 3

    .line 88
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->mDebugReceiver:Lcom/hozonauto/sr/util/SrEnvDebugUtil$SrEnvDebugReceiver;

    if-eqz v0, :cond_10

    .line 89
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->mDebugReceiver:Lcom/hozonauto/sr/util/SrEnvDebugUtil$SrEnvDebugReceiver;

    invoke-virtual {v0, v1}, Landroid/app/Application;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    .line 90
    iput-object v0, p0, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->mDebugReceiver:Lcom/hozonauto/sr/util/SrEnvDebugUtil$SrEnvDebugReceiver;

    :cond_10
    return-void
.end method
