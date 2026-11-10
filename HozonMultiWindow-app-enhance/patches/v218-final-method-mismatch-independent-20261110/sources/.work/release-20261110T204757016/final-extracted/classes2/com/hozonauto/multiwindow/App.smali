.class public Lcom/hozonauto/multiwindow/App;
.super Lcom/hozonauto/commonbase/base/BaseApplication;
.source "App.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 43
    invoke-direct {p0}, Lcom/hozonauto/commonbase/base/BaseApplication;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/multiwindow/App;)V
    .registers 1

    .line 43
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/App;->delayRegister()V

    return-void
.end method

.method private delayRegister()V
    .registers 5

    .line 128
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 129
    new-instance v1, Lcom/hozonauto/multiwindow/App$2;

    invoke-direct {v1, p0}, Lcom/hozonauto/multiwindow/App$2;-><init>(Lcom/hozonauto/multiwindow/App;)V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method


# virtual methods
.method public getAppComponent()Lcom/hozonauto/commonbase/di/component/AppComponent;
    .registers 2
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method protected initCommon()V
    .registers 3

    .line 53
    invoke-super {p0}, Lcom/hozonauto/commonbase/base/BaseApplication;->initCommon()V

    .line 55
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->getInstance()Lcom/hozonauto/commonbase/utils/XNMmkvUtils;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->init(Landroid/content/Context;)V

    .line 56
    sget-object v0, Lcom/hozonauto/commonbase/sdk/config/NeSdkConfig$NeRoutePath;->HMI_LOG:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->init(ZLjava/lang/String;)V

    .line 57
    invoke-static {}, Lcom/hozonauto/commonbase/split/SplitUtil;->fetchMapFullScreenState()Z

    return-void
.end method

.method public onCreate()V
    .registers 5

    .line 63
    invoke-super {p0}, Lcom/hozonauto/commonbase/base/BaseApplication;->onCreate()V

    .line 64
    invoke-static {p0}, Lcom/hozonauto/commonbase/utils/CarConfig;->init(Landroid/content/Context;)V

    .line 65
    invoke-static {}, Lcom/hozonauto/widget/utils/WidgetLibManager;->getInstance()Lcom/hozonauto/widget/utils/WidgetLibManager;

    move-result-object v0

    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v1

    if-eqz v1, :cond_13

    const-string v1, "EP32"

    goto :goto_15

    :cond_13
    const-string v1, "EP36"

    :goto_15
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isParallelOutlet()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/widget/utils/WidgetLibManager;->setProjectName(Ljava/lang/String;Z)V

    .line 68
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v0, v1, p0}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->connect(Landroid/content/pm/PackageManager;Landroid/content/Context;)Z

    move-result v0

    .line 69
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CarServiceConnection connect:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SR_AppImpl"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v0

    new-instance v1, Lcom/hozonauto/multiwindow/App$1;

    invoke-direct {v1, p0}, Lcom/hozonauto/multiwindow/App$1;-><init>(Lcom/hozonauto/multiwindow/App;)V

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->addListener(Lcom/hozonauto/libs/carmanager/CarServiceListener;)Z

    .line 96
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isFaultEnable()Z

    move-result v0

    if-eqz v0, :cond_57

    .line 97
    invoke-static {}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->getInstance()Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->create(Landroid/content/Context;)V

    .line 100
    :cond_57
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "muitiWindowSrSize"

    invoke-static {v0, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 101
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCreate,SRSize="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "zzy"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 102
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_83

    const-string v0, "00"

    :cond_83
    const/4 v1, 0x1

    const/4 v3, 0x0

    .line 105
    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 106
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    if-ne v1, v0, :cond_91

    .line 108
    sput v3, Lcom/hozonauto/sr/unity/data/UnityConfig;->isBigCard:I

    .line 110
    :cond_91
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isParallelOutlet()Z

    move-result v0

    sput-boolean v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->isParalletOutlet:Z

    .line 111
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    sput-boolean v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->isCarSettingEnable:Z

    const-string v0, "prod"

    .line 112
    sput-object v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->API_HOST:Ljava/lang/String;

    .line 113
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCreate, UnityConfig.API_HOST="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/hozonauto/sr/unity/data/UnityConfig;->API_HOST:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 115
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->lidarType()I

    move-result v0

    sput v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->lidarType:I

    .line 116
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->hasPsd()Z

    move-result v0

    sput-boolean v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->isHasPsd:Z

    const-string v0, "DropdownDataHelper"

    .line 118
    invoke-virtual {p0, v0, v3}, Landroid/app/Application;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "ro.hozon.car.home.widget.num.default"

    .line 119
    invoke-static {v1, v3}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_d4

    .line 121
    sget v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->SMALL_CARD:I

    :cond_d4
    const-string v3, "cardSizeMode40"

    .line 123
    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    .line 124
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCreate,SplitConstraintLayout.isSmallCard="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
