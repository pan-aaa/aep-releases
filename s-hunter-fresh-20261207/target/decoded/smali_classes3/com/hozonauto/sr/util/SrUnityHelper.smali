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
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 84
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->executorService:Ljava/util/concurrent/ExecutorService;

    .line 89
    invoke-direct {p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->initVehicleType()V

    .line 90
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->carPortIdList:Ljava/util/ArrayList;

    const v1, 0x21612001

    .line 91
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 92
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->carPortIdList:Ljava/util/ArrayList;

    const v1, 0x21612002

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 93
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->carPortIdList:Ljava/util/ArrayList;

    const v1, 0x21612003

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 94
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->carPortIdList:Ljava/util/ArrayList;

    const v1, 0x21612004

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 95
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->carPortIdList:Ljava/util/ArrayList;

    const v1, 0x21612005

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 96
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->carPortIdList:Ljava/util/ArrayList;

    const v1, 0x21612006

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 97
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->carPortIdList:Ljava/util/ArrayList;

    const v1, 0x21612007

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 98
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->carPortIdList:Ljava/util/ArrayList;

    const v1, 0x21612008

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/sr/util/SrUnityHelper$1;)V
    .locals 0

    .line 53
    invoke-direct {p0}, Lcom/hozonauto/sr/util/SrUnityHelper;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/hozonauto/sr/util/SrUnityHelper;
    .locals 1

    .line 102
    invoke-static {}, Lcom/hozonauto/sr/util/SrUnityHelper$SrUnityHelperHolder;->access$000()Lcom/hozonauto/sr/util/SrUnityHelper;

    move-result-object v0

    return-object v0
.end method

