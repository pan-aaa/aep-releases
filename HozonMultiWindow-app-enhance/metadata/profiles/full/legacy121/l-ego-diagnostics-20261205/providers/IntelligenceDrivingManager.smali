.class public Lcom/hozonauto/adas/IntelligenceDrivingManager;
.super Ljava/lang/Object;
.source "IntelligenceDrivingManager.java"

# interfaces
.implements Lcom/hozonauto/commonbase/split/SplitUtil$ISRCarCardListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/adas/IntelligenceDrivingManager$IntelliRunnable;,
        Lcom/hozonauto/adas/IntelligenceDrivingManager$IntelligenceDrivingHolder;
    }
.end annotation


# instance fields
.field private SPEED_INTERVAL:J

.field private defaultAccDistance:I

.field private mAlarmList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hozonauto/adas/MultiAlarmBean;",
            ">;"
        }
    .end annotation
.end field

.field private mCarServiceListener:Lcom/hozonauto/libs/carmanager/CarServiceListener;

.field private final mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

.field private mFrameThreadExecutor:Ljava/util/concurrent/ExecutorService;

.field private mLastSpeedTime:J

.field private mNavInfoServiceManager:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;

.field private mNavServiceListener:Lcom/hozonauto/maplibs/navi/NavServiceManager$ConnectListener;

.field private final mPropIdMap:Ljava/util/HashMap;

.field private mTbtInfoListener:Lcom/hozonauto/maplibs/navi/listener/ITbtInfoListener;

.field private final mTrackingTaskHelper:Lcom/hozonauto/adas/AdasTrackingTaskHelper;

.field private final mValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x1f4

    .line 60
    iput-wide v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->SPEED_INTERVAL:J

    const-wide/16 v0, 0x0

    .line 61
    iput-wide v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mLastSpeedTime:J

    .line 158
    new-instance v0, Lcom/hozonauto/adas/IntelligenceDrivingManager$2;

    invoke-direct {v0, p0}, Lcom/hozonauto/adas/IntelligenceDrivingManager$2;-><init>(Lcom/hozonauto/adas/IntelligenceDrivingManager;)V

    iput-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mNavServiceListener:Lcom/hozonauto/maplibs/navi/NavServiceManager$ConnectListener;

    .line 393
    new-instance v0, Lcom/hozonauto/adas/IntelligenceDrivingManager$4;

    invoke-direct {v0, p0}, Lcom/hozonauto/adas/IntelligenceDrivingManager$4;-><init>(Lcom/hozonauto/adas/IntelligenceDrivingManager;)V

    iput-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mCarServiceListener:Lcom/hozonauto/libs/carmanager/CarServiceListener;

    .line 627
    new-instance v0, Lcom/hozonauto/adas/IntelligenceDrivingManager$5;

    invoke-direct {v0, p0}, Lcom/hozonauto/adas/IntelligenceDrivingManager$5;-><init>(Lcom/hozonauto/adas/IntelligenceDrivingManager;)V

    iput-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mTbtInfoListener:Lcom/hozonauto/maplibs/navi/listener/ITbtInfoListener;

    .line 111
    new-instance v0, Lcom/hozonauto/adas/DrivingStatusHelper;

    invoke-direct {v0}, Lcom/hozonauto/adas/DrivingStatusHelper;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    .line 112
    invoke-static {}, Lcom/hozonauto/adas/IntelliUtils;->getPropIdList()Ljava/util/HashMap;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mPropIdMap:Ljava/util/HashMap;

    .line 113
    new-instance v0, Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-direct {v0}, Lcom/hozonauto/adas/IntelliValueStorage;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    .line 114
    new-instance v1, Lcom/hozonauto/adas/AdasTrackingTaskHelper;

    invoke-direct {v1, v0}, Lcom/hozonauto/adas/AdasTrackingTaskHelper;-><init>(Lcom/hozonauto/adas/IntelliValueStorage;)V

    iput-object v1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mTrackingTaskHelper:Lcom/hozonauto/adas/AdasTrackingTaskHelper;

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/adas/IntelligenceDrivingManager$1;)V
    .locals 0

    .line 48
    invoke-direct {p0}, Lcom/hozonauto/adas/IntelligenceDrivingManager;-><init>()V

    return-void
.end method

.method static synthetic access$1000(Lcom/hozonauto/adas/IntelligenceDrivingManager;)Lcom/hozonauto/adas/DrivingStatusHelper;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/hozonauto/adas/IntelligenceDrivingManager;III)V
    .locals 0

    .line 48
    invoke-direct {p0, p1, p2, p3}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->operationSpeed(III)V

    return-void
.end method

.method static synthetic access$200(Lcom/hozonauto/adas/IntelligenceDrivingManager;)Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mNavInfoServiceManager:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;

    return-object p0
.end method

