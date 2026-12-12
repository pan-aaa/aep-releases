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
    .locals 1

    .line 25
    new-instance v0, Lcom/hozonauto/adas/AdasToSysUIDispatcher$1;

    invoke-direct {v0}, Lcom/hozonauto/adas/AdasToSysUIDispatcher$1;-><init>()V

    sput-object v0, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->mConnectListener:Lcom/hozonauto/systemuilib/manager/ServiceConnectListener;

    return-void
.end method

.method static synthetic access$000()Z
    .locals 1

    .line 20
    sget-boolean v0, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->mIsConnected:Z

    return v0
.end method

.method static synthetic access$002(Z)Z
    .locals 0

    .line 20
    sput-boolean p0, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->mIsConnected:Z

    return p0
.end method

.method static synthetic access$100()Lcom/hozonauto/adas/AdasToSysUIDispatcher$ISystemUIConnectListener;
    .locals 1

    .line 20
    sget-object v0, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->mSystemUIConnectListener:Lcom/hozonauto/adas/AdasToSysUIDispatcher$ISystemUIConnectListener;

    return-object v0
.end method

.method public static init(Lcom/hozonauto/adas/AdasToSysUIDispatcher$ISystemUIConnectListener;)V
    .locals 2

    .line 37
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isMapFullScreenEnable()Z

    move-result v0

    # sr_ui_diag_init_begin
    sget-boolean v1, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->mIsConnected:Z

    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/roadtest/AdasUiDiagnostics;->initGate(ZZ)V
    # sr_ui_diag_init_end

    const-string v1, "AdasOuterDispatcher"

    if-nez v0, :cond_0

    const-string p0, "init !CarConfig.isMapFullScreenEnable()"

    .line 38
    invoke-static {v1, p0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    const-string v0, "init"

    .line 41
    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    sput-object p0, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->mSystemUIConnectListener:Lcom/hozonauto/adas/AdasToSysUIDispatcher$ISystemUIConnectListener;

    .line 43
    invoke-static {}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->getInstance()Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    move-result-object p0

    sget-object v0, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->mConnectListener:Lcom/hozonauto/systemuilib/manager/ServiceConnectListener;

    invoke-virtual {p0, v0}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->registerServiceConnectListener(Lcom/hozonauto/systemuilib/manager/ServiceConnectListener;)V

    .line 44
    invoke-static {}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->getInstance()Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    move-result-object p0

    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->init(Landroid/content/Context;)V

    return-void
.end method

.method private static isDisable()Z
    .locals 1

    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sAdasAlwaysOn:Z

    if-eqz v0, :ss_f1_original_disable

    const/4 v0, 0x0

    return v0

    :ss_f1_original_disable

    .line 89
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isMapFullScreenEnable()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->mIsConnected:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public static setAdasIconVisible(Z)V
    .locals 3

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->container(Z)Z
    move-result v0
    if-eqz v0, :legacy_sr_original
    return-void
    :legacy_sr_original

    .line 93
    invoke-static {}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->isDisable()Z

    move-result v0

    const-string v1, "AdasOuterDispatcher"

    if-eqz v0, :cond_0

    const-string p0, "setAdasIconVisible isDisable()"

    .line 94
    invoke-static {v1, p0}, Lcom/hozonauto/commonbase/log/LogUtils;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 97
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setAdasIconVisible visible:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    invoke-static {}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->getInstance()Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->setAdasContainerVisible(Z)V

    return-void
.end method

.method public static setIconSpeed(Ljava/lang/String;I)V
    .locals 3

    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->speed(Ljava/lang/String;I)Z
    move-result v0
    if-eqz v0, :legacy_sr_original
    return-void
    :legacy_sr_original

    .line 76
    invoke-static {}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->isDisable()Z

    move-result v0

    const-string v1, "AdasOuterDispatcher"

    if-eqz v0, :cond_0

    const-string p0, "setIconSpeed isDisable()"

    .line 77
    invoke-static {v1, p0}, Lcom/hozonauto/commonbase/log/LogUtils;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 80
    :cond_0
    invoke-static {}, Lcom/hozonauto/commonbase/split/SplitUtil;->isSrCarCardStatus()Z

    move-result v0

    sget-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sAdasAlwaysOn:Z

    if-nez v2, :ss_f1_speed_allowed

    if-nez v0, :cond_1

    :ss_f1_speed_allowed

    .line 81
    invoke-static {}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->getInstance()Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->setSpeed(Ljava/lang/String;I)V

    .line 82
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

    goto :goto_0

    :cond_1
    const-string p0, "setIconSpeed !SplitUtil.isMapFullScreen()"

    .line 84
    invoke-static {v1, p0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public static setIconStatusAndVisible(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 3

    invoke-static {p0, p1, p2}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->status(Ljava/lang/String;Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :legacy_sr_original
    return-void
    :legacy_sr_original

    .line 53
    invoke-static {}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->isDisable()Z

    move-result v0

    const-string v1, "AdasOuterDispatcher"

    if-eqz v0, :cond_0

    const-string p0, "setIconStatusAndVisible isDisable"

    .line 54
    invoke-static {v1, p0}, Lcom/hozonauto/commonbase/log/LogUtils;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 57
    :cond_0
    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sAdasAlwaysOn:Z

    if-eqz v0, :ss_f1_status_original

    const-string v0, "type_acc"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :ss_f1_status_original

    const/4 p2, 0x1

    :ss_f1_status_original

    invoke-static {}, Lcom/hozonauto/commonbase/split/SplitUtil;->isSrCarCardStatus()Z

    move-result v0

    sget-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sAdasAlwaysOn:Z

    if-nez v2, :ss_f1_status_allowed

    if-nez v0, :cond_1

    :ss_f1_status_allowed

    .line 58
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

    .line 59
    invoke-static {}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->getInstance()Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->setStatus(Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    invoke-static {}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->getInstance()Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    move-result-object p1

    invoke-virtual {p1, p0, p2}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->setVisible(Ljava/lang/String;Z)V

    goto :goto_0

    :cond_1
    const-string p0, "setIconStatusAndVisible !SplitUtil.isMapFullScreen()"

    .line 62
    invoke-static {v1, p0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public static setIconVisible(Ljava/lang/String;Z)V
    .locals 3

    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->visible(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :legacy_sr_original
    return-void
    :legacy_sr_original

    .line 67
    invoke-static {}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->isDisable()Z

    move-result v0

    const-string v1, "AdasOuterDispatcher"

    if-eqz v0, :cond_0

    const-string p0, "setIconVisible isDisable()"

    .line 68
    invoke-static {v1, p0}, Lcom/hozonauto/commonbase/log/LogUtils;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 71
    :cond_0
    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sAdasAlwaysOn:Z

    if-eqz v0, :ss_f1_visible_original

    const-string v0, "type_acc"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :ss_f1_visible_original

    const/4 p1, 0x1

    :ss_f1_visible_original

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

    .line 72
    invoke-static {}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->getInstance()Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->setVisible(Ljava/lang/String;Z)V

    return-void
.end method

.method public static unInit()V
    .locals 2

    const-string v0, "AdasOuterDispatcher"

    const-string v1, "unInit"

    .line 48
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    invoke-static {}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->getInstance()Lcom/hozonauto/systemuilib/manager/SystemUILibManager;

    move-result-object v0

    sget-object v1, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->mConnectListener:Lcom/hozonauto/systemuilib/manager/ServiceConnectListener;

    invoke-virtual {v0, v1}, Lcom/hozonauto/systemuilib/manager/SystemUILibManager;->unregisterServiceConnectListener(Lcom/hozonauto/systemuilib/manager/ServiceConnectListener;)V

    return-void
.end method

.method public static setLegacyRoadSpeedLimit(I)V
    .locals 1
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z
    move-result v0
    if-eqz v0, :legacy_road_speed_done
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->roadSpeedLimit(I)V
    :legacy_road_speed_done
    return-void
.end method

.method public static setLegacyCameraLimit(Z)V
    .locals 1
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z
    move-result v0
    if-eqz v0, :legacy_camera_done
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->cameraLimit(Z)V
    :legacy_camera_done
    return-void
.end method

.method public static setLegacyOverLimit(I)V
    .locals 1
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z
    move-result v0
    if-eqz v0, :legacy_over_done
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->overLimit(I)V
    :legacy_over_done
    return-void
.end method

.method public static setLegacyAccSpeed(Ljava/lang/String;)V
    .locals 1
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z
    move-result v0
    if-eqz v0, :legacy_acc_speed_done
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->accSpeed(Ljava/lang/String;)V
    :legacy_acc_speed_done
    return-void
.end method

.method public static setLegacyAccArrow(Ljava/lang/String;Z)V
    .locals 1
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->handlesLegacy()Z
    move-result v0
    if-eqz v0, :legacy_acc_arrow_done
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->accArrow(Ljava/lang/String;Z)V
    :legacy_acc_arrow_done
    return-void
.end method
