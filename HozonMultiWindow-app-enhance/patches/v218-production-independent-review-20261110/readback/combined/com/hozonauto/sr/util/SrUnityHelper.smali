.class public Lcom/hozonauto/sr/util/SrUnityHelper;
.super Ljava/lang/Object;
.source "SrUnityHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/sr/util/SrUnityHelper$LicenceContentObserver;,
        Lcom/hozonauto/sr/util/SrUnityHelper$SrUnityHelperHolder;
    }
.end annotation


# static fields
.field public static TAG:Ljava/lang/String; = "SrUnityHelper"


# instance fields
.field protected carPortIdList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field protected final executorService:Ljava/util/concurrent/ExecutorService;

.field private isUnityInitFinished:Z

.field private licenceContentObserver:Lcom/hozonauto/sr/util/SrUnityHelper$LicenceContentObserver;

.field private mCurrSrStatus:Z

.field protected mEnvironmentData:Lcom/hozonauto/sr/unity/data/EnvironmentData;

.field private mIsUnityPaused:Z

.field protected mSrData:Lcom/hozonauto/bridge/bean/CarMapData;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method private constructor <init>()V
    .registers 3

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->executorService:Ljava/util/concurrent/ExecutorService;

    .line 95
    invoke-direct {p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->initVehicleType()V

    .line 96
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->carPortIdList:Ljava/util/ArrayList;

    const v1, 0x21612001

    .line 97
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 98
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->carPortIdList:Ljava/util/ArrayList;

    const v1, 0x21612002

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 99
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->carPortIdList:Ljava/util/ArrayList;

    const v1, 0x21612003

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 100
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->carPortIdList:Ljava/util/ArrayList;

    const v1, 0x21612004

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 101
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->carPortIdList:Ljava/util/ArrayList;

    const v1, 0x21612005

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 102
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->carPortIdList:Ljava/util/ArrayList;

    const v1, 0x21612006

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 103
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->carPortIdList:Ljava/util/ArrayList;

    const v1, 0x21612007

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 104
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->carPortIdList:Ljava/util/ArrayList;

    const v1, 0x21612008

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/sr/util/SrUnityHelper$1;)V
    .registers 2

    .line 53
    invoke-direct {p0}, Lcom/hozonauto/sr/util/SrUnityHelper;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/hozonauto/sr/util/SrUnityHelper;
    .registers 1

    .line 108
    invoke-static {}, Lcom/hozonauto/sr/util/SrUnityHelper$SrUnityHelperHolder;->access$000()Lcom/hozonauto/sr/util/SrUnityHelper;

    move-result-object v0

    return-object v0
.end method