.method static synthetic access$202(Lcom/hozonauto/adas/IntelligenceDrivingManager;Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;)Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;
    .locals 0

    .line 48
    iput-object p1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mNavInfoServiceManager:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;

    return-object p1
.end method

.method static synthetic access$300(Lcom/hozonauto/adas/IntelligenceDrivingManager;)Lcom/hozonauto/maplibs/navi/listener/ITbtInfoListener;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mTbtInfoListener:Lcom/hozonauto/maplibs/navi/listener/ITbtInfoListener;

    return-object p0
.end method

.method static synthetic access$400(Lcom/hozonauto/adas/IntelligenceDrivingManager;)Ljava/util/HashMap;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mPropIdMap:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic access$500(Lcom/hozonauto/adas/IntelligenceDrivingManager;)Lcom/hozonauto/adas/IntelliValueStorage;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    return-object p0
.end method

.method static synthetic access$600(Lcom/hozonauto/adas/IntelligenceDrivingManager;)J
    .locals 2

    .line 48
    iget-wide v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mLastSpeedTime:J

    return-wide v0
.end method

.method static synthetic access$602(Lcom/hozonauto/adas/IntelligenceDrivingManager;J)J
    .locals 0

    .line 48
    iput-wide p1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mLastSpeedTime:J

    return-wide p1
.end method

.method static synthetic access$700(Lcom/hozonauto/adas/IntelligenceDrivingManager;)J
    .locals 2

    .line 48
    iget-wide v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->SPEED_INTERVAL:J

    return-wide v0
.end method

.method static synthetic access$800(Lcom/hozonauto/adas/IntelligenceDrivingManager;)Ljava/util/concurrent/ExecutorService;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mFrameThreadExecutor:Ljava/util/concurrent/ExecutorService;

    return-object p0
.end method

.method static synthetic access$802(Lcom/hozonauto/adas/IntelligenceDrivingManager;Ljava/util/concurrent/ExecutorService;)Ljava/util/concurrent/ExecutorService;
    .locals 0

    .line 48
    iput-object p1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mFrameThreadExecutor:Ljava/util/concurrent/ExecutorService;

    return-object p1
.end method

