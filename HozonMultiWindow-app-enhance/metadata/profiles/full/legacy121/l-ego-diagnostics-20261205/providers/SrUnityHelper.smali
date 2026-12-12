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

    .line 359
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v0

    const/4 v1, -0x1

    const-string v2, "ro.hozon.car.door.open.type"

    invoke-static {v0, v2, v1}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->getInt(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 361
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v2

    const-string v3, "ro.hozon.car.wheeldrive.type"

    invoke-static {v2, v3, v1}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->getInt(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 362
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v3

    const-string v4, "ro.hozon.car.tire.specs"

    invoke-static {v3, v4, v1}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->getInt(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1
    # ego_probe_begin
    :ego_probe_variant121_start
    invoke-static {v0, v2, v1}, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->variant121(III)V
    :ego_probe_variant121_end
    .catch Ljava/lang/Throwable; {:ego_probe_variant121_start .. :ego_probe_variant121_end} :ego_probe_variant121_caught
    goto :ego_probe_variant121_done
    :ego_probe_variant121_caught
    goto :ego_probe_variant121_done
    :ego_probe_variant121_done
    # ego_probe_end

    .line 363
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

    .line 364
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

    .line 366
    sput v5, Lcom/hozonauto/sr/unity/data/UnityConfig;->vehicleType:I

    goto :goto_1

    :cond_0
    if-eqz v2, :cond_2

    if-eq v2, v4, :cond_2

    if-ne v2, v3, :cond_1

    goto :goto_0

    .line 371
    :cond_1
    sput v8, Lcom/hozonauto/sr/unity/data/UnityConfig;->vehicleType:I

    goto :goto_1

    .line 369
    :cond_2
    :goto_0
    sput v9, Lcom/hozonauto/sr/unity/data/UnityConfig;->vehicleType:I

    .line 374
    :goto_1
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v5

    const/4 v6, 0x6

    if-eqz v5, :cond_5

    if-eqz v2, :cond_4

    if-eq v2, v4, :cond_4

    if-ne v2, v3, :cond_3

    goto :goto_2

    .line 381
    :cond_3
    sput v6, Lcom/hozonauto/sr/unity/data/UnityConfig;->vehicleType:I

    goto :goto_3

    :cond_4
    :goto_2
    const/4 v5, 0x7

    .line 378
    sput v5, Lcom/hozonauto/sr/unity/data/UnityConfig;->vehicleType:I

    .line 386
    :cond_5
    :goto_3
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40()Z

    move-result v5

    if-nez v5, :cond_a

    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp41()Z

    move-result v5

    if-eqz v5, :cond_6

    goto :goto_4

    .line 400
    :cond_6
    invoke-static {}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->getEyebrowsByInt()I

    move-result v5

    if-ne v0, v9, :cond_8

    if-nez v5, :cond_7

    .line 405
    sget-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->EP36_WINGSPAN:Ljava/lang/String;

    goto :goto_6

    .line 407
    :cond_7
    sget-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->EP36_WINGSPAN_NOEYEBROW:Ljava/lang/String;

    goto :goto_6

    :cond_8
    if-nez v5, :cond_9

    .line 414
    sget-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->EP36_NORMAL:Ljava/lang/String;

    goto :goto_6

    .line 416
    :cond_9
    sget-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->EP36_NORMAL_NOEYEBROW:Ljava/lang/String;

    goto :goto_6

    :cond_a
    :goto_4
    if-ne v0, v9, :cond_b

    .line 389
    sget-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->EP40_WINGSPAN:Ljava/lang/String;

    goto :goto_6

    :cond_b
    if-eqz v2, :cond_d

    if-eq v2, v4, :cond_d

    if-ne v2, v3, :cond_c

    goto :goto_5

    .line 396
    :cond_c
    sget-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->EP40_SIQU:Ljava/lang/String;

    goto :goto_6

    .line 393
    :cond_d
    :goto_5
    sget-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->EP40_ZENGCHENG:Ljava/lang/String;

    .line 421
    :goto_6
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp41()Z

    move-result v5

    if-eqz v5, :cond_10

    if-eqz v2, :cond_f

    if-eq v2, v4, :cond_f

    if-ne v2, v3, :cond_e

    goto :goto_7

    .line 425
    :cond_e
    sget-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->EP41_CHUNDIAN:Ljava/lang/String;

    goto :goto_8

    .line 423
    :cond_f
    :goto_7
    sget-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->EP41_ZENGCHENG:Ljava/lang/String;

    .line 428
    :cond_10
    :goto_8
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v5

    if-eqz v5, :cond_13

    if-eqz v2, :cond_12

    if-eq v2, v4, :cond_12

    if-ne v2, v3, :cond_11

    goto :goto_9

    .line 435
    :cond_11
    sget-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->EP32_CHUNDIAN:Ljava/lang/String;

    goto :goto_a

    .line 432
    :cond_12
    :goto_9
    sget-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->EP32_ZENGCHENG:Ljava/lang/String;

    .line 438
    :cond_13
    :goto_a
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp36()Z

    move-result v2

    if-eqz v2, :cond_14

    if-ne v1, v6, :cond_14

    .line 440
    sget-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->EP36_M01:Ljava/lang/String;

    .line 443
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

    .line 444
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->vehicleType:I
    # ego_probe_begin
    :ego_probe_selected121_start
    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->selected121(I)V
    :ego_probe_selected121_end
    .catch Ljava/lang/Throwable; {:ego_probe_selected121_start .. :ego_probe_selected121_end} :ego_probe_selected121_caught
    goto :ego_probe_selected121_done
    :ego_probe_selected121_caught
    goto :ego_probe_selected121_done
    :ego_probe_selected121_done
    # ego_probe_end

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

    .line 482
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
    # vp_passive_f10
    invoke-direct {p0, v0}, Lcom/hozonauto/sr/util/SrUnityHelper;->sSrDisplayCallback(Ljava/lang/Object;)V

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
    # vp_passive_f10
    const/16 v1, 0x3
    invoke-direct {p0, v1}, Lcom/hozonauto/sr/util/SrUnityHelper;->sSrDisplay(I)V

    .line 204
    invoke-virtual {p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->setLicensePlate()V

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
    # ego_probe_begin
    :ego_probe_start121_start
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->start121(Ljava/lang/Object;)V
    :ego_probe_start121_end
    .catch Ljava/lang/Throwable; {:ego_probe_start121_start .. :ego_probe_start121_end} :ego_probe_start121_caught
    goto :ego_probe_start121_done
    :ego_probe_start121_caught
    goto :ego_probe_start121_done
    :ego_probe_start121_done
    # ego_probe_end
    # vp_passive_f10
    const/16 v0, 0x1
    invoke-direct {p0, v0}, Lcom/hozonauto/sr/util/SrUnityHelper;->sSrDisplay(I)V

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

    const/16 v0, 0x2
    invoke-direct {p0, v0}, Lcom/hozonauto/sr/util/SrUnityHelper;->sSrDisplay(I)V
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
    # ego_probe_begin
    :ego_probe_destroy121_start
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->destroy121(Ljava/lang/Object;)V
    :ego_probe_destroy121_end
    .catch Ljava/lang/Throwable; {:ego_probe_destroy121_start .. :ego_probe_destroy121_end} :ego_probe_destroy121_caught
    goto :ego_probe_destroy121_done
    :ego_probe_destroy121_caught
    goto :ego_probe_destroy121_done
    :ego_probe_destroy121_done
    # ego_probe_end
    # vp_passive_f10
    const/16 v0, 0x6
    invoke-direct {p0, v0}, Lcom/hozonauto/sr/util/SrUnityHelper;->sSrDisplay(I)V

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

    const/16 v0, 0x7
    invoke-direct {p0, v0}, Lcom/hozonauto/sr/util/SrUnityHelper;->sSrDisplay(I)V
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

    .line 350
    new-instance v0, Lcom/hozonauto/sr/unity/data/AndroidSlotData;

    invoke-direct {v0, p1, p2}, Lcom/hozonauto/sr/unity/data/AndroidSlotData;-><init>(B[F)V

    .line 351
    new-instance p1, Lcom/hozonauto/bridge/bean/CarMapData;

    invoke-direct {p1}, Lcom/hozonauto/bridge/bean/CarMapData;-><init>()V

    const-string p2, "SLOT_DATA"

    .line 352
    iput-object p2, p1, Lcom/hozonauto/bridge/bean/CarMapData;->action:Ljava/lang/String;

    .line 353
    iput-object v0, p1, Lcom/hozonauto/bridge/bean/CarMapData;->slotData:Lcom/hozonauto/sr/unity/data/AndroidSlotData;

    .line 354
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object p2

    const-string v0, "SR"

    invoke-virtual {p2, v0, p1}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Unity(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public sendCarPropertyValue(Landroid/car/hardware/CarPropertyValue;)V
    .locals 4
    # ego_probe_begin
    :ego_probe_ingress121_start
    invoke-static {p1}, Lcom/hozonauto/multiwindow/roadtest/EgoLightProbe;->ingress121(Landroid/car/hardware/CarPropertyValue;)V
    :ego_probe_ingress121_end
    .catch Ljava/lang/Throwable; {:ego_probe_ingress121_start .. :ego_probe_ingress121_end} :ego_probe_ingress121_caught
    goto :ego_probe_ingress121_done
    :ego_probe_ingress121_caught
    goto :ego_probe_ingress121_done
    :ego_probe_ingress121_done
    # ego_probe_end

    .line 311
    invoke-virtual {p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->isInit()Z

    move-result v0
    const/16 v1, 0x1c
    invoke-static {p1, v1, v0}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->event(Landroid/car/hardware/CarPropertyValue;II)V

    if-nez v0, :cond_0

    return-void

    .line 314
    :cond_0
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v0

    .line 315
    iget-object v1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->carPortIdList:Ljava/util/ArrayList;

    if-eqz v1, :cond_1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 316
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [F

    .line 317
    iget-object v1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->carPortIdList:Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    int-to-byte v0, v0

    .line 318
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

    .line 319
    invoke-virtual {p0, v0, p1}, Lcom/hozonauto/sr/util/SrUnityHelper;->sendCarPortToUnity(B[F)V

    goto :goto_1

    .line 321
    :cond_1
    new-instance v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;

    invoke-direct {v1}, Lcom/hozonauto/sr/unity/data/CarAdasValue;-><init>()V

    .line 322
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 323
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

    .line 326
    iput-object v0, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mValue:Ljava/lang/String;

    goto :goto_0

    .line 328
    :cond_3
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mValue:Ljava/lang/String;

    .line 331
    :goto_0
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getTimestamp()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mTimestamp:J

    .line 332
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v0

    iput v0, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mPropertyId:I

    .line 333
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getAreaId()I

    move-result v0

    iput v0, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mAreaId:I

    .line 334
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getStatus()I

    move-result p1

    iput p1, v1, Lcom/hozonauto/sr/unity/data/CarAdasValue;->mStatus:I

    .line 336
    new-instance p1, Lcom/hozonauto/bridge/bean/CarMapData;

    invoke-direct {p1}, Lcom/hozonauto/bridge/bean/CarMapData;-><init>()V

    const-string v0, "ADAS_SIGNAL"

    .line 337
    iput-object v0, p1, Lcom/hozonauto/bridge/bean/CarMapData;->action:Ljava/lang/String;

    .line 338
    iput-object v1, p1, Lcom/hozonauto/bridge/bean/CarMapData;->canData:Lcom/hozonauto/sr/unity/data/CarAdasValue;

    .line 339
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object v0

    const-string v1, "SR"

    const/16 v2, 0x1d
    invoke-static {v2, v1, p1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->bridge(ILjava/lang/String;Ljava/lang/Object;)V
    invoke-virtual {v0, v1, p1}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Unity(Ljava/lang/String;Ljava/lang/Object;)V
    const/16 v2, 0x1e
    invoke-static {v2, v1, p1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->bridge(ILjava/lang/String;Ljava/lang/Object;)V

    :goto_1
    return-void
.end method

.method public sendFrameDropState(I)V
    .locals 4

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

    const-string v2, "1,1"

    goto :goto_0

    :cond_1
    const-string v2, "0,0"

    .line 265
    :goto_0
    iput-object v2, v0, Lcom/hozonauto/bridge/bean/CarMapData;->activityState:Ljava/lang/String;

    .line 266
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object v2

    const-string v3, "SR"

    invoke-virtual {v2, v3, v0}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Unity(Ljava/lang/String;Ljava/lang/Object;)V

    .line 267
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object v0

    if-ne p1, v1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    iput-boolean v1, v0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->multiIsOnResume:Z

    return-void
.end method

.method public sendSRData(Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;)V
    .locals 5

    .line 486
    invoke-virtual {p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->isInit()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    return-void

    .line 492
    :cond_1
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mEnvironmentData:Lcom/hozonauto/sr/unity/data/EnvironmentData;

    if-nez v0, :cond_2

    .line 493
    new-instance v0, Lcom/hozonauto/sr/unity/data/EnvironmentData;

    invoke-direct {v0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mEnvironmentData:Lcom/hozonauto/sr/unity/data/EnvironmentData;

    .line 494
    sget-object v0, Lcom/hozonauto/sr/util/SrUnityHelper;->TAG:Ljava/lang/String;

    const-string v1, "new EnvironmentData one time"

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 496
    :cond_2
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mEnvironmentData:Lcom/hozonauto/sr/unity/data/EnvironmentData;

    invoke-virtual {v0, p1}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->setEnvironmentData(Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;)V

    invoke-static {v0}, Lcom/hozonauto/multiwindow/collection/NavCollector;->captureOutput(Ljava/lang/Object;)V

    .line 497
    invoke-static {}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->getInstance()Lcom/hozonauto/sr/util/SrEnvDebugUtil;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->isEnvLogEnable()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 498
    iget-object p1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mEnvironmentData:Lcom/hozonauto/sr/unity/data/EnvironmentData;

    invoke-virtual {p1}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->printLog()V

    .line 500
    :cond_3
    iget-object p1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mSrData:Lcom/hozonauto/bridge/bean/CarMapData;

    if-nez p1, :cond_4

    .line 501
    new-instance p1, Lcom/hozonauto/bridge/bean/CarMapData;

    invoke-direct {p1}, Lcom/hozonauto/bridge/bean/CarMapData;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mSrData:Lcom/hozonauto/bridge/bean/CarMapData;

    .line 502
    sget-object p1, Lcom/hozonauto/sr/util/SrUnityHelper;->TAG:Ljava/lang/String;

    const-string v0, "new CarMapData one time"

    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 504
    :cond_4
    iget-object p1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mSrData:Lcom/hozonauto/bridge/bean/CarMapData;

    const-string v0, "ENVIRONMENT_DATA"

    iput-object v0, p1, Lcom/hozonauto/bridge/bean/CarMapData;->action:Ljava/lang/String;

    .line 505
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mEnvironmentData:Lcom/hozonauto/sr/unity/data/EnvironmentData;

    iput-object v0, p1, Lcom/hozonauto/bridge/bean/CarMapData;->envData:Lcom/hozonauto/sr/unity/data/EnvironmentData;

    .line 506
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object p1

    iget-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mSrData:Lcom/hozonauto/bridge/bean/CarMapData;

    const-string v1, "SR"

    invoke-virtual {p1, v1, v0}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Unity(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/NavCollector;->sendReturned()V

    sget v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sPilotState:I

    sget-boolean v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sLccBandOn:Z

    sget v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNnpState:I

    sget-boolean v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNnpIconOn:Z

    const/4 v4, 0x2

    if-ne v2, v4, :cond_5

    goto :goto_0

    :cond_5
    if-ne v0, v4, :cond_6

    if-eqz v1, :cond_6

    goto :goto_0

    :cond_6
    const/4 v4, 0x3

    if-ne v2, v4, :cond_7

    if-eqz v3, :cond_7

    goto :goto_0

    :cond_7
    const/4 v4, 0x3

    if-ne v0, v4, :cond_8

    if-eqz v1, :cond_8

    if-eqz v3, :cond_8

    goto :goto_0

    :cond_8
    goto :goto_1

    :goto_0
    const-string v4, "2"

    invoke-static {v4}, Lcom/hozonauto/sr/util/SrUnityHelper;->sendNnpStateOverride(Ljava/lang/String;)V

    goto :goto_2

    :goto_1
    const-string v4, "0"

    invoke-static {v4}, Lcom/hozonauto/sr/util/SrUnityHelper;->sendNnpStateOverride(Ljava/lang/String;)V

    :goto_2

    return-void
.end method

.method public sendTouchEnableState(Ljava/lang/String;)V
    .locals 2

    .line 453
    new-instance v0, Lcom/hozonauto/bridge/bean/CarMapData;

    invoke-direct {v0}, Lcom/hozonauto/bridge/bean/CarMapData;-><init>()V

    const-string v1, "UNITY_TOUCH_ENABLE_STATE"

    .line 454
    iput-object v1, v0, Lcom/hozonauto/bridge/bean/CarMapData;->action:Ljava/lang/String;

    .line 455
    iput-object p1, v0, Lcom/hozonauto/bridge/bean/CarMapData;->touchEnableState:Ljava/lang/String;

    .line 456
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object p1

    const-string v1, "SR"

    invoke-virtual {p1, v1, v0}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Unity(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public setApaCanSignalListener(Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$ApaCanSignalListener;)V
    .locals 1

    .line 510
    invoke-static {}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->getInstance()Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->setApaCanSignalListener(Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$ApaCanSignalListener;)V

    return-void
.end method

.method public setCanSignalListener(Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$SendCanSignalListener;)V
    .locals 1

    .line 514
    invoke-static {}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->getInstance()Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->setSendCanSignalListener(Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$SendCanSignalListener;)V

    return-void
.end method

.method public setCurrSrStatus(Z)V
    .locals 1

    .line 471
    iput-boolean p1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mCurrSrStatus:Z
    # vp_passive_f10
    const/16 v0, 0x4
    invoke-direct {p0, v0}, Lcom/hozonauto/sr/util/SrUnityHelper;->sSrDisplay(I)V

    .line 472
    invoke-virtual {p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->canSendData2Unity()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 473
    invoke-static {}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->getInstance()Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->reSendSRLastCan2Unity()V

    :cond_0
    return-void
.end method

.method public setDayNightMode(Z)V
    .locals 3

    .line 294
    invoke-virtual {p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->isInit()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 297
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

    .line 298
    new-instance v0, Lcom/hozonauto/bridge/bean/CarMapData;

    invoke-direct {v0}, Lcom/hozonauto/bridge/bean/CarMapData;-><init>()V

    .line 302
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

    .line 305
    iput-object v2, v0, Lcom/hozonauto/bridge/bean/CarMapData;->action:Ljava/lang/String;

    .line 306
    new-instance v2, Lcom/hozonauto/sr/unity/data/DayMode;

    if-eqz p1, :cond_2

    const-string p1, "0"

    goto :goto_1

    :cond_2
    const-string p1, "1"

    :goto_1
    invoke-direct {v2, p1, v1}, Lcom/hozonauto/sr/unity/data/DayMode;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v2, v0, Lcom/hozonauto/bridge/bean/CarMapData;->dayMode:Lcom/hozonauto/sr/unity/data/DayMode;

    .line 307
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

    .line 518
    new-instance v0, Lcom/hozonauto/bridge/bean/CarMapData;

    invoke-direct {v0}, Lcom/hozonauto/bridge/bean/CarMapData;-><init>()V

    const-string v1, "TBT_STATUS"

    .line 519
    iput-object v1, v0, Lcom/hozonauto/bridge/bean/CarMapData;->action:Ljava/lang/String;

    if-eqz p1, :cond_0

    const-string p1, "1"

    goto :goto_0

    :cond_0
    const-string p1, "0"

    .line 520
    :goto_0
    iput-object p1, v0, Lcom/hozonauto/bridge/bean/CarMapData;->tbtStatus:Ljava/lang/String;

    .line 521
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object p1

    const-string v1, "SR"

    invoke-virtual {p1, v1, v0}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Unity(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public setUnityPaused(Z)V
    .locals 1

    .line 464
    iput-boolean p1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mIsUnityPaused:Z
    # vp_passive_f10
    const/16 v0, 0x5
    invoke-direct {p0, v0}, Lcom/hozonauto/sr/util/SrUnityHelper;->sSrDisplay(I)V

    .line 465
    invoke-virtual {p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->canSendData2Unity()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 466
    invoke-static {}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->getInstance()Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->reSendSRLastCan2Unity()V

    :cond_0
    return-void
.end method

.method private sSrDisplay(I)V
    .locals 3
    :try_start_sr
    iget-boolean v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->isUnityInitFinished:Z
    iget-boolean v1, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mIsUnityPaused:Z
    iget-boolean v2, p0, Lcom/hozonauto/sr/util/SrUnityHelper;->mCurrSrStatus:Z
    invoke-static {p0, v0, v1, v2, p1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->srState(Ljava/lang/Object;ZZZI)V
    :try_end_sr
    .catch Ljava/lang/Throwable; {:try_start_sr .. :try_end_sr} :catch_sr
    return-void
    :catch_sr
    move-exception v0
    return-void
.end method

.method private sSrDisplayCallback(Ljava/lang/Object;)V
    .locals 1
    :try_start_sr
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->srCallback(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_sr
    .catch Ljava/lang/Throwable; {:try_start_sr .. :try_end_sr} :catch_sr
    return-void
    :catch_sr
    move-exception v0
    return-void
.end method

.method public static sendNnpStateOverride(Ljava/lang/String;)V
    .locals 4

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLogGate(Ljava/lang/String;)V

    invoke-static {}, Lcom/hozonauto/sr/util/SrUnityHelper;->getInstance()Lcom/hozonauto/sr/util/SrUnityHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/sr/util/SrUnityHelper;->isInit()Z

    move-result v0

    if-eqz v0, :nnp_override_uninitialized

    if-eqz p0, :nnp_override_null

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

    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/NavCollector;->overrideReturned(Ljava/lang/String;)V

    const-string v0, "returned"
    invoke-static {v0, p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->sObserveNnpOverride(Ljava/lang/String;Ljava/lang/String;)V
    return-void

    :nnp_override_uninitialized
    const-string v0, "skipped_uninitialized"
    invoke-static {v0, p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->sObserveNnpOverride(Ljava/lang/String;Ljava/lang/String;)V
    return-void

    :nnp_override_null
    const-string v0, "skipped_null_value"
    invoke-static {v0, p0}, Lcom/hozonauto/sr/util/SrUnityHelper;->sObserveNnpOverride(Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method private static sObserveNnpOverride(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    :nnp_observe_try_start
    const-string v0, "nnp_override_boundary"
    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssTick(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :nnp_observe_return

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
    :nnp_observe_try_end
    .catch Ljava/lang/Throwable; {:nnp_observe_try_start .. :nnp_observe_try_end} :nnp_observe_catch

    :nnp_observe_return
    return-void

    :nnp_observe_catch
    move-exception v0
    return-void
.end method
