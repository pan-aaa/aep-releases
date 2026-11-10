.class public Lcom/hozonauto/adas/AdasToSysUIDispatcher;
.super Ljava/lang/Object;
.source "AdasToSysUIDispatcher.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/adas/AdasToSysUIDispatcher$ISystemUIConnectListener;
    }
.end annotation


# static fields
.field private static mConnectListener:Lcom/hozonauto/systemuilib/manager/ServiceConnectListener;

.field private static mIsConnected:Z

.field private static mSystemUIConnectListener:Lcom/hozonauto/adas/AdasToSysUIDispatcher$ISystemUIConnectListener;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 26
    new-instance v0, Lcom/hozonauto/adas/AdasToSysUIDispatcher$1;

    invoke-direct {v0}, Lcom/hozonauto/adas/AdasToSysUIDispatcher$1;-><init>()V

    sput-object v0, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->mConnectListener:Lcom/hozonauto/systemuilib/manager/ServiceConnectListener;

    return-void
.end method

.method static synthetic access$000()Z
    .registers 1

    .line 21
    sget-boolean v0, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->mIsConnected:Z

    return v0
.end method

.method static synthetic access$002(Z)Z
    .registers 1

    .line 21
    sput-boolean p0, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->mIsConnected:Z

    return p0
.end method

.method static synthetic access$100()Lcom/hozonauto/adas/AdasToSysUIDispatcher$ISystemUIConnectListener;
    .registers 1

    .line 21
    sget-object v0, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->mSystemUIConnectListener:Lcom/hozonauto/adas/AdasToSysUIDispatcher$ISystemUIConnectListener;

    return-object v0
.end method