.method private initVehicleType()V
    .registers 11

    .line 364
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v0

    const/4 v1, -0x1

    const-string v2, "ro.hozon.car.door.open.type"

    invoke-static {v0, v2, v1}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->getInt(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 366
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v2

    const-string v3, "ro.hozon.car.wheeldrive.type"

    invoke-static {v2, v3, v1}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->getInt(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 367
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v3

    const-string v4, "ro.hozon.car.tire.specs"

    invoke-static {v3, v4, v1}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->getInt(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 368
    sget-object v3, Lcom/hozonauto/sr/util/SrUnityHelper;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "initData doorType = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x2

    new-array v6, v5, [Ljava/lang/Object;

    const-string v7, " wheelDriveType = "

    const/4 v8, 0x0

    aput-object v7, v6, v8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/4 v9, 0x1

    aput-object v7, v6, v9

    invoke-static {v3, v4, v6}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 369
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "tireSpecs="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "zzy"

    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v3, 0x5

    const/4 v4, 0x4

    if-ne v0, v9, :cond_6d

    .line 371
    sput v5, Lcom/hozonauto/sr/unity/data/UnityConfig;->vehicleType:I

    goto :goto_79

    :cond_6d
    if-eqz v2, :cond_77

    if-eq v2, v4, :cond_77

    if-ne v2, v3, :cond_74

    goto :goto_77

    .line 376
    :cond_74
    sput v8, Lcom/hozonauto/sr/unity/data/UnityConfig;->vehicleType:I

    goto :goto_79

    .line 374
    :cond_77
    :goto_77
    sput v9, Lcom/hozonauto/sr/unity/data/UnityConfig;->vehicleType:I

    .line 379
    :goto_79
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v5

    const/4 v6, 0x6

    if-eqz v5, :cond_8d

    if-eqz v2, :cond_8a

    if-eq v2, v4, :cond_8a

    if-ne v2, v3, :cond_87

    goto :goto_8a

    .line 386
    :cond_87
    sput v6, Lcom/hozonauto/sr/unity/data/UnityConfig;->vehicleType:I

    goto :goto_8d

    :cond_8a
    :goto_8a
    const/4 v5, 0x7

    .line 383
    sput v5, Lcom/hozonauto/sr/unity/data/UnityConfig;->vehicleType:I

    .line 391
    :cond_8d
    :goto_8d
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40()Z

    move-result v5

    if-nez v5, :cond_b0

    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp41()Z

    move-result v5

    if-eqz v5, :cond_9a

    goto :goto_b0

    .line 405
    :cond_9a
    invoke-static {}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->getEyebrowsByInt()I

    move-result v5

    if-ne v0, v9, :cond_a8

    if-nez v5, :cond_a5

    .line 410
    sget-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->EP36_WINGSPAN:Ljava/lang/String;

    goto :goto_c1

    .line 412
    :cond_a5
    sget-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->EP36_WINGSPAN_NOEYEBROW:Ljava/lang/String;

    goto :goto_c1

    :cond_a8
    if-nez v5, :cond_ad

    .line 419
    sget-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->EP36_NORMAL:Ljava/lang/String;

    goto :goto_c1

    .line 421
    :cond_ad
    sget-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->EP36_NORMAL_NOEYEBROW:Ljava/lang/String;

    goto :goto_c1

    :cond_b0
    :goto_b0
    if-ne v0, v9, :cond_b5

    .line 394
    sget-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->EP40_WINGSPAN:Ljava/lang/String;

    goto :goto_c1

    :cond_b5
    if-eqz v2, :cond_bf

    if-eq v2, v4, :cond_bf

    if-ne v2, v3, :cond_bc

    goto :goto_bf

    .line 401
    :cond_bc
    sget-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->EP40_SIQU:Ljava/lang/String;

    goto :goto_c1

    .line 398
    :cond_bf
    :goto_bf
    sget-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->EP40_ZENGCHENG:Ljava/lang/String;

    .line 426
    :goto_c1
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp41()Z

    move-result v5

    if-eqz v5, :cond_d3

    if-eqz v2, :cond_d1

    if-eq v2, v4, :cond_d1

    if-ne v2, v3, :cond_ce

    goto :goto_d1

    .line 430
    :cond_ce
    sget-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->EP41_CHUNDIAN:Ljava/lang/String;

    goto :goto_d3

    .line 428
    :cond_d1
    :goto_d1
    sget-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->EP41_ZENGCHENG:Ljava/lang/String;

    .line 433
    :cond_d3
    :goto_d3
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v5

    if-eqz v5, :cond_e5

    if-eqz v2, :cond_e3

    if-eq v2, v4, :cond_e3

    if-ne v2, v3, :cond_e0

    goto :goto_e3

    .line 440
    :cond_e0
    sget-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->EP32_CHUNDIAN:Ljava/lang/String;

    goto :goto_e5

    .line 437
    :cond_e3
    :goto_e3
    sget-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->EP32_ZENGCHENG:Ljava/lang/String;

    .line 443
    :cond_e5
    :goto_e5
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp36()Z

    move-result v2

    if-eqz v2, :cond_ef

    if-ne v1, v6, :cond_ef

    .line 445
    sget-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->EP36_M01:Ljava/lang/String;

    .line 448
    :cond_ef
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "after adjust vehicleType = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CarConfig"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 449
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->vehicleType:I

    return-void
.end method

.method static synthetic lambda$handleUnityReceiveMessage$0()V
    .registers 1

    .line 214
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendSkinData2Unity()V

    return-void
.end method

.method static synthetic lambda$handleUnityReceiveMessage$1()V
    .registers 1

    .line 217
    invoke-static {}, Lcom/hozonauto/sr/view/UnityViewHelper;->getInstance()Lcom/hozonauto/sr/view/UnityViewHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/sr/view/UnityViewHelper;->unityBind()V

    return-void
.end method

.method static synthetic lambda$handleUnityReceiveMessage$2()V
    .registers 1

    .line 226
    invoke-static {}, Lcom/hozonauto/sr/view/UnityViewHelper;->getInstance()Lcom/hozonauto/sr/view/UnityViewHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/sr/view/UnityViewHelper;->hideUnityFrameBg()V

    return-void
.end method

.method private static sObserveNnpOverride(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    :try_start_0
    const-string v0, "nnp_override_boundary"

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssTick(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2b

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "source=SrUnityHelper.sendNnpStateOverride boundary=MultiWindowDataManager.sendData2Unity target=SR action=ADAS_SIGNAL property=0x21400844 value="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " result="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " consumer=unknown rendered=unknown unity_ack=none frame_link=none"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "nnp_override_boundary"

    invoke-static {v2, v1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2b
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_2b} :catch_2c

    :cond_2b
    return-void

    :catch_2c
    move-exception v0

    return-void
.end method

.method private sObserveSR(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    :try_start_0
    invoke-static {p1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssTick(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_44

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " observed_initialized="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->isUnityInitFinished:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " observed_paused="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mIsUnityPaused:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " observed_current_sr="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mCurrSrStatus:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " observation_elapsed_ms="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " snapshot=non_atomic frame_link=none consumer=unknown"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_44
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_44} :catch_45

    :cond_44
    return-void

    :catch_45
    move-exception v0

    return-void
.end method

.method private sObserveSRGate(ZI)V
    .registers 5

    const-string v0, "sr_gate"

    if-eqz p1, :cond_7

    const-string v1, "source=canSendData2Unity gate=false reason=paused paused_used=true current_sr_used=not_read"

    goto :goto_e

    :cond_7
    if-nez p2, :cond_c

    const-string v1, "source=canSendData2Unity gate=false reason=current_sr_false paused_used=false current_sr_used=false"

    goto :goto_e

    :cond_c
    const-string v1, "source=canSendData2Unity gate=true reason=allowed paused_used=false current_sr_used=true"

    :goto_e
    invoke-direct {p0, v0, v1}, Lcom/hozonauto/sr/util/SrUnityHelper;->sObserveSR(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private sSrDisplay(I)V
    .registers 5

    :try_start_0
    iget-boolean v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->isUnityInitFinished:Z

    iget-boolean v1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mIsUnityPaused:Z

    iget-boolean v2, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mCurrSrStatus:Z

    invoke-static {p0, v0, v1, v2, p1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->srState(Ljava/lang/Object;ZZZI)V
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_9} :catch_a

    return-void

    :catch_a
    move-exception v0

    return-void
.end method

.method private sSrDisplayCallback(Ljava/lang/Object;)V
    .registers 3

    :try_start_0
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->srCallback(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception v0

    return-void
.end method

.method public static sendNnpStateOverride(Ljava/lang/String;)V
    .registers 5

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLogGate(Ljava/lang/String;)V

    invoke-static {}, Lcom/hozonauto/sr/util/SrUnityHelper;->getInstance()Lcom/hozonauto/sr/util/SrUnityHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/sr/util/SrUnityHelper;->isInit()Z

    move-result v0

    if-eqz v0, :cond_40

    if-eqz p0, :cond_46

    new-instance v0, Lcom/hozonauto/sr/unity/data/CarAdasValue;

    invoke-direct {v0}, Lcom/hozonauto/sr/unity/data/CarAdasValue;-><init>()V

    iput-object p0, v0, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mValue:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mTimestamp:J

    const v1, 0x21400844

    iput v1, v0, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mPropertyId:I

    const/4 v1, 0x0

    iput v1, v0, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mAreaId:I

    iput v1, v0, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mStatus:I

    new-instance v1, Lcom/hozonauto/bridge/bean/CarMapData;

    invoke-direct {v1}, Lcom/hozonauto/bridge/bean/CarMapData;-><init>()V

    const-string v2, "ADAS_SIGNAL"

    iput-object v2, v1, Lcom/hozonauto/bridge/bean/CarMapData;->action:Ljava/lang/String;

    iput-object v0, v1, Lcom/hozonauto/bridge/bean/CarMapData;->canData:Lcom/hozonauto/sr/unity/data/CarAdasValue;

    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object v2

    const-string v3, "SR"

    invoke-virtual {v2, v3, v1}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Unity(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "returned"

    invoke-static {v0, p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->sObserveNnpOverride(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_40
    const-string v0, "skipped_uninitialized"

    invoke-static {v0, p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->sObserveNnpOverride(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_46
    const-string v0, "skipped_null_value"

    invoke-static {v0, p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->sObserveNnpOverride(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public canSendData2Unity()Z
    .registers 4

    const/4 v2, -0x1

    .line 487
    iget-boolean v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mIsUnityPaused:Z

    move v1, v0

    if-nez v0, :cond_d

    iget-boolean v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mCurrSrStatus:Z

    move v2, v0

    if-eqz v0, :cond_d

    const/4 v0, 0x1

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    invoke-direct {p0, v1, v2}, Lcom/hozonauto/sr/util/SrUnityHelper;->sObserveSRGate(ZI)V

    return v0
.end method

.method public handleUnityReceiveMessage(Ljava/lang/String;)V
    .registers 9

    .line 191
    sget-object v0, Lcom/hozonauto/sr/util/SrUnityHelper;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleUnityReceiveMessage params: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 192
    const-class v0, Lcom/hozonauto/bridge/bean/CarSettingData;

    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/utils/XNGsonUtils;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/bridge/bean/CarSettingData;

    invoke-direct {p0, v0}, Lcom/hozonauto/sr/util/SrUnityHelper;->sSrDisplayCallback(Ljava/lang/Object;)V

    if-nez v0, :cond_24

    return-void

    .line 196
    :cond_24
    iget-object v1, v0, Lcom/hozonauto/bridge/bean/CarSettingData;->action:Ljava/lang/String;

    .line 197
    invoke-static {v1}, Lcom/hozonauto/commonbase/res/utils/StringUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_e3

    const/4 v2, -0x1

    .line 198
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v3

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    sparse-switch v3, :sswitch_data_e4

    goto :goto_5f

    :sswitch_38
    const-string v3, "LISTEN_SIGNAL"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5f

    const/4 v2, 0x0

    goto :goto_5f

    :sswitch_42
    const-string v3, "LOADING_STATE"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5f

    move v2, v6

    goto :goto_5f

    :sswitch_4c
    const-string v3, "BURIED_POINT"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5f

    move v2, v5

    goto :goto_5f

    :sswitch_56
    const-string v3, "SHOW_STATE"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5f

    move v2, v4

    :cond_5f
    :goto_5f
    if-eqz v2, :cond_c2

    const-string v1, "1"

    if-eq v2, v6, :cond_8d

    if-eq v2, v5, :cond_81

    if-eq v2, v4, :cond_6b

    goto/16 :goto_e3

    .line 225
    :cond_6b
    iget-object p1, v0, Lcom/hozonauto/bridge/bean/CarSettingData;->value:Ljava/lang/String;

    invoke-static {p1}, Lcom/hozonauto/commonbase/res/utils/StringUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_e3

    iget-object p1, v0, Lcom/hozonauto/bridge/bean/CarSettingData;->value:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_e3

    .line 226
    sget-object p1, Lcom/hozonauto/sr/util/-$$Lambda$SrUnityHelper$b0Wr-F5coVH0M4Rn85cH3Nm7CfM;->INSTANCE:Lcom/hozonauto/sr/util/-$$Lambda$SrUnityHelper$b0Wr-F5coVH0M4Rn85cH3Nm7CfM;

    invoke-static {p1}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;)V

    goto :goto_e3

    .line 221
    :cond_81
    const-class v0, Lcom/hozonauto/sr/bean/BuriedPointData;

    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/utils/XNGsonUtils;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/sr/bean/BuriedPointData;

    .line 222
    invoke-static {p1}, Lcom/hozonauto/sr/util/BuriedPointUtils;->buildSRPointData(Lcom/hozonauto/sr/bean/BuriedPointData;)V

    goto :goto_e3

    .line 207
    :cond_8d
    iget-object p1, v0, Lcom/hozonauto/bridge/bean/CarSettingData;->value:Ljava/lang/String;

    invoke-static {p1}, Lcom/hozonauto/commonbase/res/utils/StringUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_e3

    iget-object p1, v0, Lcom/hozonauto/bridge/bean/CarSettingData;->value:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_e3

    .line 208
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object p1

    invoke-virtual {p1, v6}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->setUnityStatus(Z)V

    .line 209
    iput-boolean v6, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->isUnityInitFinished:Z

    const/16 v1, 0x3

    invoke-direct {p0, v1}, Lcom/hozonauto/sr/util/SrUnityHelper;->sSrDisplay(I)V

    .line 210
    invoke-virtual {p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->setLicensePlate()V

    .line 213
    sget-object p1, Lcom/hozonauto/sr/util/-$$Lambda$SrUnityHelper$rfMOqiDTd9zpRglQBNtJ4TCgNqE;->INSTANCE:Lcom/hozonauto/sr/util/-$$Lambda$SrUnityHelper$rfMOqiDTd9zpRglQBNtJ4TCgNqE;

    const-wide/16 v0, 0x5dc

    invoke-static {p1, v0, v1}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;J)V

    .line 216
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->changeUnity()V

    .line 217
    sget-object p1, Lcom/hozonauto/sr/util/-$$Lambda$SrUnityHelper$-oY6TWgpV0ClP2UwN4eS44oDhY4;->INSTANCE:Lcom/hozonauto/sr/util/-$$Lambda$SrUnityHelper$-oY6TWgpV0ClP2UwN4eS44oDhY4;

    invoke-static {p1}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V

    goto :goto_e3

    .line 200
    :cond_c2
    iget-object p1, v0, Lcom/hozonauto/bridge/bean/CarSettingData;->value:Ljava/lang/String;

    .line 201
    const-class v0, Lcom/hozonauto/sr/bean/SignalBean;

    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/utils/XNGsonUtils;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/sr/bean/SignalBean;

    .line 202
    iget-object p1, p1, Lcom/hozonauto/sr/bean/SignalBean;->signalIds:[Ljava/lang/String;

    .line 203
    invoke-static {p1}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p1

    sget-object v0, Lcom/hozonauto/sr/util/-$$Lambda$wddj3-hVVrg0MkscpMtYt3BzY8Y;->INSTANCE:Lcom/hozonauto/sr/util/-$$Lambda$wddj3-hVVrg0MkscpMtYt3BzY8Y;

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object p1

    .line 204
    invoke-static {}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->getInstance()Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->setAdasIds([I)V

    :cond_e3
    :goto_e3
    return-void

    :sswitch_data_e4
    .sparse-switch
        -0x6960ef51 -> :sswitch_56
        -0x59b88a66 -> :sswitch_4c
        0x211a578e -> :sswitch_42
        0x3f132020 -> :sswitch_38
    .end sparse-switch
.end method

.method public init()V
    .registers 3

    const/16 v0, 0x1

    invoke-direct {p0, v0}, Lcom/hozonauto/sr/util/SrUnityHelper;->sSrDisplay(I)V

    .line 116
    invoke-static {}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->getInstance()Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->addListener()V

    .line 117
    invoke-virtual {p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->registerListenerForLicense()V

    .line 118
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object v0

    new-instance v1, Lcom/hozonauto/sr/util/SrUnityHelper$1;

    invoke-direct {v1, p0}, Lcom/hozonauto/sr/util/SrUnityHelper$1;-><init>(Lcom/hozonauto/sr/util/SrUnityHelper;)V

    invoke-virtual {v0, v1}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->setUnityTypeChangeListener(Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$UnityTypeChangeListener;)V

    .line 132
    new-instance v0, Lcom/hozonauto/sr/util/SrUnityHelper$2;

    invoke-direct {v0, p0}, Lcom/hozonauto/sr/util/SrUnityHelper$2;-><init>(Lcom/hozonauto/sr/util/SrUnityHelper;)V

    invoke-virtual {p0, v0}, Lcom/hozonauto/sr/util/SrUnityHelper;->initADASService(Lcom/hozonauto/commonbase/carservice/adas/ADASListener;)V

    const/16 v0, 0x2

    invoke-direct {p0, v0}, Lcom/hozonauto/sr/util/SrUnityHelper;->sSrDisplay(I)V

    return-void
.end method

.method public initADASService(Lcom/hozonauto/commonbase/carservice/adas/ADASListener;)V
    .registers 3

    .line 145
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->getInstance()Lcom/hozonauto/commonbase/carservice/adas/ADASService;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->init()V

    .line 146
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->getInstance()Lcom/hozonauto/commonbase/carservice/adas/ADASService;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->addListeners(Lcom/hozonauto/commonbase/carservice/adas/ADASListener;)V

    return-void
.end method

.method public isInit()Z
    .registers 2

    .line 255
    iget-boolean v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->isUnityInitFinished:Z

    return v0
.end method

.method public onDestroy()V
    .registers 3

    const/16 v0, 0x6

    invoke-direct {p0, v0}, Lcom/hozonauto/sr/util/SrUnityHelper;->sSrDisplay(I)V

    .line 160
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->licenceContentObserver:Lcom/hozonauto/sr/util/SrUnityHelper$LicenceContentObserver;

    if-eqz v0, :cond_20

    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    if-eqz v0, :cond_20

    .line 161
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->licenceContentObserver:Lcom/hozonauto/sr/util/SrUnityHelper$LicenceContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 163
    :cond_20
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->getInstance()Lcom/hozonauto/commonbase/carservice/adas/ADASService;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->stopObserve()V

    .line 164
    invoke-static {}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->getInstance()Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->onDestroy()V

    const/16 v0, 0x7

    invoke-direct {p0, v0}, Lcom/hozonauto/sr/util/SrUnityHelper;->sSrDisplay(I)V

    return-void
.end method

.method public registerListenerForLicense()V
    .registers 5

    .line 153
    new-instance v0, Lcom/hozonauto/sr/util/SrUnityHelper$LicenceContentObserver;

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    invoke-direct {v0, p0, v1}, Lcom/hozonauto/sr/util/SrUnityHelper$LicenceContentObserver;-><init>(Lcom/hozonauto/sr/util/SrUnityHelper;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->licenceContentObserver:Lcom/hozonauto/sr/util/SrUnityHelper$LicenceContentObserver;

    .line 154
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    if-eqz v0, :cond_2a

    .line 155
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "version_license_plate"

    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->licenceContentObserver:Lcom/hozonauto/sr/util/SrUnityHelper$LicenceContentObserver;

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    :cond_2a
    return-void
.end method

.method sObserveSRCallback(Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;)V
    .registers 4

    const-string v0, "sr_callback"

    if-eqz p1, :cond_7

    const-string v1, "source=ADASListener.getData phase=entry frame=present"

    goto :goto_9

    :cond_7
    const-string v1, "source=ADASListener.getData phase=entry frame=null"

    :goto_9
    invoke-direct {p0, v0, v1}, Lcom/hozonauto/sr/util/SrUnityHelper;->sObserveSR(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected sendCarPortToUnity(B[F)V
    .registers 4

    .line 355
    new-instance v0, Lcom/hozonauto/sr/unity/data/AndroidSlotData;

    invoke-direct {v0, p1, p2}, Lcom/hozonauto/sr/unity/data/AndroidSlotData;-><init>(B[F)V

    .line 356
    new-instance p1, Lcom/hozonauto/bridge/bean/CarMapData;

    invoke-direct {p1}, Lcom/hozonauto/bridge/bean/CarMapData;-><init>()V

    const-string p2, "SLOT_DATA"

    .line 357
    iput-object p2, p1, Lcom/hozonauto/bridge/bean/CarMapData;->action:Ljava/lang/String;

    .line 358
    iput-object v0, p1, Lcom/hozonauto/bridge/bean/CarMapData;->slotData:Lcom/hozonauto/sr/unity/data/AndroidSlotData;

    .line 359
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object p2

    const-string v0, "SR"

    invoke-virtual {p2, v0, p1}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Unity(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public sendCarPropertyValue(Landroid/car/hardware/CarPropertyValue;)V
    .registers 6

    .line 316
    invoke-virtual {p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->isInit()Z

    move-result v0

    const/16 v1, 0x1c

    invoke-static {p1, v1, v0}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->event(Landroid/car/hardware/CarPropertyValue;II)V

    if-nez v0, :cond_c

    return-void

    .line 319
    :cond_c
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v0

    const v1, 0x21400844

    if-eq v0, v1, :cond_bc

    .line 320
    iget-object v1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->carPortIdList:Ljava/util/ArrayList;

    if-eqz v1, :cond_5c

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5c

    .line 321
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [F

    .line 322
    iget-object v1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->carPortIdList:Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    int-to-byte v0, v0

    .line 323
    sget-object v1, Lcom/hozonauto/sr/util/SrUnityHelper;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "slotId: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " carPortInfo: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/util/Arrays;->toString([F)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 324
    invoke-virtual {p0, v0, p1}, Lcom/hozonauto/sr/util/SrUnityHelper;->sendCarPortToUnity(B[F)V

    goto :goto_bc

    .line 326
    :cond_5c
    new-instance v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;

    invoke-direct {v1}, Lcom/hozonauto/sr/unity/data/CarAdasValue;-><init>()V

    .line 327
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v2

    if-eqz v2, :cond_72

    .line 328
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mValue:Ljava/lang/String;

    goto :goto_86

    :cond_72
    const v2, 0x2140064e

    if-ne v0, v2, :cond_7c

    const-string v0, "1"

    .line 331
    iput-object v0, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mValue:Ljava/lang/String;

    goto :goto_86

    .line 333
    :cond_7c
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mValue:Ljava/lang/String;

    .line 336
    :goto_86
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getTimestamp()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mTimestamp:J

    .line 337
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v0

    iput v0, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mPropertyId:I

    .line 338
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getAreaId()I

    move-result v0

    iput v0, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mAreaId:I

    .line 339
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getStatus()I

    move-result p1

    iput p1, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mStatus:I

    .line 341
    new-instance p1, Lcom/hozonauto/bridge/bean/CarMapData;

    invoke-direct {p1}, Lcom/hozonauto/bridge/bean/CarMapData;-><init>()V

    const-string v0, "ADAS_SIGNAL"

    .line 342
    iput-object v0, p1, Lcom/hozonauto/bridge/bean/CarMapData;->action:Ljava/lang/String;

    .line 343
    iput-object v1, p1, Lcom/hozonauto/bridge/bean/CarMapData;->canData:Lcom/hozonauto/sr/unity/data/CarAdasValue;

    .line 344
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object v0

    const-string v1, "SR"

    const/16 v2, 0x1d

    invoke-static {v2, v1, p1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->bridge(ILjava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0, v1, p1}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Unity(Ljava/lang/String;Ljava/lang/Object;)V

    const/16 v2, 0x1e

    invoke-static {v2, v1, p1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->bridge(ILjava/lang/String;Ljava/lang/Object;)V

    :cond_bc
    :goto_bc
    return-void
.end method

.method public sendFrameDropState(I)V
    .registers 5

    .line 265
    invoke-virtual {p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->isInit()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 268
    :cond_7
    sget-object v0, Lcom/hozonauto/sr/util/SrUnityHelper;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sendFrameDropState: multiState:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 269
    new-instance v0, Lcom/hozonauto/bridge/bean/CarMapData;

    invoke-direct {v0}, Lcom/hozonauto/bridge/bean/CarMapData;-><init>()V

    const-string v1, "ACTIVITY_STATE"

    .line 270
    iput-object v1, v0, Lcom/hozonauto/bridge/bean/CarMapData;->action:Ljava/lang/String;

    const/4 v1, 0x1

    if-ne p1, v1, :cond_2c

    const-string p1, "1,1"

    goto :goto_2e

    :cond_2c
    const-string p1, "0,0"

    .line 271
    :goto_2e
    iput-object p1, v0, Lcom/hozonauto/bridge/bean/CarMapData;->activityState:Ljava/lang/String;

    .line 272
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object p1

    const-string v1, "SR"

    invoke-virtual {p1, v1, v0}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Unity(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public sendSRData(Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;)V
    .registers 7

    const-string v0, "sr_worker_enter"

    const-string v1, "source=sendSRData phase=entry"

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/sr/util/SrUnityHelper;->sObserveSR(Ljava/lang/String;Ljava/lang/String;)V

    .line 491
    invoke-virtual {p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->isInit()Z

    move-result v0

    if-nez v0, :cond_15

    const-string v0, "sr_skip_uninitialized"

    const-string v1, "source=sendSRData initialized=false result=skipped unity_ack=none"

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/sr/util/SrUnityHelper;->sObserveSR(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_15
    if-nez p1, :cond_1f

    const-string v0, "sr_skip_null"

    const-string v1, "source=sendSRData initialized=true frame=null result=skipped unity_ack=none"

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/sr/util/SrUnityHelper;->sObserveSR(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 497
    :cond_1f
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mEnvironmentData:Lcom/hozonauto/sr/unity/data/EnvironmentData;

    if-nez v0, :cond_31

    .line 498
    new-instance v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;

    invoke-direct {v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mEnvironmentData:Lcom/hozonauto/sr/unity/data/EnvironmentData;

    .line 499
    sget-object v0, Lcom/hozonauto/sr/util/SrUnityHelper;->TAG:Ljava/lang/String;

    const-string v1, "new EnvironmentData one time"

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 501
    :cond_31
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mEnvironmentData:Lcom/hozonauto/sr/unity/data/EnvironmentData;

    invoke-virtual {v0, p1}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->setEnvironmentData(Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;)V

    invoke-static {v0}, Lcom/hozonauto/multiwindow/collection/NavCollector;->captureOutput(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mEnvironmentData:Lcom/hozonauto/sr/unity/data/EnvironmentData;

    invoke-virtual {v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->sSrFrameTick()V

    .line 502
    invoke-static {}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->getInstance()Lcom/hozonauto/sr/util/SrEnvDebugUtil;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->isEnvLogEnable()Z

    move-result p1

    if-eqz p1, :cond_5d

    .line 503
    iget-object p1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mEnvironmentData:Lcom/hozonauto/sr/unity/data/EnvironmentData;

    invoke-static {}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->getInstance()Lcom/hozonauto/sr/util/SrEnvDebugUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->isEnvLogType()Z

    move-result v0

    invoke-static {}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->getInstance()Lcom/hozonauto/sr/util/SrEnvDebugUtil;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->isEnvLogFilter()Z

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->printLog(ZZ)V

    .line 505
    :cond_5d
    iget-object p1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mSrData:Lcom/hozonauto/bridge/bean/CarMapData;

    if-nez p1, :cond_6f

    .line 506
    new-instance p1, Lcom/hozonauto/bridge/bean/CarMapData;

    invoke-direct {p1}, Lcom/hozonauto/bridge/bean/CarMapData;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mSrData:Lcom/hozonauto/bridge/bean/CarMapData;

    .line 507
    sget-object p1, Lcom/hozonauto/sr/util/SrUnityHelper;->TAG:Ljava/lang/String;

    const-string v0, "new CarMapData one time"

    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 509
    :cond_6f
    iget-object p1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mSrData:Lcom/hozonauto/bridge/bean/CarMapData;

    const-string v0, "ENVIRONMENT_DATA"

    iput-object v0, p1, Lcom/hozonauto/bridge/bean/CarMapData;->action:Ljava/lang/String;

    .line 510
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mEnvironmentData:Lcom/hozonauto/sr/unity/data/EnvironmentData;

    iput-object v0, p1, Lcom/hozonauto/bridge/bean/CarMapData;->envData:Lcom/hozonauto/sr/unity/data/EnvironmentData;

    .line 512
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object p1

    iget-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mSrData:Lcom/hozonauto/bridge/bean/CarMapData;

    const-string v1, "SR"

    invoke-virtual {p1, v1, v0}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Unity(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->sendReturned()V

    const-string v0, "sr_send_returned"

    const-string v1, "source=sendSRData boundary=MultiWindowDataManager.sendData2Unity action=ENVIRONMENT_DATA result=returned unity_ack=none rendered=unknown"

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/sr/util/SrUnityHelper;->sObserveSR(Ljava/lang/String;Ljava/lang/String;)V

    .line 513
    sget v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sPilotState:I

    sget-boolean v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sLccBandOn:Z

    sget v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNnpState:I

    sget-boolean v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNnpIconOn:Z

    const/4 v4, 0x2

    if-ne v2, v4, :cond_9a

    goto :goto_ae

    :cond_9a
    if-ne v0, v4, :cond_9f

    if-eqz v1, :cond_9f

    goto :goto_ae

    :cond_9f
    const/4 v4, 0x3

    if-ne v2, v4, :cond_a5

    if-eqz v3, :cond_a5

    goto :goto_ae

    :cond_a5
    const/4 v4, 0x3

    if-ne v0, v4, :cond_ad

    if-eqz v1, :cond_ad

    if-eqz v3, :cond_ad

    goto :goto_ae

    :cond_ad
    goto :goto_b4

    :goto_ae
    const-string v4, "2"

    invoke-static {v4}, Lcom/hozonauto/sr/util/SrUnityHelper;->sendNnpStateOverride(Ljava/lang/String;)V

    goto :goto_b9

    :goto_b4
    const-string v4, "0"

    invoke-static {v4}, Lcom/hozonauto/sr/util/SrUnityHelper;->sendNnpStateOverride(Ljava/lang/String;)V

    :goto_b9
    invoke-static {v4}, Lcom/hozonauto/multiwindow/collection/NavCollector;->overrideReturned(Ljava/lang/String;)V

    return-void
.end method

.method public sendTouchEnableState(Ljava/lang/String;)V
    .registers 4

    .line 458
    new-instance v0, Lcom/hozonauto/bridge/bean/CarMapData;

    invoke-direct {v0}, Lcom/hozonauto/bridge/bean/CarMapData;-><init>()V

    const-string v1, "UNITY_TOUCH_ENABLE_STATE"

    .line 459
    iput-object v1, v0, Lcom/hozonauto/bridge/bean/CarMapData;->action:Ljava/lang/String;

    .line 460
    iput-object p1, v0, Lcom/hozonauto/bridge/bean/CarMapData;->touchEnableState:Ljava/lang/String;

    .line 461
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object p1

    const-string v1, "SR"

    invoke-virtual {p1, v1, v0}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Unity(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public setApaCanSignalListener(Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$ApaCanSignalListener;)V
    .registers 3

    .line 516
    invoke-static {}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->getInstance()Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->setApaCanSignalListener(Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$ApaCanSignalListener;)V

    return-void
.end method

.method public setCanSignalListener(Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$SendCanSignalListener;)V
    .registers 3

    .line 520
    invoke-static {}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->getInstance()Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->setSendCanSignalListener(Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$SendCanSignalListener;)V

    return-void
.end method

.method public setCurrSrStatus(Z)V
    .registers 4

    .line 476
    iput-boolean p1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mCurrSrStatus:Z

    const/16 v0, 0x4

    invoke-direct {p0, v0}, Lcom/hozonauto/sr/util/SrUnityHelper;->sSrDisplay(I)V

    .line 477
    invoke-virtual {p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->canSendData2Unity()Z

    move-result p1

    if-eqz p1, :cond_14

    .line 478
    invoke-static {}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->getInstance()Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->reSendSRLastCan2Unity()V

    :cond_14
    return-void
.end method

.method public setDayNightMode(Z)V
    .registers 5

    .line 299
    invoke-virtual {p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->isInit()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 302
    :cond_7
    sget-object v0, Lcom/hozonauto/sr/util/SrUnityHelper;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setDayNightMode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 303
    new-instance v0, Lcom/hozonauto/bridge/bean/CarMapData;

    invoke-direct {v0}, Lcom/hozonauto/bridge/bean/CarMapData;-><init>()V

    .line 307
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/commonbase/res/theme/ThemesUtil;->isLassieMode(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_2f

    const-string v1, "lassie"

    goto :goto_31

    :cond_2f
    const-string v1, "default"

    :goto_31
    const-string v2, "DAY_MODE"

    .line 310
    iput-object v2, v0, Lcom/hozonauto/bridge/bean/CarMapData;->action:Ljava/lang/String;

    .line 311
    new-instance v2, Lcom/hozonauto/sr/unity/data/DayMode;

    if-eqz p1, :cond_3c

    const-string p1, "0"

    goto :goto_3e

    :cond_3c
    const-string p1, "1"

    :goto_3e
    invoke-direct {v2, p1, v1}, Lcom/hozonauto/sr/unity/data/DayMode;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v2, v0, Lcom/hozonauto/bridge/bean/CarMapData;->dayMode:Lcom/hozonauto/sr/unity/data/DayMode;

    .line 312
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object p1

    const-string v1, "SR"

    invoke-virtual {p1, v1, v0}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Unity(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public setLicensePlate()V
    .registers 2

    .line 234
    new-instance v0, Lcom/hozonauto/sr/util/SrUnityHelper$3;

    invoke-direct {v0, p0}, Lcom/hozonauto/sr/util/SrUnityHelper$3;-><init>(Lcom/hozonauto/sr/util/SrUnityHelper;)V

    invoke-static {v0}, Lcom/hozonauto/commonbase/task/TaskProxy;->postBackgroundTask(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setTbtStatus(Z)V
    .registers 4

    .line 524
    new-instance v0, Lcom/hozonauto/bridge/bean/CarMapData;

    invoke-direct {v0}, Lcom/hozonauto/bridge/bean/CarMapData;-><init>()V

    const-string v1, "TBT_STATUS"

    .line 525
    iput-object v1, v0, Lcom/hozonauto/bridge/bean/CarMapData;->action:Ljava/lang/String;

    if-eqz p1, :cond_e

    const-string p1, "1"

    goto :goto_10

    :cond_e
    const-string p1, "0"

    .line 526
    :goto_10
    iput-object p1, v0, Lcom/hozonauto/bridge/bean/CarMapData;->tbtStatus:Ljava/lang/String;

    .line 527
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object p1

    const-string v1, "SR"

    invoke-virtual {p1, v1, v0}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Unity(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public setUnityPaused(Z)V
    .registers 4

    .line 469
    iput-boolean p1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mIsUnityPaused:Z

    const/16 v0, 0x5

    invoke-direct {p0, v0}, Lcom/hozonauto/sr/util/SrUnityHelper;->sSrDisplay(I)V

    .line 470
    invoke-virtual {p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->canSendData2Unity()Z

    move-result p1

    if-eqz p1, :cond_14

    .line 471
    invoke-static {}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->getInstance()Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->reSendSRLastCan2Unity()V

    :cond_14
    return-void
.end method
