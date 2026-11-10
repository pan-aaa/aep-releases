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
    .registers 3

    .line 111
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x1f4

    .line 60
    iput-wide v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->SPEED_INTERVAL:J

    const-wide/16 v0, 0x0

    .line 61
    iput-wide v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mLastSpeedTime:J

    .line 159
    new-instance v0, Lcom/hozonauto/adas/IntelligenceDrivingManager$2;

    invoke-direct {v0, p0}, Lcom/hozonauto/adas/IntelligenceDrivingManager$2;-><init>(Lcom/hozonauto/adas/IntelligenceDrivingManager;)V

    iput-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mNavServiceListener:Lcom/hozonauto/maplibs/navi/NavServiceManager$ConnectListener;

    .line 394
    new-instance v0, Lcom/hozonauto/adas/IntelligenceDrivingManager$4;

    invoke-direct {v0, p0}, Lcom/hozonauto/adas/IntelligenceDrivingManager$4;-><init>(Lcom/hozonauto/adas/IntelligenceDrivingManager;)V

    iput-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mCarServiceListener:Lcom/hozonauto/libs/carmanager/CarServiceListener;

    .line 628
    new-instance v0, Lcom/hozonauto/adas/IntelligenceDrivingManager$5;

    invoke-direct {v0, p0}, Lcom/hozonauto/adas/IntelligenceDrivingManager$5;-><init>(Lcom/hozonauto/adas/IntelligenceDrivingManager;)V

    iput-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mTbtInfoListener:Lcom/hozonauto/maplibs/navi/listener/ITbtInfoListener;

    .line 112
    new-instance v0, Lcom/hozonauto/adas/DrivingStatusHelper;

    invoke-direct {v0}, Lcom/hozonauto/adas/DrivingStatusHelper;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    .line 113
    invoke-static {}, Lcom/hozonauto/adas/IntelliUtils;->getPropIdList()Ljava/util/HashMap;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mPropIdMap:Ljava/util/HashMap;

    .line 114
    new-instance v0, Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-direct {v0}, Lcom/hozonauto/adas/IntelliValueStorage;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    .line 115
    new-instance v1, Lcom/hozonauto/adas/AdasTrackingTaskHelper;

    invoke-direct {v1, v0}, Lcom/hozonauto/adas/AdasTrackingTaskHelper;-><init>(Lcom/hozonauto/adas/IntelliValueStorage;)V

    iput-object v1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mTrackingTaskHelper:Lcom/hozonauto/adas/AdasTrackingTaskHelper;

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/adas/IntelligenceDrivingManager$1;)V
    .registers 2

    .line 48
    invoke-direct {p0}, Lcom/hozonauto/adas/IntelligenceDrivingManager;-><init>()V

    return-void
.end method

.method static synthetic access$1000(Lcom/hozonauto/adas/IntelligenceDrivingManager;)Lcom/hozonauto/adas/DrivingStatusHelper;
    .registers 1

    .line 48
    iget-object p0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/hozonauto/adas/IntelligenceDrivingManager;III)V
    .registers 4

    .line 48
    invoke-direct {p0, p1, p2, p3}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->operationSpeed(III)V

    return-void
.end method

.method static synthetic access$200(Lcom/hozonauto/adas/IntelligenceDrivingManager;)Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;
    .registers 1

    .line 48
    iget-object p0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mNavInfoServiceManager:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;

    return-object p0
.end method

.method static synthetic access$202(Lcom/hozonauto/adas/IntelligenceDrivingManager;Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;)Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;
    .registers 2

    .line 48
    iput-object p1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mNavInfoServiceManager:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;

    return-object p1
.end method

.method static synthetic access$300(Lcom/hozonauto/adas/IntelligenceDrivingManager;)Lcom/hozonauto/maplibs/navi/listener/ITbtInfoListener;
    .registers 1

    .line 48
    iget-object p0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mTbtInfoListener:Lcom/hozonauto/maplibs/navi/listener/ITbtInfoListener;

    return-object p0
.end method

.method static synthetic access$400(Lcom/hozonauto/adas/IntelligenceDrivingManager;)Ljava/util/HashMap;
    .registers 1

    .line 48
    iget-object p0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mPropIdMap:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic access$500(Lcom/hozonauto/adas/IntelligenceDrivingManager;)Lcom/hozonauto/adas/IntelliValueStorage;
    .registers 1

    .line 48
    iget-object p0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    return-object p0
.end method

.method static synthetic access$600(Lcom/hozonauto/adas/IntelligenceDrivingManager;)J
    .registers 3

    .line 48
    iget-wide v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mLastSpeedTime:J

    return-wide v0