.method public static init(Lcom/hozonauto/adas/AdasToSysUIDispatcher$ISystemUIConnectListener;)V
    .registers 3

    .line 38
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isMapFullScreenEnable()Z

    move-result v0

    const-string v1, "AdasOuterDispatcher"

    if-nez v0, :cond_e

    const-string p0, "init !CarConfig.isMapFullScreenEnable()"

    .line 39
    invoke-static {v1, p0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_e
    const-string v0, "init"

    .line 42
    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 43
    sput-object p0, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->mSystemUIConnectListener:Lcom/hozonauto/adas/AdasToSysUIDispatcher$ISystemUIConnectListener;

    .line 44
    invoke-static {}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->getInstance()Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    move-result-object p0

    sget-object v0, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->mConnectListener:Lcom/hozonauto/systemuilib/manager/ServiceConnectListener;

    invoke-virtual {p0, v0}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->registerServiceConnectListener(Lcom/hozonauto/systemuilib/manager/ServiceConnectListener;)V

    .line 45
    invoke-static {}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->getInstance()Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    move-result-object p0

    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->init(Landroid/content/Context;)V

    return-void
.end method

.method private static isDisable()Z
    .registers 1

    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sAdasAlwaysOn:Z

    if-eqz v0, :cond_6

    const/4 v0, 0x0

    return v0

    :cond_6
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isMapFullScreenEnable()Z

    move-result v0

    if-eqz v0, :cond_13

    sget-boolean v0, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->mIsConnected:Z

    if-nez v0, :cond_11

    goto :goto_13

    :cond_11
    const/4 v0, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 v0, 0x1

    :goto_14
    return v0
.end method

.method public static setAdasIconVisible(Z)V
    .registers 4

    .line 131
    invoke-static {}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->isDisable()Z

    move-result v0

    const-string v1, "AdasOuterDispatcher"

    if-eqz v0, :cond_e

    const-string p0, "setAdasIconVisible isDisable()"

    .line 132
    invoke-static {v1, p0}, Lcom/hozonauto/commonbase/log/LogUtils;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 135
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setAdasIconVisible visible:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 136
    invoke-static {}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->getInstance()Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->setAdasContainerVisible(Z)V

    return-void
.end method

.method public static setIconSpeed(Ljava/lang/String;I)V
    .registers 5

    .line 77
    invoke-static {}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->isDisable()Z

    move-result v0

    const-string v1, "AdasOuterDispatcher"

    if-eqz v0, :cond_e

    const-string p0, "setIconSpeed isDisable()"

    .line 78
    invoke-static {v1, p0}, Lcom/hozonauto/commonbase/log/LogUtils;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 81
    :cond_e
    invoke-static {}, Lcom/hozonauto/commonbase/split/SplitUtil;->isSrCarCardStatus()Z

    move-result v0

    sget-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sAdasAlwaysOn:Z

    if-nez v2, :cond_18

    if-nez v0, :cond_3c

    .line 82
    :cond_18
    invoke-static {}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->getInstance()Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->setSpeed(Ljava/lang/String;I)V

    .line 83
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setIconSpeed type:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " ,speed:"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_41

    :cond_3c
    const-string p0, "setIconSpeed !SplitUtil.isMapFullScreen()"

    .line 85
    invoke-static {v1, p0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_41
    return-void
.end method

.method public static setIconStatusAndVisible(Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 6

    .line 54
    invoke-static {}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->isDisable()Z

    move-result v0

    const-string v1, "AdasOuterDispatcher"

    if-eqz v0, :cond_e

    const-string p0, "setIconStatusAndVisible isDisable"

    .line 55
    invoke-static {v1, p0}, Lcom/hozonauto/commonbase/log/LogUtils;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 58
    :cond_e
    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sAdasAlwaysOn:Z

    if-eqz v0, :cond_1b

    const-string v0, "type_acc"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    const/4 p2, 0x1

    :cond_1b
    invoke-static {}, Lcom/hozonauto/commonbase/split/SplitUtil;->isSrCarCardStatus()Z

    move-result v0

    sget-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sAdasAlwaysOn:Z

    if-nez v2, :cond_25

    if-nez v0, :cond_58

    .line 59
    :cond_25
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setIconStatusAndVisible type:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ,status:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ,visible:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    invoke-static {}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->getInstance()Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->setStatus(Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    invoke-static {}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->getInstance()Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    move-result-object p1

    invoke-virtual {p1, p0, p2}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->setVisible(Ljava/lang/String;Z)V

    goto :goto_5d

    :cond_58
    const-string p0, "setIconStatusAndVisible !SplitUtil.isMapFullScreen()"

    .line 63
    invoke-static {v1, p0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_5d
    return-void
.end method

.method public static setIconVisible(Ljava/lang/String;Z)V
    .registers 5

    .line 68
    invoke-static {}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->isDisable()Z

    move-result v0

    const-string v1, "AdasOuterDispatcher"

    if-eqz v0, :cond_e

    const-string p0, "setIconVisible isDisable()"

    .line 69
    invoke-static {v1, p0}, Lcom/hozonauto/commonbase/log/LogUtils;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 72
    :cond_e
    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sAdasAlwaysOn:Z

    if-eqz v0, :cond_1b

    const-string v0, "type_acc"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    const/4 p1, 0x1

    :cond_1b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setIconVisible type:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ,visible:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    invoke-static {}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->getInstance()Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->setVisible(Ljava/lang/String;Z)V

    return-void
.end method

.method public static setShowCamera(Z)V
    .registers 4

    .line 104
    invoke-static {}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->isDisable()Z

    move-result v0

    const-string v1, "AdasOuterDispatcher"

    if-eqz v0, :cond_e

    const-string p0, "setIconSpeed isDisable()"

    .line 105
    invoke-static {v1, p0}, Lcom/hozonauto/commonbase/log/LogUtils;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 108
    :cond_e
    invoke-static {}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->getInstance()Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    move-result-object v0

    const-string v2, "type_speedlimit"

    invoke-virtual {v0, v2, p0}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->setCamera(Ljava/lang/String;Z)V

    .line 109
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isShowCamera :"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static setShowExceed(Z)V
    .registers 4

    .line 118
    invoke-static {}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->isDisable()Z

    move-result v0

    const-string v1, "AdasOuterDispatcher"

    if-eqz v0, :cond_e

    const-string p0, "setIconSpeed isDisable()"

    .line 119
    invoke-static {v1, p0}, Lcom/hozonauto/commonbase/log/LogUtils;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 122
    :cond_e
    invoke-static {}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->getInstance()Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    move-result-object v0

    const-string v2, "type_speedlimit"

    invoke-virtual {v0, v2, p0}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->setExceed(Ljava/lang/String;Z)V

    .line 123
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setExceed isExceed:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static setSpeed(I)V
    .registers 4

    .line 90
    invoke-static {}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->isDisable()Z

    move-result v0

    const-string v1, "AdasOuterDispatcher"

    if-eqz v0, :cond_e

    const-string p0, "setIconSpeed isDisable()"

    .line 91
    invoke-static {v1, p0}, Lcom/hozonauto/commonbase/log/LogUtils;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 94
    :cond_e
    invoke-static {}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->getInstance()Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    move-result-object v0

    const-string v2, "type_speedlimit"

    invoke-virtual {v0, v2, p0}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->setSpeed(Ljava/lang/String;I)V

    .line 95
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setSpeed speed:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static unInit()V
    .registers 2

    const-string v0, "AdasOuterDispatcher"

    const-string v1, "unInit"

    .line 49
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 50
    invoke-static {}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->getInstance()Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    move-result-object v0

    sget-object v1, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->mConnectListener:Lcom/hozonauto/systemuilib/manager/ServiceConnectListener;

    invoke-virtual {v0, v1}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->unregisterServiceConnectListener(Lcom/hozonauto/systemuilib/manager/ServiceConnectListener;)V

    return-void
.end method