.method private initVehicleType()V
    .locals 10

    .line 358
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v0

    const/4 v1, -0x1

    const-string v2, "ro.hozon.car.door.open.type"

    invoke-static {v0, v2, v1}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->getInt(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 360
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v2

    const-string v3, "ro.hozon.car.wheeldrive.type"

    invoke-static {v2, v3, v1}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->getInt(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 361
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v3

    const-string v4, "ro.hozon.car.tire.specs"

    invoke-static {v3, v4, v1}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->getInt(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 362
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

    .line 363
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

    if-ne v0, v9, :cond_0

    .line 365
    sput v5, Lcom/hozonauto/sr/unity/data/UnityConfig;->vehicleType:I

    goto :goto_1

    :cond_0
    if-eqz v2, :cond_2

    if-eq v2, v4, :cond_2

    if-ne v2, v3, :cond_1

    goto :goto_0

    .line 370
    :cond_1
    sput v8, Lcom/hozonauto/sr/unity/data/UnityConfig;->vehicleType:I

    goto :goto_1

    .line 368
    :cond_2
    :goto_0
    sput v9, Lcom/hozonauto/sr/unity/data/UnityConfig;->vehicleType:I

    .line 373
    :goto_1
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v5

    const/4 v6, 0x6

    if-eqz v5, :cond_5

    if-eqz v2, :cond_4

    if-eq v2, v4, :cond_4

    if-ne v2, v3, :cond_3

    goto :goto_2

    .line 380
    :cond_3
    sput v6, Lcom/hozonauto/sr/unity/data/UnityConfig;->vehicleType:I

    goto :goto_3

    :cond_4
    :goto_2
    const/4 v5, 0x7

    .line 377
    sput v5, Lcom/hozonauto/sr/unity/data/UnityConfig;->vehicleType:I

    .line 385
    :cond_5
    :goto_3
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40()Z

    move-result v5

    if-nez v5, :cond_a

    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp41()Z

    move-result v5

    if-eqz v5, :cond_6

    goto :goto_4

    .line 399
    :cond_6
    invoke-static {}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->getEyebrowsByInt()I

    move-result v5

    if-ne v0, v9, :cond_8

    if-nez v5, :cond_7

    .line 404
    sget-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->EP36_WINGSPAN:Ljava/lang/String;

    goto :goto_6

    .line 406
    :cond_7
    sget-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->EP36_WINGSPAN_NOEYEBROW:Ljava/lang/String;

    goto :goto_6

    :cond_8
    if-nez v5, :cond_9

    .line 413
    sget-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->EP36_NORMAL:Ljava/lang/String;

    goto :goto_6

    .line 415
    :cond_9
    sget-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->EP36_NORMAL_NOEYEBROW:Ljava/lang/String;

    goto :goto_6

    :cond_a
    :goto_4
    if-ne v0, v9, :cond_b

    .line 388
    sget-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->EP40_WINGSPAN:Ljava/lang/String;

    goto :goto_6

    :cond_b
    if-eqz v2, :cond_d

    if-eq v2, v4, :cond_d

    if-ne v2, v3, :cond_c

    goto :goto_5

    .line 395
    :cond_c
    sget-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->EP40_SIQU:Ljava/lang/String;

    goto :goto_6

    .line 392
    :cond_d
    :goto_5
    sget-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->EP40_ZENGCHENG:Ljava/lang/String;

    .line 420
    :goto_6
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp41()Z

    move-result v5

    if-eqz v5, :cond_10

    if-eqz v2, :cond_f

    if-eq v2, v4, :cond_f

    if-ne v2, v3, :cond_e

    goto :goto_7

    .line 424
    :cond_e
    sget-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->EP41_CHUNDIAN:Ljava/lang/String;

    goto :goto_8

    .line 422
    :cond_f
    :goto_7
    sget-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->EP41_ZENGCHENG:Ljava/lang/String;

    .line 427
    :cond_10
    :goto_8
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v5

    if-eqz v5, :cond_13

    if-eqz v2, :cond_12

    if-eq v2, v4, :cond_12

    if-ne v2, v3, :cond_11

    goto :goto_9

    .line 434
    :cond_11
    sget-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->EP32_CHUNDIAN:Ljava/lang/String;

    goto :goto_a

    .line 431
    :cond_12
    :goto_9
    sget-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->EP32_ZENGCHENG:Ljava/lang/String;

    .line 437
    :cond_13
    :goto_a
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp36()Z

    move-result v2

    if-eqz v2, :cond_14

    if-ne v1, v6, :cond_14

    .line 439
    sget-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->EP36_M01:Ljava/lang/String;

    .line 442
    :cond_14
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "after adjust vehicleType = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CarConfig"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 443
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->vehicleType:I

    return-void
.end method

.method static synthetic lambda$handleUnityReceiveMessage$0()V
    .locals 1

    .line 208
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendSkinData2Unity()V

    return-void
.end method

.method static synthetic lambda$handleUnityReceiveMessage$1()V
    .locals 1

    .line 211
    invoke-static {}, Lcom/hozonauto/sr/view/UnityViewHelper;->getInstance()Lcom/hozonauto/sr/view/UnityViewHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/sr/view/UnityViewHelper;->unityBind()V

    return-void
.end method

.method static synthetic lambda$handleUnityReceiveMessage$2()V
    .locals 1

    .line 220
    invoke-static {}, Lcom/hozonauto/sr/view/UnityViewHelper;->getInstance()Lcom/hozonauto/sr/view/UnityViewHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/sr/view/UnityViewHelper;->hideUnityFrameBg()V

    return-void
.end method


# virtual methods
.method public canSendData2Unity()Z
    .locals 1

    .line 481
    iget-boolean v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mIsUnityPaused:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mCurrSrStatus:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public handleUnityReceiveMessage(Ljava/lang/String;)V
    .locals 7

    .line 185
    sget-object v0, Lcom/hozonauto/sr/util/SrUnityHelper;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleUnityReceiveMessage params: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 186
    const-class v0, Lcom/hozonauto/bridge/bean/CarSettingData;

    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/utils/XNGsonUtils;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/bridge/bean/CarSettingData;

    if-nez v0, :cond_0

    return-void

    .line 190
    :cond_0
    iget-object v1, v0, Lcom/hozonauto/bridge/bean/CarSettingData;->action:Ljava/lang/String;

    .line 191
    invoke-static {v1}, Lcom/hozonauto/commonbase/res/utils/StringUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    const/4 v2, -0x1

    .line 192
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v3

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    sparse-switch v3, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v3, "LISTEN_SIGNAL"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v2, 0x0

    goto :goto_0

    :sswitch_1
    const-string v3, "LOADING_STATE"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move v2, v6

    goto :goto_0

    :sswitch_2
    const-string v3, "BURIED_POINT"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move v2, v5

    goto :goto_0

    :sswitch_3
    const-string v3, "SHOW_STATE"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move v2, v4

    :cond_1
    :goto_0
    if-eqz v2, :cond_5

    const-string v1, "1"

    if-eq v2, v6, :cond_4

    if-eq v2, v5, :cond_3

    if-eq v2, v4, :cond_2

    goto/16 :goto_1

    .line 219
    :cond_2
    iget-object p1, v0, Lcom/hozonauto/bridge/bean/CarSettingData;->value:Ljava/lang/String;

    invoke-static {p1}, Lcom/hozonauto/commonbase/res/utils/StringUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6

    iget-object p1, v0, Lcom/hozonauto/bridge/bean/CarSettingData;->value:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 220
    sget-object p1, Lcom/hozonauto/sr/util/-$$Lambda$SrUnityHelper$b0Wr-F5coVH0M4Rn85cH3Nm7CfM;->INSTANCE:Lcom/hozonauto/sr/util/-$$Lambda$SrUnityHelper$b0Wr-F5coVH0M4Rn85cH3Nm7CfM;

    invoke-static {p1}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;)V

    goto :goto_1

    .line 215
    :cond_3
    const-class v0, Lcom/hozonauto/sr/bean/BuriedPointData;

    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/utils/XNGsonUtils;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/sr/bean/BuriedPointData;

    .line 216
    invoke-static {p1}, Lcom/hozonauto/sr/util/BuriedPointUtils;->buildSRPointData(Lcom/hozonauto/sr/bean/BuriedPointData;)V

    goto :goto_1

    .line 201
    :cond_4
    iget-object p1, v0, Lcom/hozonauto/bridge/bean/CarSettingData;->value:Ljava/lang/String;

    invoke-static {p1}, Lcom/hozonauto/commonbase/res/utils/StringUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6

    iget-object p1, v0, Lcom/hozonauto/bridge/bean/CarSettingData;->value:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 202
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object p1

    invoke-virtual {p1, v6}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->setUnityStatus(Z)V

    .line 203
    iput-boolean v6, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->isUnityInitFinished:Z

    .line 204
    invoke-virtual {p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->setLicensePlate()V

    .line 205
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getVcData()V

    .line 207
    sget-object p1, Lcom/hozonauto/sr/util/-$$Lambda$SrUnityHelper$rfMOqiDTd9zpRglQBNtJ4TCgNqE;->INSTANCE:Lcom/hozonauto/sr/util/-$$Lambda$SrUnityHelper$rfMOqiDTd9zpRglQBNtJ4TCgNqE;

    const-wide/16 v0, 0x5dc

    invoke-static {p1, v0, v1}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;J)V

    .line 210
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->changeUnity()V

    .line 211
    sget-object p1, Lcom/hozonauto/sr/util/-$$Lambda$SrUnityHelper$-oY6TWgpV0ClP2UwN4eS44oDhY4;->INSTANCE:Lcom/hozonauto/sr/util/-$$Lambda$SrUnityHelper$-oY6TWgpV0ClP2UwN4eS44oDhY4;

    invoke-static {p1}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V

    goto :goto_1

    .line 194
    :cond_5
    iget-object p1, v0, Lcom/hozonauto/bridge/bean/CarSettingData;->value:Ljava/lang/String;

    .line 195
    const-class v0, Lcom/hozonauto/sr/bean/SignalBean;

    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/utils/XNGsonUtils;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/sr/bean/SignalBean;

    .line 196
    iget-object p1, p1, Lcom/hozonauto/sr/bean/SignalBean;->signalIds:[Ljava/lang/String;

    .line 197
    invoke-static {p1}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p1

    sget-object v0, Lcom/hozonauto/sr/util/-$$Lambda$wddj3-hVVrg0MkscpMtYt3BzY8Y;->INSTANCE:Lcom/hozonauto/sr/util/-$$Lambda$wddj3-hVVrg0MkscpMtYt3BzY8Y;

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object p1

    .line 198
    invoke-static {}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->getInstance()Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->setAdasIds([I)V

    :cond_6
    :goto_1
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x6960ef51 -> :sswitch_3
        -0x59b88a66 -> :sswitch_2
        0x211a578e -> :sswitch_1
        0x3f132020 -> :sswitch_0
    .end sparse-switch
.end method

.method public init()V
    .locals 2

    .line 110
    invoke-static {}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->getInstance()Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->addListener()V

    .line 111
    invoke-virtual {p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->registerListenerForLicense()V

    .line 112
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object v0

    new-instance v1, Lcom/hozonauto/sr/util/SrUnityHelper$1;

    invoke-direct {v1, p0}, Lcom/hozonauto/sr/util/SrUnityHelper$1;-><init>(Lcom/hozonauto/sr/util/SrUnityHelper;)V

    invoke-virtual {v0, v1}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->setUnityTypeChangeListener(Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$UnityTypeChangeListener;)V

    .line 126
    new-instance v0, Lcom/hozonauto/sr/util/SrUnityHelper$2;

    invoke-direct {v0, p0}, Lcom/hozonauto/sr/util/SrUnityHelper$2;-><init>(Lcom/hozonauto/sr/util/SrUnityHelper;)V

    invoke-virtual {p0, v0}, Lcom/hozonauto/sr/util/SrUnityHelper;->initADASService(Lcom/hozonauto/commonbase/carservice/adas/ADASListener;)V

    return-void
.end method

.method public initADASService(Lcom/hozonauto/commonbase/carservice/adas/ADASListener;)V
    .locals 1

    .line 139
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->getInstance()Lcom/hozonauto/commonbase/carservice/adas/ADASService;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->init()V

    .line 140
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->getInstance()Lcom/hozonauto/commonbase/carservice/adas/ADASService;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->addListeners(Lcom/hozonauto/commonbase/carservice/adas/ADASListener;)V

    return-void
.end method

.method public isInit()Z
    .locals 1

    .line 249
    iget-boolean v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->isUnityInitFinished:Z

    return v0
.end method

.method public onDestroy()V
    .locals 2

    .line 154
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->licenceContentObserver:Lcom/hozonauto/sr/util/SrUnityHelper$LicenceContentObserver;

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 155
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->licenceContentObserver:Lcom/hozonauto/sr/util/SrUnityHelper$LicenceContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 157
    :cond_0
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->getInstance()Lcom/hozonauto/commonbase/carservice/adas/ADASService;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->stopObserve()V

    .line 158
    invoke-static {}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->getInstance()Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->onDestroy()V

    return-void
.end method

.method public registerListenerForLicense()V
    .locals 4

    .line 147
    new-instance v0, Lcom/hozonauto/sr/util/SrUnityHelper$LicenceContentObserver;

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    invoke-direct {v0, p0, v1}, Lcom/hozonauto/sr/util/SrUnityHelper$LicenceContentObserver;-><init>(Lcom/hozonauto/sr/util/SrUnityHelper;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->licenceContentObserver:Lcom/hozonauto/sr/util/SrUnityHelper$LicenceContentObserver;

    .line 148
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 149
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

    :cond_0
    return-void
.end method

.method protected sendCarPortToUnity(B[F)V
    .locals 1

    .line 349
    new-instance v0, Lcom/hozonauto/sr/unity/data/AndroidSlotData;

    invoke-direct {v0, p1, p2}, Lcom/hozonauto/sr/unity/data/AndroidSlotData;-><init>(B[F)V

    .line 350
    new-instance p1, Lcom/hozonauto/bridge/bean/CarMapData;

    invoke-direct {p1}, Lcom/hozonauto/bridge/bean/CarMapData;-><init>()V

    const-string p2, "SLOT_DATA"

    .line 351
    iput-object p2, p1, Lcom/hozonauto/bridge/bean/CarMapData;->action:Ljava/lang/String;

    .line 352
    iput-object v0, p1, Lcom/hozonauto/bridge/bean/CarMapData;->slotData:Lcom/hozonauto/sr/unity/data/AndroidSlotData;

    .line 353
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object p2

    const-string v0, "SR"

    invoke-virtual {p2, v0, p1}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Unity(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public sendCarPropertyValue(Landroid/car/hardware/CarPropertyValue;)V
    .locals 4

    .line 310
    invoke-virtual {p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->isInit()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 313
    :cond_0
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v0

    .line 314
    iget-object v1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->carPortIdList:Ljava/util/ArrayList;

    if-eqz v1, :cond_1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 315
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [F

    .line 316
    iget-object v1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->carPortIdList:Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    int-to-byte v0, v0

    .line 317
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

    .line 318
    invoke-virtual {p0, v0, p1}, Lcom/hozonauto/sr/util/SrUnityHelper;->sendCarPortToUnity(B[F)V

    goto :goto_1

    .line 320
    :cond_1
    new-instance v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;

    invoke-direct {v1}, Lcom/hozonauto/sr/unity/data/CarAdasValue;-><init>()V

    .line 321
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 322
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mValue:Ljava/lang/String;

    goto :goto_0

    :cond_2
    const v2, 0x2140064e

    if-ne v0, v2, :cond_3

    const-string v0, "1"

    .line 325
    iput-object v0, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mValue:Ljava/lang/String;

    goto :goto_0

    .line 327
    :cond_3
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mValue:Ljava/lang/String;

    .line 330
    :goto_0
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getTimestamp()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mTimestamp:J

    .line 331
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v0

    iput v0, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mPropertyId:I

    .line 332
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getAreaId()I

    move-result v0

    iput v0, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mAreaId:I

    .line 333
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getStatus()I

    move-result p1

    iput p1, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mStatus:I

    iget v0, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mPropertyId:I
    iget-object p1, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mValue:Ljava/lang/String;
    invoke-static {v0, p1}, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->project(ILjava/lang/String;)Ljava/lang/String;
    move-result-object p1
    iput-object p1, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mValue:Ljava/lang/String;

    .line 335
    new-instance p1, Lcom/hozonauto/bridge/bean/CarMapData;

    invoke-direct {p1}, Lcom/hozonauto/bridge/bean/CarMapData;-><init>()V

    const-string v0, "ADAS_SIGNAL"

    .line 336
    iput-object v0, p1, Lcom/hozonauto/bridge/bean/CarMapData;->action:Ljava/lang/String;

    .line 337
    iput-object v1, p1, Lcom/hozonauto/bridge/bean/CarMapData;->canData:Lcom/hozonauto/sr/unity/data/CarAdasValue;

    .line 338
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object v0

    const-string v1, "SR"

    invoke-virtual {v0, v1, p1}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Unity(Ljava/lang/String;Ljava/lang/Object;)V

    :goto_1
    return-void
.end method

.method public sendFrameDropState(I)V
    .locals 3

    .line 259
    invoke-virtual {p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->isInit()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 262
    :cond_0
    sget-object v0, Lcom/hozonauto/sr/util/SrUnityHelper;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sendFrameDropState: multiState:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 263
    new-instance v0, Lcom/hozonauto/bridge/bean/CarMapData;

    invoke-direct {v0}, Lcom/hozonauto/bridge/bean/CarMapData;-><init>()V

    const-string v1, "ACTIVITY_STATE"

    .line 264
    iput-object v1, v0, Lcom/hozonauto/bridge/bean/CarMapData;->action:Ljava/lang/String;

    const/4 v1, 0x1

    if-ne p1, v1, :cond_1

    const-string p1, "1,1"

    goto :goto_0

    :cond_1
    const-string p1, "0,0"

    .line 265
    :goto_0
    iput-object p1, v0, Lcom/hozonauto/bridge/bean/CarMapData;->activityState:Ljava/lang/String;

    .line 266
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object p1

    const-string v1, "SR"

    invoke-virtual {p1, v1, v0}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Unity(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public sendSRData(Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;)V
    .locals 4

    monitor-enter p0

    const-wide/16 v2, -0x1

    :ribbon_try_start

    .line 485
    invoke-virtual {p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->isInit()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz p1, :ribbon_input

    const/4 v1, 0x1

    :ribbon_input
    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->ribbonBegin(ZZ)J

    move-result-wide v2

    if-nez v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    if-nez p1, :cond_1

    monitor-exit p0

    return-void

    .line 491
    :cond_1
    invoke-direct {p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->sendRibbonDisplay()V

    iget-object v1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mEnvironmentData:Lcom/hozonauto/sr/unity/data/EnvironmentData;

    new-instance v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;

    invoke-direct {v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;-><init>()V

    invoke-virtual {v0, v1}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->inheritRibbonState(Lcom/hozonauto/sr/unity/data/EnvironmentData;)V

    iput-wide v2, v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonFrame:J

    iput-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mEnvironmentData:Lcom/hozonauto/sr/unity/data/EnvironmentData;

    .line 495
    :cond_2
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mEnvironmentData:Lcom/hozonauto/sr/unity/data/EnvironmentData;

    invoke-virtual {v0, p1}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->setEnvironmentData(Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;)V

    .line 496
    invoke-static {}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->getInstance()Lcom/hozonauto/sr/util/SrEnvDebugUtil;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->isEnvLogEnable()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 497
    iget-object p1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mEnvironmentData:Lcom/hozonauto/sr/unity/data/EnvironmentData;

    invoke-virtual {p1}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->printLog()V

    .line 499
    :cond_3
    new-instance p1, Lcom/hozonauto/bridge/bean/CarMapData;

    invoke-direct {p1}, Lcom/hozonauto/bridge/bean/CarMapData;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mSrData:Lcom/hozonauto/bridge/bean/CarMapData;

    .line 503
    :cond_4
    iget-object p1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mSrData:Lcom/hozonauto/bridge/bean/CarMapData;

    const-string v0, "ENVIRONMENT_DATA"

    iput-object v0, p1, Lcom/hozonauto/bridge/bean/CarMapData;->action:Ljava/lang/String;

    .line 504
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mEnvironmentData:Lcom/hozonauto/sr/unity/data/EnvironmentData;

    iput-object v0, p1, Lcom/hozonauto/bridge/bean/CarMapData;->envData:Lcom/hozonauto/sr/unity/data/EnvironmentData;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->ribbonSnapshot(I)V

    .line 505
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object p1

    iget-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mSrData:Lcom/hozonauto/bridge/bean/CarMapData;

    const-string v1, "SR"

    invoke-virtual {p1, v1, v0}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Unity(Ljava/lang/String;Ljava/lang/Object;)V

    :ribbon_try_end
    monitor-exit p0

    return-void

    .catchall {:ribbon_try_start .. :ribbon_try_end} :ribbon_failure

    :ribbon_failure
    move-exception v0

    const/4 v1, 0x5

    const/4 p1, 0x0

    invoke-static {v1, v2, v3, p1}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->ribbon(IJ[F)V

    monitor-exit p0

    throw v0
.end method

.method private sendRibbonDisplay()V
    .locals 5

    :display_start
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->pending()I
    move-result v0
    if-ltz v0, :display_done
    new-instance v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;
    invoke-direct {v1}, Lcom/hozonauto/sr/unity/data/CarAdasValue;-><init>()V
    const v2, 0x21400844
    iput v2, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mPropertyId:I
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    iput-object v2, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mValue:Ljava/lang/String;
    invoke-static {}, Ljava/lang/System;->nanoTime()J
    move-result-wide v2
    iput-wide v2, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mTimestamp:J
    new-instance v4, Lcom/hozonauto/bridge/bean/CarMapData;
    invoke-direct {v4}, Lcom/hozonauto/bridge/bean/CarMapData;-><init>()V
    const-string v2, "ADAS_SIGNAL"
    iput-object v2, v4, Lcom/hozonauto/bridge/bean/CarMapData;->action:Ljava/lang/String;
    iput-object v1, v4, Lcom/hozonauto/bridge/bean/CarMapData;->canData:Lcom/hozonauto/sr/unity/data/CarAdasValue;
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;
    move-result-object v1
    const-string v2, "SR"
    invoke-virtual {v1, v2, v4}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Unity(Ljava/lang/String;Ljava/lang/Object;)V
    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->submitted(I)V
    :display_end
    goto :display_done
    .catch Ljava/lang/RuntimeException; {:display_start .. :display_end} :display_failure
    .catch Ljava/lang/LinkageError; {:display_start .. :display_end} :display_failure
    :display_failure
    move-exception v0
    const/4 v0, 0x5
    const-wide/16 v1, -0x1
    const/4 v3, 0x0
    invoke-static {v0, v1, v2, v3}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->ribbon(IJ[F)V
    :display_done
    return-void
.end method

.method public sendTouchEnableState(Ljava/lang/String;)V
    .locals 2

    .line 452
    new-instance v0, Lcom/hozonauto/bridge/bean/CarMapData;

    invoke-direct {v0}, Lcom/hozonauto/bridge/bean/CarMapData;-><init>()V

    const-string v1, "UNITY_TOUCH_ENABLE_STATE"

    .line 453
    iput-object v1, v0, Lcom/hozonauto/bridge/bean/CarMapData;->action:Ljava/lang/String;

    .line 454
    iput-object p1, v0, Lcom/hozonauto/bridge/bean/CarMapData;->touchEnableState:Ljava/lang/String;

    .line 455
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object p1

    const-string v1, "SR"

    invoke-virtual {p1, v1, v0}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Unity(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public setApaCanSignalListener(Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$ApaCanSignalListener;)V
    .locals 1

    .line 509
    invoke-static {}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->getInstance()Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->setApaCanSignalListener(Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$ApaCanSignalListener;)V

    return-void
.end method

.method public setCanSignalListener(Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$SendCanSignalListener;)V
    .locals 1

    .line 513
    invoke-static {}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->getInstance()Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->setSendCanSignalListener(Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$SendCanSignalListener;)V

    return-void
.end method

.method public setCurrSrStatus(Z)V
    .locals 0

    .line 470
    iput-boolean p1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mCurrSrStatus:Z

    .line 471
    invoke-virtual {p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->canSendData2Unity()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 472
    invoke-static {}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->getInstance()Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->reSendSRLastCan2Unity()V

    :cond_0
    return-void
.end method

.method public setDayNightMode(Z)V
    .locals 3

    .line 293
    invoke-virtual {p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->isInit()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 296
    :cond_0
    sget-object v0, Lcom/hozonauto/sr/util/SrUnityHelper;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setDayNightMode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 297
    new-instance v0, Lcom/hozonauto/bridge/bean/CarMapData;

    invoke-direct {v0}, Lcom/hozonauto/bridge/bean/CarMapData;-><init>()V

    .line 301
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/commonbase/res/theme/ThemesUtil;->isLassieMode(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "lassie"

    goto :goto_0

    :cond_1
    const-string v1, "default"

    :goto_0
    const-string v2, "DAY_MODE"

    .line 304
    iput-object v2, v0, Lcom/hozonauto/bridge/bean/CarMapData;->action:Ljava/lang/String;

    .line 305
    new-instance v2, Lcom/hozonauto/sr/unity/data/DayMode;

    if-eqz p1, :cond_2

    const-string p1, "0"

    goto :goto_1

    :cond_2
    const-string p1, "1"

    :goto_1
    invoke-direct {v2, p1, v1}, Lcom/hozonauto/sr/unity/data/DayMode;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v2, v0, Lcom/hozonauto/bridge/bean/CarMapData;->dayMode:Lcom/hozonauto/sr/unity/data/DayMode;

    .line 306
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object p1

    const-string v1, "SR"

    invoke-virtual {p1, v1, v0}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Unity(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public setLicensePlate()V
    .locals 1

    .line 228
    new-instance v0, Lcom/hozonauto/sr/util/SrUnityHelper$3;

    invoke-direct {v0, p0}, Lcom/hozonauto/sr/util/SrUnityHelper$3;-><init>(Lcom/hozonauto/sr/util/SrUnityHelper;)V

    invoke-static {v0}, Lcom/hozonauto/commonbase/task/TaskProxy;->postBackgroundTask(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setTbtStatus(Z)V
    .locals 2

    .line 517
    new-instance v0, Lcom/hozonauto/bridge/bean/CarMapData;

    invoke-direct {v0}, Lcom/hozonauto/bridge/bean/CarMapData;-><init>()V

    const-string v1, "TBT_STATUS"

    .line 518
    iput-object v1, v0, Lcom/hozonauto/bridge/bean/CarMapData;->action:Ljava/lang/String;

    if-eqz p1, :cond_0

    const-string p1, "1"

    goto :goto_0

    :cond_0
    const-string p1, "0"

    .line 519
    :goto_0
    iput-object p1, v0, Lcom/hozonauto/bridge/bean/CarMapData;->tbtStatus:Ljava/lang/String;

    .line 520
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object p1

    const-string v1, "SR"

    invoke-virtual {p1, v1, v0}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Unity(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public setUnityPaused(Z)V
    .locals 0

    .line 463
    iput-boolean p1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mIsUnityPaused:Z

    .line 464
    invoke-virtual {p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->canSendData2Unity()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 465
    invoke-static {}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->getInstance()Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->reSendSRLastCan2Unity()V

    :cond_0
    return-void
.end method