.end method

.method static synthetic access$602(Lcom/hozonauto/adas/IntelligenceDrivingManager;J)J
    .registers 3

    .line 48
    iput-wide p1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mLastSpeedTime:J

    return-wide p1
.end method

.method static synthetic access$700(Lcom/hozonauto/adas/IntelligenceDrivingManager;)J
    .registers 3

    .line 48
    iget-wide v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->SPEED_INTERVAL:J

    return-wide v0
.end method

.method static synthetic access$800(Lcom/hozonauto/adas/IntelligenceDrivingManager;)Ljava/util/concurrent/ExecutorService;
    .registers 1

    .line 48
    iget-object p0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mFrameThreadExecutor:Ljava/util/concurrent/ExecutorService;

    return-object p0
.end method

.method static synthetic access$802(Lcom/hozonauto/adas/IntelligenceDrivingManager;Ljava/util/concurrent/ExecutorService;)Ljava/util/concurrent/ExecutorService;
    .registers 2

    .line 48
    iput-object p1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mFrameThreadExecutor:Ljava/util/concurrent/ExecutorService;

    return-object p1
.end method

.method static synthetic access$900(Lcom/hozonauto/adas/IntelligenceDrivingManager;Landroid/car/hardware/CarPropertyValue;)V
    .registers 2

    .line 48
    invoke-direct {p0, p1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->receiveSignal(Landroid/car/hardware/CarPropertyValue;)V

    return-void
.end method

.method private callBackStorageData()V
    .registers 6

    .line 240
    invoke-direct {p0}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->restoreSpeedStorage()V

    .line 241
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->getAccSetSpeed()I

    move-result v0

    const/16 v1, 0x3e9

    const/4 v2, 0x4

    invoke-direct {p0, v0, v1, v2}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->operationSpeed(III)V

    .line 243
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {v0}, Lcom/hozonauto/adas/IntelliValueStorage;->getCcsSpeed()I

    move-result v0

    const/16 v1, 0xfa1

    const/4 v2, 0x7

    invoke-direct {p0, v0, v1, v2}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->operationSpeed(III)V

    .line 245
    invoke-static {}, Lcom/hozonauto/adas/AdasViewManager;->getInstance()Lcom/hozonauto/adas/AdasViewManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/adas/AdasViewManager;->isNaviStatus()Z

    move-result v0

    const/4 v1, 0x5

    if-nez v0, :cond_33

    .line 246
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    iget v0, v0, Lcom/hozonauto/adas/IntelliValueStorage;->mTsrLimitSpeed:I

    invoke-static {v0}, Lcom/hozonauto/adas/IntelliUtils;->getTsrLimitSpeed(I)I

    move-result v0

    const/16 v2, 0x3eb

    invoke-direct {p0, v0, v2, v1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->operationSpeed(III)V

    .line 251
    :cond_33
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    const/16 v2, 0x3ec

    iget-object v3, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    .line 252
    invoke-virtual {v3}, Lcom/hozonauto/adas/IntelliValueStorage;->getTsrForbidSign()I

    move-result v3

    .line 251
    invoke-virtual {v0, v2, v3, v1}, Lcom/hozonauto/adas/DrivingStatusHelper;->operationIntValue(III)V

    .line 254
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    const/4 v2, 0x1

    iget-object v3, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    .line 255
    invoke-virtual {v3}, Lcom/hozonauto/adas/IntelliValueStorage;->getTsrStraightLight()I

    move-result v3

    const/16 v4, 0x3ee

    .line 254
    invoke-virtual {v0, v4, v2, v3, v1}, Lcom/hozonauto/adas/DrivingStatusHelper;->operationDoubleIntValue(IIII)V

    .line 257
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    const/4 v2, 0x2

    iget-object v3, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    .line 258
    invoke-virtual {v3}, Lcom/hozonauto/adas/IntelliValueStorage;->getTsrLeftLight()I

    move-result v3

    .line 257
    invoke-virtual {v0, v4, v2, v3, v1}, Lcom/hozonauto/adas/DrivingStatusHelper;->operationDoubleIntValue(IIII)V

    .line 259
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    const/4 v2, 0x3

    iget-object v3, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    .line 260
    invoke-virtual {v3}, Lcom/hozonauto/adas/IntelliValueStorage;->getTsrRightLight()I

    move-result v3

    .line 259
    invoke-virtual {v0, v4, v2, v3, v1}, Lcom/hozonauto/adas/DrivingStatusHelper;->operationDoubleIntValue(IIII)V

    .line 262
    new-instance v0, Lcom/hozonauto/adas/-$$Lambda$IntelligenceDrivingManager$IJ_zDFhrya117GtNXfqThfonUzs;

    invoke-direct {v0, p0}, Lcom/hozonauto/adas/-$$Lambda$IntelligenceDrivingManager$IJ_zDFhrya117GtNXfqThfonUzs;-><init>(Lcom/hozonauto/adas/IntelligenceDrivingManager;)V

    invoke-static {v0}, Lcom/hozonauto/commonbase/task/TaskProxy;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private getErrorBean(I)Lcom/hozonauto/adas/MultiAlarmBean;
    .registers 5

    .line 215
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mAlarmList:Ljava/util/List;

    if-eqz v0, :cond_1d

    .line 216
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/adas/MultiAlarmBean;

    .line 217
    iget-object v2, v1, Lcom/hozonauto/adas/MultiAlarmBean;->id:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ne v2, p1, :cond_8

    return-object v1

    :cond_1d
    const/4 p1, 0x0

    return-object p1
.end method

.method public static getInstance()Lcom/hozonauto/adas/IntelligenceDrivingManager;
    .registers 1

    .line 108
    invoke-static {}, Lcom/hozonauto/adas/IntelligenceDrivingManager$IntelligenceDrivingHolder;->access$100()Lcom/hozonauto/adas/IntelligenceDrivingManager;

    move-result-object v0

    return-object v0
.end method

.method private hideView()V
    .registers 3

    .line 210
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Lcom/hozonauto/adas/DrivingStatusHelper;->cancelNotify(I)V

    return-void
.end method

.method private initSplit()V
    .registers 2

    .line 134
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isMapFullScreenEnable()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 137
    :cond_7
    invoke-static {p0}, Lcom/hozonauto/commonbase/split/SplitUtil;->addSrCarStateListener(Lcom/hozonauto/commonbase/split/SplitUtil$ISRCarCardListener;)V

    .line 138
    new-instance v0, Lcom/hozonauto/adas/IntelligenceDrivingManager$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/adas/IntelligenceDrivingManager$1;-><init>(Lcom/hozonauto/adas/IntelligenceDrivingManager;)V

    invoke-static {v0}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->init(Lcom/hozonauto/adas/AdasToSysUIDispatcher$ISystemUIConnectListener;)V

    return-void
.end method

.method public static synthetic lambda$IJ_zDFhrya117GtNXfqThfonUzs(Lcom/hozonauto/adas/IntelligenceDrivingManager;)V
    .registers 1

    invoke-direct {p0}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->recoverCurWarning()V

    return-void
.end method

.method private operationAccDistance(I)V
    .registers 3

    .line 323
    new-instance v0, Lcom/hozonauto/adas/AlarmBean;

    invoke-direct {v0}, Lcom/hozonauto/adas/AlarmBean;-><init>()V

    .line 324
    iput p1, v0, Lcom/hozonauto/adas/AlarmBean;->instructValue:I

    const/16 p1, 0x9

    .line 325
    iput p1, v0, Lcom/hozonauto/adas/AlarmBean;->buttonType:I

    .line 326
    invoke-static {}, Lcom/hozonauto/adas/AdasViewManager;->getInstance()Lcom/hozonauto/adas/AdasViewManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/adas/AdasViewManager;->isNeedShowAccDistanceWindow()Z

    move-result p1

    if-eqz p1, :cond_1e

    .line 327
    new-instance p1, Lcom/hozonauto/adas/IntelligenceDrivingManager$3;

    invoke-direct {p1, p0, v0}, Lcom/hozonauto/adas/IntelligenceDrivingManager$3;-><init>(Lcom/hozonauto/adas/IntelligenceDrivingManager;Lcom/hozonauto/adas/AlarmBean;)V

    invoke-static {p1}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V

    goto :goto_23

    .line 334
    :cond_1e
    iget-object p1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    invoke-virtual {p1, v0}, Lcom/hozonauto/adas/DrivingStatusHelper;->notifyDrivingStatus(Lcom/hozonauto/adas/AlarmBean;)V

    :goto_23
    return-void
.end method

.method private operationSpeed(III)V
    .registers 5

    .line 309
    invoke-direct {p0, p2}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->getErrorBean(I)Lcom/hozonauto/adas/MultiAlarmBean;

    move-result-object p2

    if-eqz p2, :cond_19

    .line 310
    iget-object v0, p2, Lcom/hozonauto/adas/MultiAlarmBean;->remind:Lcom/hozonauto/adas/AlarmBean;

    if-eqz v0, :cond_19

    .line 311
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/hozonauto/adas/AlarmBean;->speed:Ljava/lang/String;

    .line 312
    iget-object p1, p2, Lcom/hozonauto/adas/MultiAlarmBean;->remind:Lcom/hozonauto/adas/AlarmBean;

    iput p3, p1, Lcom/hozonauto/adas/AlarmBean;->buttonType:I

    .line 313
    iget-object p2, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    invoke-virtual {p2, p1}, Lcom/hozonauto/adas/DrivingStatusHelper;->notifyDrivingStatus(Lcom/hozonauto/adas/AlarmBean;)V

    :cond_19
    return-void
.end method

.method private receiveSignal(Landroid/car/hardware/CarPropertyValue;)V
    .registers 13

    if-nez p1, :cond_3

    return-void

    .line 476
    :cond_3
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

    sparse-switch v0, :sswitch_data_2f0

    goto/16 :goto_2ef

    :sswitch_1c
    const-string v1, "operationInfo = 641730592"

    .line 543
    invoke-static {v10, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 545
    iget-object v1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mTrackingTaskHelper:Lcom/hozonauto/adas/AdasTrackingTaskHelper;

    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getAreaId()I

    move-result p1

    invoke-virtual {v1, v0, p1}, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->addTracingTask(II)V

    goto/16 :goto_2ef

    :sswitch_2c
    const-string v0, "HZ_TSR_TURN_LIGHT_COLOR"

    .line 520
    invoke-static {v10, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 521
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getAreaId()I

    move-result v0

    if-ne v0, v2, :cond_48

    .line 523
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    .line 524
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 523
    invoke-virtual {v0, v7, v9, p1, v6}, Lcom/hozonauto/adas/DrivingStatusHelper;->operationDoubleIntValue(IIII)V

    goto/16 :goto_2ef

    .line 525
    :cond_48
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getAreaId()I

    move-result v0

    if-ne v0, v4, :cond_2ef

    .line 527
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    const/4 v1, 0x3

    .line 528
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 527
    invoke-virtual {v0, v7, v1, p1, v6}, Lcom/hozonauto/adas/DrivingStatusHelper;->operationDoubleIntValue(IIII)V

    goto/16 :goto_2ef

    .line 601
    :sswitch_60
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 602
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HZ_SELF_CALIBRATION_PROGRESS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 603
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    invoke-static {p1}, Lcom/hozonauto/adas/IntelliUtils;->getSelfCalibrationProgress(I)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/hozonauto/adas/DrivingStatusHelper;->updateNnpSelfCalibration(I)V

    goto/16 :goto_2ef

    .line 615
    :sswitch_89
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 616
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HZ_ADCS_E2E_STATUS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_2ef

    .line 618
    invoke-static {}, Lcom/hozonauto/adas/adasfault/AdasSysFaultUtils;->isAdasSystemFaultExit()Z

    move-result p1

    if-nez p1, :cond_2ef

    .line 619
    invoke-static {}, Lcom/hozonauto/adas/adasfault/AdasSysFaultUtils;->isFLCMsgStatusInvalid()Z

    move-result p1

    if-nez p1, :cond_2ef

    .line 620
    invoke-static {}, Lcom/hozonauto/commonbase/utils/NotificationUtils;->getInstance()Lcom/hozonauto/commonbase/utils/NotificationUtils;

    move-result-object p1

    invoke-virtual {p1, v8}, Lcom/hozonauto/commonbase/utils/NotificationUtils;->cancelNotification(I)V

    goto/16 :goto_2ef

    .line 606
    :sswitch_be
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 607
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HZ_CDCS_FLC_MESSAGE_STATUS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_2ef

    .line 609
    invoke-static {}, Lcom/hozonauto/adas/adasfault/AdasSysFaultUtils;->isAdasSystemFaultExit()Z

    move-result p1

    if-nez p1, :cond_2ef

    .line 610
    invoke-static {}, Lcom/hozonauto/adas/adasfault/AdasSysFaultUtils;->isE2EStatusInvalid()Z

    move-result p1

    if-nez p1, :cond_2ef

    .line 611
    invoke-static {}, Lcom/hozonauto/commonbase/utils/NotificationUtils;->getInstance()Lcom/hozonauto/commonbase/utils/NotificationUtils;

    move-result-object p1

    invoke-virtual {p1, v8}, Lcom/hozonauto/commonbase/utils/NotificationUtils;->cancelNotification(I)V

    goto/16 :goto_2ef

    .line 584
    :sswitch_f3
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 585
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HZ_SYSTEM_FAULT_STATUS: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 586
    iget-object v1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v1, p1}, Lcom/hozonauto/adas/DrivingStatusHelper;->updateAdasFault(I)V

    .line 587
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isFlcE2EEnable()Z

    move-result p1

    if-eqz p1, :cond_13d

    if-eq v0, v9, :cond_2ef

    .line 589
    invoke-static {}, Lcom/hozonauto/adas/adasfault/AdasSysFaultUtils;->isFLCMsgStatusInvalid()Z

    move-result p1

    if-nez p1, :cond_2ef

    .line 590
    invoke-static {}, Lcom/hozonauto/adas/adasfault/AdasSysFaultUtils;->isE2EStatusInvalid()Z

    move-result p1

    if-nez p1, :cond_2ef

    .line 591
    invoke-static {}, Lcom/hozonauto/commonbase/utils/NotificationUtils;->getInstance()Lcom/hozonauto/commonbase/utils/NotificationUtils;

    move-result-object p1

    invoke-virtual {p1, v8}, Lcom/hozonauto/commonbase/utils/NotificationUtils;->cancelNotification(I)V

    goto/16 :goto_2ef

    :cond_13d
    if-eq v0, v9, :cond_2ef

    .line 595
    invoke-static {}, Lcom/hozonauto/commonbase/utils/NotificationUtils;->getInstance()Lcom/hozonauto/commonbase/utils/NotificationUtils;

    move-result-object p1

    invoke-virtual {p1, v8}, Lcom/hozonauto/commonbase/utils/NotificationUtils;->cancelNotification(I)V

    goto/16 :goto_2ef

    .line 533
    :sswitch_148
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 534
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "pilotState = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 535
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    invoke-virtual {v0, p1}, Lcom/hozonauto/adas/DrivingStatusHelper;->updatePilotState(I)V

    goto/16 :goto_2ef

    .line 538
    :sswitch_16d
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 539
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "nnpState = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 540
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    invoke-virtual {v0, p1}, Lcom/hozonauto/adas/DrivingStatusHelper;->updateNnpState(I)V

    goto/16 :goto_2ef

    .line 567
    :sswitch_192
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/DrivingStatusHelper;->getAccState()I

    move-result v0

    if-eq v0, v9, :cond_1a0

    const-string p1, "Acc is not open,do not show Acc Distance"

    .line 568
    invoke-static {v10, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 571
    :cond_1a0
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 572
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ACC\u65f6\u8ddd, distance : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-ltz p1, :cond_2ef

    if-gt p1, v3, :cond_2ef

    .line 575
    iput p1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->defaultAccDistance:I

    .line 576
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

    if-eqz p1, :cond_2ef

    .line 578
    invoke-direct {p0, p1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->operationAccDistance(I)V

    goto/16 :goto_2ef

    .line 493
    :sswitch_1e9
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 494
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ACC \u8bbe\u5b9a\u901f\u5ea6 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 495
    invoke-direct {p0, p1, v5, v4}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->operationSpeed(III)V

    .line 497
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    if-eqz v0, :cond_2ef

    .line 498
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/DrivingStatusHelper;->getAccState()I

    move-result v0

    if-eq v0, v9, :cond_228

    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    .line 499
    invoke-virtual {v0}, Lcom/hozonauto/adas/DrivingStatusHelper;->getPilotState()I

    move-result v0

    if-eq v0, v9, :cond_228

    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    .line 500
    invoke-virtual {v0}, Lcom/hozonauto/adas/DrivingStatusHelper;->getNNPStatus()I

    move-result v0

    if-ne v0, v9, :cond_2ef

    .line 501
    :cond_228
    invoke-direct {p0, p1, v5, v1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->operationSpeed(III)V

    goto/16 :goto_2ef

    .line 485
    :sswitch_22d
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 486
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    invoke-virtual {v0, p1}, Lcom/hozonauto/adas/DrivingStatusHelper;->updateAccState(I)V

    .line 488
    iget-object p1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelliValueStorage;->getAccSetSpeed()I

    move-result p1

    invoke-direct {p0, p1, v5, v4}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->operationSpeed(III)V

    goto/16 :goto_2ef

    .line 515
    :sswitch_247
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    .line 516
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 515
    invoke-virtual {v0, v7, v2, p1, v6}, Lcom/hozonauto/adas/DrivingStatusHelper;->operationDoubleIntValue(IIII)V

    goto/16 :goto_2ef

    .line 508
    :sswitch_258
    iget-object v1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    const/16 v2, 0x3ec

    .line 509
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 508
    invoke-virtual {v1, v2, v4, v3}, Lcom/hozonauto/adas/DrivingStatusHelper;->operationIntValue(III)V

    .line 511
    iget-object v1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mTrackingTaskHelper:Lcom/hozonauto/adas/AdasTrackingTaskHelper;

    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v1, v0, p1}, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->addTracingTask(II)V

    goto :goto_2ef

    .line 554
    :sswitch_279
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 555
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

    .line 556
    invoke-direct {p0, p1, v2, v0}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->operationSpeed(III)V

    .line 558
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    if-eqz v0, :cond_2ef

    .line 559
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/DrivingStatusHelper;->getCCSState()I

    move-result v0

    if-ne v0, v9, :cond_2ef

    .line 560
    invoke-direct {p0, p1, v2, v1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->operationSpeed(III)V

    goto :goto_2ef

    .line 548
    :sswitch_2af
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 549
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ccState = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 550
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    invoke-virtual {v0, p1}, Lcom/hozonauto/adas/DrivingStatusHelper;->updateCcState(I)V

    goto :goto_2ef

    .line 479
    :sswitch_2d3
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->operationInfo(I)V

    .line 481
    iget-object v1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mTrackingTaskHelper:Lcom/hozonauto/adas/AdasTrackingTaskHelper;

    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v1, v0, p1}, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->addTracingTask(II)V

    :cond_2ef
    :goto_2ef
    return-void

    :sswitch_data_2f0
    .sparse-switch
        0x21400582 -> :sswitch_2d3
        0x21400695 -> :sswitch_2af
        0x21400696 -> :sswitch_279
        0x21400815 -> :sswitch_258
        0x21400816 -> :sswitch_247
        0x21400830 -> :sswitch_22d
        0x21400836 -> :sswitch_1e9
        0x21400839 -> :sswitch_192
        0x21400844 -> :sswitch_16d
        0x214008f4 -> :sswitch_148
        0x214009c9 -> :sswitch_f3
        0x214009ef -> :sswitch_be
        0x214009f0 -> :sswitch_89
        0x21400c7b -> :sswitch_60
        0x26400817 -> :sswitch_2c
        0x26400820 -> :sswitch_1c
    .end sparse-switch
.end method

.method private recoverCurWarning()V
    .registers 5

    .line 294
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v0

    const/4 v1, -0x1

    const v2, 0x21400582

    invoke-virtual {v0, v2, v1}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getIntProperty(II)I

    move-result v0

    .line 295
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "warningValue = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Intelli_Manager"

    invoke-static {v3, v2}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-le v0, v1, :cond_27

    .line 297
    invoke-virtual {p0, v0}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->operationInfo(I)V

    :cond_27
    return-void
.end method

.method private restoreSpeedStorage()V
    .registers 6

    .line 270
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getCarPropertyManager()Landroid/car/hardware/property/CarPropertyManager;

    move-result-object v0

    if-eqz v0, :cond_71

    const v1, 0x21400836

    const/4 v2, 0x0

    .line 272
    invoke-virtual {v0, v1, v2}, Landroid/car/hardware/property/CarPropertyManager;->getProperty(II)Landroid/car/hardware/CarPropertyValue;

    move-result-object v1

    const-string v3, "Intelli_Manager"

    if-eqz v1, :cond_26

    .line 274
    invoke-virtual {v1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 275
    iget-object v4, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {v4, v1}, Lcom/hozonauto/adas/IntelliValueStorage;->setAccSetSpeed(I)V

    goto :goto_2b

    :cond_26
    const-string v1, "restoreSpeedStorage accValue == null"

    .line 277
    invoke-static {v3, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    :goto_2b
    const v1, 0x21400696

    .line 279
    invoke-virtual {v0, v1, v2}, Landroid/car/hardware/property/CarPropertyManager;->getProperty(II)Landroid/car/hardware/CarPropertyValue;

    move-result-object v0

    if-eqz v0, :cond_44

    .line 281
    invoke-virtual {v0}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 282
    iget-object v1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mValueStorage:Lcom/hozonauto/adas/IntelliValueStorage;

    invoke-virtual {v1, v0}, Lcom/hozonauto/adas/IntelliValueStorage;->setCcsSpeed(I)V

    goto :goto_49

    :cond_44
    const-string v0, "restoreSpeedStorage ccsValue == null"

    .line 284
    invoke-static {v3, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 286
    :goto_49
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

    :cond_71
    return-void
.end method

.method private sendCarProperty(III)V
    .registers 5

    .line 387
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object p2

    invoke-virtual {p2}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getCarPropertyManager()Landroid/car/hardware/property/CarPropertyManager;

    move-result-object p2

    if-eqz p2, :cond_e

    const/4 v0, 0x0

    .line 389
    invoke-virtual {p2, p1, v0, p3}, Landroid/car/hardware/property/CarPropertyManager;->setIntProperty(III)V

    :cond_e
    return-void
.end method

.method private unInitSplit()V
    .registers 2

    .line 152
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isMapFullScreenEnable()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 155
    :cond_7
    invoke-static {p0}, Lcom/hozonauto/commonbase/split/SplitUtil;->removeSrCarStateListener(Lcom/hozonauto/commonbase/split/SplitUtil$ISRCarCardListener;)V

    .line 156
    invoke-static {}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->unInit()V

    return-void
.end method


# virtual methods
.method public declared-synchronized addNaviAlarmListener(Lcom/hozonauto/adas/INavAlarmListener;)V
    .registers 3

    monitor-enter p0

    .line 227
    :try_start_1
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    invoke-virtual {v0, p1}, Lcom/hozonauto/adas/DrivingStatusHelper;->addNaviAlarmListener(Lcom/hozonauto/adas/INavAlarmListener;)V

    .line 228
    invoke-direct {p0}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->callBackStorageData()V
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_b

    .line 229
    monitor-exit p0

    return-void

    :catchall_b
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public getAlarmJson()Ljava/lang/String;
    .registers 2

    .line 178
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40()Z

    move-result v0

    if-nez v0, :cond_19

    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp41()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_19

    .line 180
    :cond_d
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp36()Z

    move-result v0

    if-eqz v0, :cond_16

    const-string v0, "navi_alarm_info_ep36.json"

    return-object v0

    :cond_16
    const-string v0, "navi_alarm_info_ep32.json"

    return-object v0

    :cond_19
    :goto_19
    const-string v0, "navi_alarm_info.json"

    return-object v0
.end method

.method public getNNPStatus()I
    .registers 2

    .line 642
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/DrivingStatusHelper;->getNNPStatus()I

    move-result v0

    return v0
.end method

.method public init()V
    .registers 3

    .line 119
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mCarServiceListener:Lcom/hozonauto/libs/carmanager/CarServiceListener;

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->addListener(Lcom/hozonauto/libs/carmanager/CarServiceListener;)Z

    .line 120
    new-instance v0, Lcom/hozonauto/adas/-$$Lambda$IntelligenceDrivingManager$5VRYfyh4wH81TrTI1riVKfyTFLo;

    invoke-direct {v0, p0}, Lcom/hozonauto/adas/-$$Lambda$IntelligenceDrivingManager$5VRYfyh4wH81TrTI1riVKfyTFLo;-><init>(Lcom/hozonauto/adas/IntelligenceDrivingManager;)V

    invoke-static {v0}, Lcom/hozonauto/commonbase/task/TaskProxy;->execute(Ljava/lang/Runnable;)V

    .line 125
    invoke-static {}, Lcom/hozonauto/maplibs/navi/NavServiceManager;->get()Lcom/hozonauto/maplibs/navi/NavServiceManager;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mNavServiceListener:Lcom/hozonauto/maplibs/navi/NavServiceManager$ConnectListener;

    invoke-virtual {v0, v1}, Lcom/hozonauto/maplibs/navi/NavServiceManager;->addConnectListener(Lcom/hozonauto/maplibs/navi/NavServiceManager$ConnectListener;)V

    .line 126
    invoke-direct {p0}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->initSplit()V

    return-void
.end method

.method public synthetic lambda$init$0$IntelligenceDrivingManager()V
    .registers 3

    .line 121
    invoke-virtual {p0}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->getAlarmJson()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/utils/XNGsonUtils;->getJson(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 122
    const-class v1, Lcom/hozonauto/adas/MultiAlarmBean;

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/utils/XNGsonUtils;->fromJsonArray(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mAlarmList:Ljava/util/List;

    .line 123
    invoke-direct {p0}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->recoverCurWarning()V

    return-void
.end method

.method public mapFullScreenOperation(Z)V
    .registers 4

    .line 80
    invoke-static {p1}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setAdasIconVisible(Z)V

    if-eqz p1, :cond_41

    .line 82
    iget-object p1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    if-eqz p1, :cond_c

    .line 83
    invoke-virtual {p1}, Lcom/hozonauto/adas/DrivingStatusHelper;->callBackAllIconsStates()V

    .line 85
    :cond_c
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

    if-nez p1, :cond_32

    return-void

    :cond_32
    const v0, 0x214009c9

    const/4 v1, 0x0

    .line 95
    invoke-virtual {p1, v0, v1}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result p1

    .line 96
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    if-eqz v0, :cond_41

    .line 97
    invoke-virtual {v0, p1}, Lcom/hozonauto/adas/DrivingStatusHelper;->updateAdasFault(I)V

    :cond_41
    return-void
.end method

.method public onSRCarCardShow(Z)V
    .registers 3

    .line 68
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isMapFullScreenEnable()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    const/4 p1, 0x1

    .line 71
    invoke-virtual {p0, p1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mapFullScreenOperation(Z)V

    return-void
.end method

.method public operationInfo(I)V
    .registers 7

    .line 188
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

    if-ne v0, v2, :cond_20

    .line 193
    invoke-direct {p0}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->hideView()V

    return-void

    .line 196
    :cond_20
    invoke-direct {p0, p1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->getErrorBean(I)Lcom/hozonauto/adas/MultiAlarmBean;

    move-result-object v0

    if-nez v0, :cond_2a

    .line 198
    invoke-direct {p0}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->hideView()V

    return-void

    .line 201
    :cond_2a
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Navi operation alarm value = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 202
    iget-object p1, v0, Lcom/hozonauto/adas/MultiAlarmBean;->alarm:Lcom/hozonauto/adas/AlarmBean;

    if-eqz p1, :cond_48

    .line 203
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    invoke-virtual {v0, p1}, Lcom/hozonauto/adas/DrivingStatusHelper;->notifyDrivingStatus(Lcom/hozonauto/adas/AlarmBean;)V

    goto :goto_4d

    .line 205
    :cond_48
    iget-object p1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    invoke-virtual {p1, v2}, Lcom/hozonauto/adas/DrivingStatusHelper;->cancelNotify(I)V

    :goto_4d
    return-void
.end method

.method public declared-synchronized removeNaviAlarmListener(Lcom/hozonauto/adas/INavAlarmListener;)V
    .registers 3

    monitor-enter p0

    .line 232
    :try_start_1
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mDrivingStatusHelper:Lcom/hozonauto/adas/DrivingStatusHelper;

    invoke-virtual {v0, p1}, Lcom/hozonauto/adas/DrivingStatusHelper;->removeNavAlarmListener(Lcom/hozonauto/adas/INavAlarmListener;)V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_8

    .line 233
    monitor-exit p0

    return-void

    :catchall_8
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setLaneChange(Z)V
    .registers 4

    .line 379
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setLaneChange isYes = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Intelli_Manager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_1a

    const/4 p1, 0x1

    goto :goto_1b

    :cond_1a
    const/4 p1, 0x2

    :goto_1b
    const v0, 0x2140180e

    const/4 v1, 0x0

    .line 380
    invoke-direct {p0, v0, v1, p1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->sendCarProperty(III)V

    return-void
.end method

.method public setNnpSwitchState(Z)V
    .registers 4

    .line 368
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

    .line 369
    invoke-direct {p0, v0, v1, p1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->sendCarProperty(III)V

    return-void
.end method

.method public setSpeedLimitConfirmation(Z)V
    .registers 4

    .line 355
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setSpeedLimitConfirmation isYes = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Intelli_Manager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_1a

    const/4 p1, 0x1

    goto :goto_1b

    :cond_1a
    const/4 p1, 0x2

    :goto_1b
    const v0, 0x214008df

    const/4 v1, 0x0

    .line 356
    invoke-direct {p0, v0, v1, p1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->sendCarProperty(III)V

    .line 359
    iget-object p1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mTrackingTaskHelper:Lcom/hozonauto/adas/AdasTrackingTaskHelper;

    invoke-virtual {p1}, Lcom/hozonauto/adas/AdasTrackingTaskHelper;->accTSRSpdLimitSet()V

    return-void
.end method

.method public setTollStatMatchConfirmation(Z)V
    .registers 4

    .line 344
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

    .line 345
    invoke-direct {p0, v0, v1, p1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->sendCarProperty(III)V

    return-void
.end method

.method public unInit()V
    .registers 3

    .line 647
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mCarServiceListener:Lcom/hozonauto/libs/carmanager/CarServiceListener;

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->removeListener(Lcom/hozonauto/libs/carmanager/CarServiceListener;)Z

    .line 648
    invoke-static {}, Lcom/hozonauto/maplibs/navi/NavServiceManager;->get()Lcom/hozonauto/maplibs/navi/NavServiceManager;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mNavServiceListener:Lcom/hozonauto/maplibs/navi/NavServiceManager$ConnectListener;

    invoke-virtual {v0, v1}, Lcom/hozonauto/maplibs/navi/NavServiceManager;->removeConnectListener(Lcom/hozonauto/maplibs/navi/NavServiceManager$ConnectListener;)V

    .line 649
    invoke-direct {p0}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->unInitSplit()V

    return-void
.end method