.method static synthetic access$900(Lcom/hozonauto/adas/IntelligenceDrivingManager;Landroid/car/hardware/CarPropertyValue;)V
    .locals 0

    .line 48
    invoke-direct {p0, p1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->receiveSignal(Landroid/car/hardware/CarPropertyValue;)V

    return-void
.end method

.method private callBackStorageData()V
    .locals 5

    .line 239
    invoke-direct {p0}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->restoreSpeedStorage()V

    .line 240
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->getAccSetSpeed()I

    move-result v0

    const/16 v1, 0x3e9

    const/4 v2, 0x4

    invoke-direct {p0, v0, v1, v2}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->operationSpeed(III)V

    .line 242
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->getCcsSpeed()I

    move-result v0

    const/16 v1, 0xfa1

    const/4 v2, 0x7

    invoke-direct {p0, v0, v1, v2}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->operationSpeed(III)V

    .line 244
    invoke-static {}, Lcom/hozonauto/adas/AdasViewManager;->getInstance()Lcom/hozonauto/adas/AdasViewManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/adas/AdasViewManager;->isNaviStatus()Z

    move-result v0

    const/4 v1, 0x5

    if-nez v0, :cond_0

    .line 245
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    iget v0, v0, Lcom/hozonauto/adas/IntelliValueStorage;->mTsrLimitSpeed:I

    invoke-static {v0}, Lcom/hozonauto/adas/IntelliUtils;->getTsrLimitSpeed(I)I

    move-result v0

    const/16 v2, 0x3eb

    invoke-direct {p0, v0, v2, v1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->operationSpeed(III)V

    .line 250
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    const/16 v2, 0x3ec

    iget-object v3, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    .line 251
    invoke-virtual {v3}, Lcom/hozonauto/adas/IntelliValueStorage;->getTsrForbidSign()I

    move-result v3

    .line 250
    invoke-virtual {v0, v2, v3, v1}, Lcom/hozonauto/adas/DrivingStatusHelper;->operationIntValue(III)V

    .line 253
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    const/4 v2, 0x1

    iget-object v3, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    .line 254
    invoke-virtual {v3}, Lcom/hozonauto/adas/IntelliValueStorage;->getTsrStraightLight()I

    move-result v3

    const/16 v4, 0x3ee

    .line 253
    invoke-virtual {v0, v4, v2, v3, v1}, Lcom/hozonauto/adas/DrivingStatusHelper;->operationDoubleIntValue(IIII)V

    .line 256
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    const/4 v2, 0x2

    iget-object v3, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    .line 257
    invoke-virtual {v3}, Lcom/hozonauto/adas/IntelliValueStorage;->getTsrLeftLight()I

    move-result v3

    .line 256
    invoke-virtual {v0, v4, v2, v3, v1}, Lcom/hozonauto/adas/DrivingStatusHelper;->operationDoubleIntValue(IIII)V

    .line 258
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    const/4 v2, 0x3

    iget-object v3, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    .line 259
    invoke-virtual {v3}, Lcom/hozonauto/adas/IntelliValueStorage;->getTsrRightLight()I

    move-result v3

    .line 258
    invoke-virtual {v0, v4, v2, v3, v1}, Lcom/hozonauto/adas/DrivingStatusHelper;->operationDoubleIntValue(IIII)V

    .line 261
    new-instance v0, Lcom/hozonauto/adas/-$$Lambda$IntelligenceDrivingManager$IJ_zDFhrya117GtNXfqThfonUzs;

    invoke-direct {v0, p0}, Lcom/hozonauto/adas/-$$Lambda$IntelligenceDrivingManager$IJ_zDFhrya117GtNXfqThfonUzs;-><init>(Lcom/hozonauto/adas/IntelligenceDrivingManager;)V

    invoke-static {v0}, Lcom/hozonauto/commonbase/task/TaskProxy;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private getErrorBean(I)Lcom/hozonauto/adas/MultiAlarmBean;
    .locals 3

    .line 214
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mAlarmList:Ljava/util/List;

    if-eqz v0, :cond_1

    .line 215
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/adas/MultiAlarmBean;

    .line 216
    iget-object v2, v1, Lcom/hozonauto/adas/MultiAlarmBean;->id:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ne v2, p1, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public static getInstance()Lcom/hozonauto/adas/IntelligenceDrivingManager;
    .locals 1

    .line 107
    invoke-static {}, Lcom/hozonauto/adas/IntelligenceDrivingManager$IntelligenceDrivingHolder;->access$100()Lcom/hozonauto/adas/IntelligenceDrivingManager;

    move-result-object v0

    return-object v0
.end method

.method private hideView()V
    .locals 2

    .line 209
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Lcom/hozonauto/adas/DrivingStatusHelper;->cancelNotify(I)V

    return-void
.end method

.method private initSplit()V
    .locals 1

    .line 133
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isMapFullScreenEnable()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->managerStarted()V

    return-void

    .line 136
    :cond_0
    invoke-static {p0}, Lcom/hozonauto/commonbase/split/SplitUtil;->addSrCarStateListener(Lcom/hozonauto/commonbase/split/SplitUtil$ISRCarCardListener;)V

    .line 137
    new-instance v0, Lcom/hozonauto/adas/IntelligenceDrivingManager$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/adas/IntelligenceDrivingManager$1;-><init>(Lcom/hozonauto/adas/IntelligenceDrivingManager;)V

    invoke-static {v0}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->init(Lcom/hozonauto/adas/AdasToSysUIDispatcher$ISystemUIConnectListener;)V

    return-void
.end method

.method public static synthetic lambda$IJ_zDFhrya117GtNXfqThfonUzs(Lcom/hozonauto/adas/IntelligenceDrivingManager;)V
    .locals 0

    invoke-direct {p0}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->recoverCurWarning()V

    return-void
.end method

.method private operationAccDistance(I)V
    .locals 1

    .line 322
    new-instance v0, Lcom/hozonauto/adas/AlarmBean;

    invoke-direct {v0}, Lcom/hozonauto/adas/AlarmBean;-><init>()V

    .line 323
    iput p1, v0, Lcom/hozonauto/adas/AlarmBean;->instructValue:I

    const/16 p1, 0x9

    .line 324
    iput p1, v0, Lcom/hozonauto/adas/AlarmBean;->buttonType:I

    .line 325
    invoke-static {}, Lcom/hozonauto/adas/AdasViewManager;->getInstance()Lcom/hozonauto/adas/AdasViewManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/adas/AdasViewManager;->isLauncherFullScreen()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 326
    new-instance p1, Lcom/hozonauto/adas/IntelligenceDrivingManager$3;

    invoke-direct {p1, p0, v0}, Lcom/hozonauto/adas/IntelligenceDrivingManager$3;-><init>(Lcom/hozonauto/adas/IntelligenceDrivingManager;Lcom/hozonauto/adas/AlarmBean;)V

    invoke-static {p1}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 333
    :cond_0
    iget-object p1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    invoke-virtual {p1, v0}, Lcom/hozonauto/adas/DrivingStatusHelper;->notifyDrivingStatus(Lcom/hozonauto/adas/AlarmBean;)V

    :goto_0
    return-void
.end method

.method private operationSpeed(III)V
    .locals 1

    .line 308
    invoke-direct {p0, p2}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->getErrorBean(I)Lcom/hozonauto/adas/MultiAlarmBean;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 309
    iget-object v0, p2, Lcom/hozonauto/adas/MultiAlarmBean;->remind:Lcom/hozonauto/adas/AlarmBean;

    if-eqz v0, :cond_0

    .line 310
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/hozonauto/adas/AlarmBean;->speed:Ljava/lang/String;

    .line 311
    iget-object p1, p2, Lcom/hozonauto/adas/MultiAlarmBean;->remind:Lcom/hozonauto/adas/AlarmBean;

    iput p3, p1, Lcom/hozonauto/adas/AlarmBean;->buttonType:I

    .line 312
    iget-object p2, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    invoke-virtual {p2, p1}, Lcom/hozonauto/adas/DrivingStatusHelper;->notifyDrivingStatus(Lcom/hozonauto/adas/AlarmBean;)V

    :cond_0
    return-void
.end method

.method private receiveSignal(Landroid/car/hardware/CarPropertyValue;)V
    .locals 11
    # ego_probe_begin
    :ego_probe_manager121_start
    invoke-static {p1}, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->manager121(Landroid/car/hardware/CarPropertyValue;)V
    :ego_probe_manager121_end
    .catch Ljava/lang/Throwable; {:ego_probe_manager121_start .. :ego_probe_manager121_end} :ego_probe_manager121_caught
    goto :ego_probe_manager121_done
    :ego_probe_manager121_caught
    goto :ego_probe_manager121_done
    :ego_probe_manager121_done
    # ego_probe_end

    if-nez p1, :cond_0

    return-void

    .line 475
    :cond_0
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v0

    const/16 v1, 0xe

    const/4 v2, 0x1

    const/4 v3, 0x5

    const/4 v4, 0x4

    const/16 v5, 0x3e9

    const/16 v6, 0xc

    const/16 v7, 0x3ee

    const/16 v8, 0x2711

    const/4 v9, 0x2

    const-string v10, "Intelli_Manager"

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v1, "operationInfo = 641730592"

    .line 542
    invoke-static {v10, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 544
    iget-object v1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mTrackingTaskHelper:Lcom/hozonauto/adas/AdasTrackingTaskHelper;

    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getAreaId()I

    move-result p1

    invoke-virtual {v1, v0, p1}, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->addTracingTask(II)V

    goto/16 :goto_0

    :sswitch_1
    const-string v0, "HZ_TSR_TURN_LIGHT_COLOR"

    .line 519
    invoke-static {v10, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 520
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getAreaId()I

    move-result v0

    if-ne v0, v2, :cond_1

    .line 522
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    .line 523
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 522
    invoke-virtual {v0, v7, v9, p1, v6}, Lcom/hozonauto/adas/DrivingStatusHelper;->operationDoubleIntValue(IIII)V

    goto/16 :goto_0

    .line 524
    :cond_1
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getAreaId()I

    move-result v0

    if-ne v0, v4, :cond_5

    .line 526
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    const/4 v1, 0x3

    .line 527
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 526
    invoke-virtual {v0, v7, v1, p1, v6}, Lcom/hozonauto/adas/DrivingStatusHelper;->operationDoubleIntValue(IIII)V

    goto/16 :goto_0

    .line 600
    :sswitch_2
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 601
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HZ_SELF_CALIBRATION_PROGRESS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 602
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    invoke-static {p1}, Lcom/hozonauto/adas/IntelliUtils;->getSelfCalibrationProgress(I)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/hozonauto/adas/DrivingStatusHelper;->updateNnpSelfCalibration(I)V

    goto/16 :goto_0

    .line 614
    :sswitch_3
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 615
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HZ_ADCS_E2E_STATUS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_5

    .line 617
    invoke-static {}, Lcom/hozonauto/adas/adasfault/AdasSysFaultUtils;->isAdasSystemFaultExit()Z

    move-result p1

    if-nez p1, :cond_5

    .line 618
    invoke-static {}, Lcom/hozonauto/adas/adasfault/AdasSysFaultUtils;->isFLCMsgStatusInvalid()Z

    move-result p1

    if-nez p1, :cond_5

    .line 619
    invoke-static {}, Lcom/hozonauto/commonbase/utils/NotificationUtils;->getInstance()Lcom/hozonauto/commonbase/utils/NotificationUtils;

    move-result-object p1

    invoke-virtual {p1, v8}, Lcom/hozonauto/commonbase/utils/NotificationUtils;->cancelNotification(I)V

    goto/16 :goto_0

    .line 605
    :sswitch_4
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 606
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HZ_CDCS_FLC_MESSAGE_STATUS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_5

    .line 608
    invoke-static {}, Lcom/hozonauto/adas/adasfault/AdasSysFaultUtils;->isAdasSystemFaultExit()Z

    move-result p1

    if-nez p1, :cond_5

    .line 609
    invoke-static {}, Lcom/hozonauto/adas/adasfault/AdasSysFaultUtils;->isE2EStatusInvalid()Z

    move-result p1

    if-nez p1, :cond_5

    .line 610
    invoke-static {}, Lcom/hozonauto/commonbase/utils/NotificationUtils;->getInstance()Lcom/hozonauto/commonbase/utils/NotificationUtils;

    move-result-object p1

    invoke-virtual {p1, v8}, Lcom/hozonauto/commonbase/utils/NotificationUtils;->cancelNotification(I)V

    goto/16 :goto_0

    .line 583
    :sswitch_5
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 584
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HZ_SYSTEM_FAULT_STATUS: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 585
    iget-object v1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v1, p1}, Lcom/hozonauto/adas/DrivingStatusHelper;->updateAdasFault(I)V

    .line 586
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isFlcE2EEnable()Z

    move-result p1

    if-eqz p1, :cond_2

    if-eq v0, v9, :cond_5

    .line 588
    invoke-static {}, Lcom/hozonauto/adas/adasfault/AdasSysFaultUtils;->isFLCMsgStatusInvalid()Z

    move-result p1

    if-nez p1, :cond_5

    .line 589
    invoke-static {}, Lcom/hozonauto/adas/adasfault/AdasSysFaultUtils;->isE2EStatusInvalid()Z

    move-result p1

    if-nez p1, :cond_5

    .line 590
    invoke-static {}, Lcom/hozonauto/commonbase/utils/NotificationUtils;->getInstance()Lcom/hozonauto/commonbase/utils/NotificationUtils;

    move-result-object p1

    invoke-virtual {p1, v8}, Lcom/hozonauto/commonbase/utils/NotificationUtils;->cancelNotification(I)V

    goto/16 :goto_0

    :cond_2
    if-eq v0, v9, :cond_5

    .line 594
    invoke-static {}, Lcom/hozonauto/commonbase/utils/NotificationUtils;->getInstance()Lcom/hozonauto/commonbase/utils/NotificationUtils;

    move-result-object p1

    invoke-virtual {p1, v8}, Lcom/hozonauto/commonbase/utils/NotificationUtils;->cancelNotification(I)V

    goto/16 :goto_0

    .line 532
    :sswitch_6
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 533
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "pilotState = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 534
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    invoke-virtual {v0, p1}, Lcom/hozonauto/adas/DrivingStatusHelper;->updatePilotState(I)V

    goto/16 :goto_0

    .line 537
    :sswitch_7
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 538
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "nnpState = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 539
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    invoke-virtual {v0, p1}, Lcom/hozonauto/adas/DrivingStatusHelper;->updateNnpState(I)V

    goto/16 :goto_0

    .line 566
    :sswitch_8
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/DrivingStatusHelper;->getAccState()I

    move-result v0

    if-eq v0, v9, :cond_3

    const-string p1, "Acc is not open,do not show Acc Distance"

    .line 567
    invoke-static {v10, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 570
    :cond_3
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 571
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ACC\u65f6\u8ddd, distance : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-ltz p1, :cond_5

    if-gt p1, v3, :cond_5

    .line 574
    iput p1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->defaultAccDistance:I

    .line 575
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "defaultAccDistance1 =  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->defaultAccDistance:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \uff0cdistance = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_5

    .line 577
    invoke-direct {p0, p1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->operationAccDistance(I)V

    goto/16 :goto_0

    .line 492
    :sswitch_9
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 493
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ACC \u8bbe\u5b9a\u901f\u5ea6 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 494
    invoke-direct {p0, p1, v5, v4}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->operationSpeed(III)V

    .line 496
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 497
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/DrivingStatusHelper;->getAccState()I

    move-result v0

    if-eq v0, v9, :cond_4

    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    .line 498
    invoke-virtual {v0}, Lcom/hozonauto/adas/DrivingStatusHelper;->getPilotState()I

    move-result v0

    if-eq v0, v9, :cond_4

    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    .line 499
    invoke-virtual {v0}, Lcom/hozonauto/adas/DrivingStatusHelper;->getNNPStatus()I

    move-result v0

    if-ne v0, v9, :cond_5

    .line 500
    :cond_4
    invoke-direct {p0, p1, v5, v1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->operationSpeed(III)V

    goto/16 :goto_0

    .line 484
    :sswitch_a
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 485
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    invoke-virtual {v0, p1}, Lcom/hozonauto/adas/DrivingStatusHelper;->updateAccState(I)V

    .line 487
    iget-object p1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->getAccSetSpeed()I

    move-result p1

    invoke-direct {p0, p1, v5, v4}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->operationSpeed(III)V

    goto/16 :goto_0

    .line 514
    :sswitch_b
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    .line 515
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 514
    invoke-virtual {v0, v7, v2, p1, v6}, Lcom/hozonauto/adas/DrivingStatusHelper;->operationDoubleIntValue(IIII)V

    goto/16 :goto_0

    .line 507
    :sswitch_c
    iget-object v1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    const/16 v2, 0x3ec

    .line 508
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 507
    invoke-virtual {v1, v2, v4, v3}, Lcom/hozonauto/adas/DrivingStatusHelper;->operationIntValue(III)V

    .line 510
    iget-object v1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mTrackingTaskHelper:Lcom/hozonauto/adas/AdasTrackingTaskHelper;

    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v1, v0, p1}, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->addTracingTask(II)V

    goto :goto_0

    .line 553
    :sswitch_d
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 554
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CCS \u5de1\u822a\u76ee\u6807\u901f\u5ea6 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x7

    const/16 v2, 0xfa1

    .line 555
    invoke-direct {p0, p1, v2, v0}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->operationSpeed(III)V

    .line 557
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 558
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/DrivingStatusHelper;->getCCSState()I

    move-result v0

    if-ne v0, v9, :cond_5

    .line 559
    invoke-direct {p0, p1, v2, v1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->operationSpeed(III)V

    goto :goto_0

    .line 547
    :sswitch_e
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 548
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ccState = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 549
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    invoke-virtual {v0, p1}, Lcom/hozonauto/adas/DrivingStatusHelper;->updateCcState(I)V

    goto :goto_0

    .line 478
    :sswitch_f
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->operationInfo(I)V

    .line 480
    iget-object v1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mTrackingTaskHelper:Lcom/hozonauto/adas/AdasTrackingTaskHelper;

    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v1, v0, p1}, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->addTracingTask(II)V

    :cond_5
    :goto_0
    return-void

    :sswitch_data_0
    .sparse-switch
        0x21400582 -> :sswitch_f
        0x21400695 -> :sswitch_e
        0x21400696 -> :sswitch_d
        0x21400815 -> :sswitch_c
        0x21400816 -> :sswitch_b
        0x21400830 -> :sswitch_a
        0x21400836 -> :sswitch_9
        0x21400839 -> :sswitch_8
        0x21400844 -> :sswitch_7
        0x214008f4 -> :sswitch_6
        0x214009c9 -> :sswitch_5
        0x214009ef -> :sswitch_4
        0x214009f0 -> :sswitch_3
        0x21400c7b -> :sswitch_2
        0x26400817 -> :sswitch_1
        0x26400820 -> :sswitch_0
    .end sparse-switch
.end method

.method private recoverCurWarning()V
    .locals 4

    .line 293
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v0

    const/4 v1, -0x1

    const v2, 0x21400582

    invoke-virtual {v0, v2, v1}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getIntProperty(II)I

    move-result v0

    .line 294
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "warningValue = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Intelli_Manager"

    invoke-static {v3, v2}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-le v0, v1, :cond_0

    .line 296
    invoke-virtual {p0, v0}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->operationInfo(I)V

    :cond_0
    return-void
.end method

.method private restoreSpeedStorage()V
    .locals 5

    .line 269
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getCarPropertyManager()Landroid/car/hardware/property/CarPropertyManager;

    move-result-object v0

    if-eqz v0, :cond_2

    const v1, 0x21400836

    const/4 v2, 0x0

    .line 271
    invoke-virtual {v0, v1, v2}, Landroid/car/hardware/property/CarPropertyManager;->getProperty(II)Landroid/car/hardware/CarPropertyValue;

    move-result-object v1

    const-string v3, "Intelli_Manager"

    if-eqz v1, :cond_0

    .line 273
    invoke-virtual {v1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 274
    iget-object v4, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {v4, v1}, Lcom/hozonauto/adas/IntelliValueStorage;->setAccSetSpeed(I)V

    goto :goto_0

    :cond_0
    const-string v1, "restoreSpeedStorage accValue == null"

    .line 276
    invoke-static {v3, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    const v1, 0x21400696

    .line 278
    invoke-virtual {v0, v1, v2}, Landroid/car/hardware/property/CarPropertyManager;->getProperty(II)Landroid/car/hardware/CarPropertyValue;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 280
    invoke-virtual {v0}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 281
    iget-object v1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {v1, v0}, Lcom/hozonauto/adas/IntelliValueStorage;->setCcsSpeed(I)V

    goto :goto_1

    :cond_1
    const-string v0, "restoreSpeedStorage ccsValue == null"

    .line 283
    invoke-static {v3, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 285
    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "restoreSpeedStorage accSpeed:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {v1}, Lcom/hozonauto/adas/IntelliValueStorage;->getAccSetSpeed()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " ,ccsSpeed:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {v1}, Lcom/hozonauto/adas/IntelliValueStorage;->getCcsSpeed()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method private sendCarProperty(III)V
    .locals 1

    .line 386
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object p2

    invoke-virtual {p2}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getCarPropertyManager()Landroid/car/hardware/property/CarPropertyManager;

    move-result-object p2

    if-eqz p2, :cond_0

    const/4 v0, 0x0

    .line 388
    invoke-virtual {p2, p1, v0, p3}, Landroid/car/hardware/property/CarPropertyManager;->setIntProperty(III)V

    :cond_0
    return-void
.end method

.method private unInitSplit()V
    .locals 1

    .line 151
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isMapFullScreenEnable()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->managerStopped()V

    return-void

    .line 154
    :cond_0
    invoke-static {p0}, Lcom/hozonauto/commonbase/split/SplitUtil;->removeSrCarStateListener(Lcom/hozonauto/commonbase/split/SplitUtil$ISRCarCardListener;)V

    .line 155
    invoke-static {}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->unInit()V

    return-void
.end method


# virtual methods
.method public declared-synchronized addNaviAlarmListener(Lcom/hozonauto/adas/INavAlarmListener;)V
    .locals 1

    monitor-enter p0

    .line 226
    :try_start_0
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    invoke-virtual {v0, p1}, Lcom/hozonauto/adas/DrivingStatusHelper;->addNaviAlarmListener(Lcom/hozonauto/adas/INavAlarmListener;)V

    .line 227
    invoke-direct {p0}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->callBackStorageData()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 228
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public getAlarmJson()Ljava/lang/String;
    .locals 1

    .line 177
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp41()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 179
    :cond_0
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp36()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "navi_alarm_info_ep36.json"

    return-object v0

    :cond_1
    const-string v0, "navi_alarm_info_ep32.json"

    return-object v0

    :cond_2
    :goto_0
    const-string v0, "navi_alarm_info.json"

    return-object v0
.end method

.method public getNNPStatus()I
    .locals 1

    .line 641
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/DrivingStatusHelper;->getNNPStatus()I

    move-result v0

    return v0
.end method

.method public init()V
    .locals 2

    .line 118
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mCarServiceListener:Lcom/hozonauto/libs/carmanager/CarServiceListener;

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->addListener(Lcom/hozonauto/libs/carmanager/CarServiceListener;)Z

    .line 119
    new-instance v0, Lcom/hozonauto/adas/-$$Lambda$IntelligenceDrivingManager$5VRYfyh4wH81TrTI1riVKfyTFLo;

    invoke-direct {v0, p0}, Lcom/hozonauto/adas/-$$Lambda$IntelligenceDrivingManager$5VRYfyh4wH81TrTI1riVKfyTFLo;-><init>(Lcom/hozonauto/adas/IntelligenceDrivingManager;)V

    invoke-static {v0}, Lcom/hozonauto/commonbase/task/TaskProxy;->execute(Ljava/lang/Runnable;)V

    .line 124
    invoke-static {}, Lcom/hozonauto/maplibs/navi/NavServiceManager;->get()Lcom/hozonauto/maplibs/navi/NavServiceManager;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mNavServiceListener:Lcom/hozonauto/maplibs/navi/NavServiceManager$ConnectListener;

    invoke-virtual {v0, v1}, Lcom/hozonauto/maplibs/navi/NavServiceManager;->addConnectListener(Lcom/hozonauto/maplibs/navi/NavServiceManager$ConnectListener;)V

    .line 125
    invoke-direct {p0}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->initSplit()V

    return-void
.end method

.method public synthetic lambda$init$0$IntelligenceDrivingManager()V
    .locals 2

    .line 120
    invoke-virtual {p0}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->getAlarmJson()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/utils/XNGsonUtils;->getJson(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 121
    const-class v1, Lcom/hozonauto/adas/MultiAlarmBean;

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/utils/XNGsonUtils;->fromJsonArray(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mAlarmList:Ljava/util/List;

    .line 122
    invoke-direct {p0}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->recoverCurWarning()V

    return-void
.end method

.method public mapFullScreenOperation(Z)V
    .locals 2

    .line 80
    invoke-static {p1}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setAdasIconVisible(Z)V

    if-eqz p1, :cond_2

    .line 82
    iget-object p1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    if-eqz p1, :cond_0

    .line 83
    invoke-virtual {p1}, Lcom/hozonauto/adas/DrivingStatusHelper;->callBackAllIconsStates()V

    .line 85
    :cond_0
    invoke-direct {p0}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->restoreSpeedStorage()V

    .line 86
    iget-object p1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->getAccSetSpeed()I

    move-result p1

    const/16 v0, 0x3e9

    const/4 v1, 0x4

    invoke-direct {p0, p1, v0, v1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->operationSpeed(III)V

    .line 88
    iget-object p1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->getCcsSpeed()I

    move-result p1

    const/16 v0, 0xfa1

    const/4 v1, 0x7

    invoke-direct {p0, p1, v0, v1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->operationSpeed(III)V

    .line 91
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getCarPropertyManager()Landroid/car/hardware/property/CarPropertyManager;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    :cond_1
    const v0, 0x214009c9

    const/4 v1, 0x0

    .line 95
    invoke-virtual {p1, v0, v1}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result p1

    .line 96
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    if-eqz v0, :cond_2

    .line 97
    invoke-virtual {v0, p1}, Lcom/hozonauto/adas/DrivingStatusHelper;->updateAdasFault(I)V

    :cond_2
    return-void
.end method

.method public onSRCarCardShow(Z)V
    .locals 1

    .line 68
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isMapFullScreenEnable()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    xor-int/lit8 p1, p1, 0x1

    .line 71
    invoke-virtual {p0, p1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mapFullScreenOperation(Z)V

    return-void
.end method

.method public operationInfo(I)V
    .locals 5

    .line 187
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "operationInfo = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Intelli_Manager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    and-int/lit16 v0, p1, 0xff

    const/16 v2, 0xff

    if-ne v0, v2, :cond_0

    .line 192
    invoke-direct {p0}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->hideView()V

    return-void

    .line 195
    :cond_0
    invoke-direct {p0, p1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->getErrorBean(I)Lcom/hozonauto/adas/MultiAlarmBean;

    move-result-object v0

    if-nez v0, :cond_1

    .line 197
    invoke-direct {p0}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->hideView()V

    return-void

    .line 200
    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Navi operation alarm value = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 201
    iget-object p1, v0, Lcom/hozonauto/adas/MultiAlarmBean;->alarm:Lcom/hozonauto/adas/AlarmBean;

    if-eqz p1, :cond_2

    .line 202
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    invoke-virtual {v0, p1}, Lcom/hozonauto/adas/DrivingStatusHelper;->notifyDrivingStatus(Lcom/hozonauto/adas/AlarmBean;)V

    goto :goto_0

    .line 204
    :cond_2
    iget-object p1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    invoke-virtual {p1, v2}, Lcom/hozonauto/adas/DrivingStatusHelper;->cancelNotify(I)V

    :goto_0
    return-void
.end method

.method public declared-synchronized removeNaviAlarmListener(Lcom/hozonauto/adas/INavAlarmListener;)V
    .locals 1

    monitor-enter p0

    .line 231
    :try_start_0
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    invoke-virtual {v0, p1}, Lcom/hozonauto/adas/DrivingStatusHelper;->removeNavAlarmListener(Lcom/hozonauto/adas/INavAlarmListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 232
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setLaneChange(Z)V
    .locals 2

    .line 378
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setLaneChange isYes = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Intelli_Manager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x2

    :goto_0
    const v0, 0x2140180e

    const/4 v1, 0x0

    .line 379
    invoke-direct {p0, v0, v1, p1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->sendCarProperty(III)V

    return-void
.end method

.method public setNnpSwitchState(Z)V
    .locals 2

    .line 367
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setNnpSwitchState isYes = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Intelli_Manager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const v0, 0x21400845

    const/4 v1, 0x0

    .line 368
    invoke-direct {p0, v0, v1, p1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->sendCarProperty(III)V

    return-void
.end method

.method public setSpeedLimitConfirmation(Z)V
    .locals 2

    .line 354
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setSpeedLimitConfirmation isYes = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Intelli_Manager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x2

    :goto_0
    const v0, 0x214008df

    const/4 v1, 0x0

    .line 355
    invoke-direct {p0, v0, v1, p1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->sendCarProperty(III)V

    .line 358
    iget-object p1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mTrackingTaskHelper:Lcom/hozonauto/adas/AdasTrackingTaskHelper;

    invoke-virtual {p1}, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->accTSRSpdLimitSet()V

    return-void
.end method

.method public setTollStatMatchConfirmation(Z)V
    .locals 2

    .line 343
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setTollStatMatchConfirmation isYes = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Intelli_Manager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const v0, 0x21401808

    const/4 v1, 0x0

    .line 344
    invoke-direct {p0, v0, v1, p1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->sendCarProperty(III)V

    return-void
.end method

.method public unInit()V
    .locals 2

    .line 646
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mCarServiceListener:Lcom/hozonauto/libs/carmanager/CarServiceListener;

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->removeListener(Lcom/hozonauto/libs/carmanager/CarServiceListener;)Z

    .line 647
    invoke-static {}, Lcom/hozonauto/maplibs/navi/NavServiceManager;->get()Lcom/hozonauto/maplibs/navi/NavServiceManager;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mNavServiceListener:Lcom/hozonauto/maplibs/navi/NavServiceManager$ConnectListener;

    invoke-virtual {v0, v1}, Lcom/hozonauto/maplibs/navi/NavServiceManager;->removeConnectListener(Lcom/hozonauto/maplibs/navi/NavServiceManager$ConnectListener;)V

    .line 648
    invoke-direct {p0}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->unInitSplit()V

    return-void
.end method
