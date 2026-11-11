.class public Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;
.super Ljava/lang/Object;
.source "MultiWindowDataManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$UnityTypeChangeListener;,
        Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$MultiWindowDataManagerHolder;
    }
.end annotation


# instance fields
.field private callbackHashMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/hozonauto/bridge/MultiWindowCallback;",
            ">;"
        }
    .end annotation
.end field

.field public isEnterOnPause:Z

.field private isOnResume:Z

.field private mCurrentWindow:Ljava/lang/String;

.field private mUnityInit:Z

.field public mUnityTypeChangeListener:Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$UnityTypeChangeListener;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->callbackHashMap:Ljava/util/HashMap;

    const/4 v0, 0x1

    .line 56
    iput-boolean v0, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->isOnResume:Z

    const/4 v0, 0x0

    .line 61
    iput-boolean v0, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->isEnterOnPause:Z

    .line 68
    invoke-direct {p0}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->registerBroadcast()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$1;)V
    .registers 2

    .line 30
    invoke-direct {p0}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;-><init>()V

    return-void
.end method

.method static synthetic access$002(Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;Z)Z
    .registers 2

    .line 30
    iput-boolean p1, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->isOnResume:Z

    return p1
.end method

.method static synthetic access$300(Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;)Ljava/util/HashMap;
    .registers 1

    .line 30
    iget-object p0, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->callbackHashMap:Ljava/util/HashMap;

    return-object p0
.end method

.method public static getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;
    .registers 1

    .line 98
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$MultiWindowDataManagerHolder;->access$100()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object v0

    return-object v0
.end method

.method private registerBroadcast()V
    .registers 4

    const-string v0, "MultiWindowDataManager"

    const-string v1, "registerBroadcast"

    .line 72
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "br.hozon.systemui.app_name"

    .line 75
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.action.screen.split"

    .line 76
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "hozon.action.LocalMedia_tab_changed"

    .line 77
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 78
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v1

    new-instance v2, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$1;

    invoke-direct {v2, p0}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$1;-><init>(Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;)V

    invoke-virtual {v1, v2, v0}, Landroid/app/Application;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method private sSrRequest(Ljava/lang/String;Ljava/lang/Object;)J
    .registers 5

    :try_start_0
    invoke-static {p0, p1, p2}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->srRequest(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)J

    move-result-wide v0
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_4} :catch_5

    return-wide v0

    :catch_5
    move-exception v0

    const-wide/16 v0, 0x0

    return-wide v0
.end method


# virtual methods
.method public addClientCallback(Ljava/lang/String;Lcom/hozonauto/bridge/MultiWindowCallback;)V
    .registers 4

    .line 181
    iget-object v0, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->callbackHashMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public changeUnity()V
    .registers 7

    .line 217
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "changeUnity  : mUnityInit==="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->mUnityInit:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " ,  isOnResume==="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->isOnResume:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " ,  isEnterOnPause==="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->isEnterOnPause:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MultiWindowDataManager"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 219
    iget-boolean v0, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->mUnityInit:Z

    if-eqz v0, :cond_c2

    iget-boolean v0, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->isEnterOnPause:Z

    if-eqz v0, :cond_36

    goto/16 :goto_c2

    .line 222
    :cond_36
    new-instance v0, Lcom/hozonauto/bridge/bean/CarSettingData;

    invoke-direct {v0}, Lcom/hozonauto/bridge/bean/CarSettingData;-><init>()V

    const-string v2, "switchwindow"

    .line 223
    iput-object v2, v0, Lcom/hozonauto/bridge/bean/CarSettingData;->action:Ljava/lang/String;

    .line 224
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp36()Z

    move-result v2

    const-string v3, "SR"

    const-string v4, "VehicleSetting"

    if-eqz v2, :cond_4c

    .line 226
    iput-object v4, v0, Lcom/hozonauto/bridge/bean/CarSettingData;->value:Ljava/lang/String;

    goto :goto_62

    .line 228
    :cond_4c
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getGearState()I

    move-result v2

    const/4 v5, 0x1

    if-eq v2, v5, :cond_60

    .line 230
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isSrEnable()Z

    move-result v2

    if-eqz v2, :cond_60

    .line 231
    iput-object v3, v0, Lcom/hozonauto/bridge/bean/CarSettingData;->value:Ljava/lang/String;

    goto :goto_62

    .line 233
    :cond_60
    iput-object v4, v0, Lcom/hozonauto/bridge/bean/CarSettingData;->value:Ljava/lang/String;

    .line 236
    :goto_62
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "changeUnity  :mCurrentWindow ===="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->mCurrentWindow:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "     ,go to Window==="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lcom/hozonauto/bridge/bean/CarSettingData;->value:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 237
    iget-object v2, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->mCurrentWindow:Ljava/lang/String;

    iget-object v4, v0, Lcom/hozonauto/bridge/bean/CarSettingData;->value:Ljava/lang/String;

    invoke-static {v2, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_8d

    return-void

    .line 240
    :cond_8d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "changeUnity  :json ===="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v4, Lcom/google/gson/Gson;

    invoke-direct {v4}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v4, v0}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "MultiWindow"

    .line 241
    invoke-virtual {p0, v1, v0}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Unity(Ljava/lang/String;Ljava/lang/Object;)V

    .line 244
    iget-object v1, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->mUnityTypeChangeListener:Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$UnityTypeChangeListener;

    if-eqz v1, :cond_be

    .line 245
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp36()Z

    move-result v2

    if-eqz v2, :cond_bb

    iget-object v3, v0, Lcom/hozonauto/bridge/bean/CarSettingData;->value:Ljava/lang/String;

    :cond_bb
    invoke-interface {v1, v3}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$UnityTypeChangeListener;->onChange(Ljava/lang/String;)V

    .line 247
    :cond_be
    iget-object v0, v0, Lcom/hozonauto/bridge/bean/CarSettingData;->value:Ljava/lang/String;

    iput-object v0, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->mCurrentWindow:Ljava/lang/String;

    :cond_c2
    :goto_c2
    return-void
.end method

.method public getVcData()V
    .registers 6

    .line 186
    new-instance v0, Lcom/hozonauto/bridge/bean/CarSettingData;

    invoke-direct {v0}, Lcom/hozonauto/bridge/bean/CarSettingData;-><init>()V

    const-string v1, "0x00102"

    .line 188
    iput-object v1, v0, Lcom/hozonauto/bridge/bean/CarSettingData;->action:Ljava/lang/String;

    .line 189
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->getVehicleType()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/hozonauto/bridge/bean/CarSettingData;->value:Ljava/lang/String;

    const-string v0, "VehicleSetting"

    const-string v1, "initVcData"

    .line 191
    invoke-virtual {p0, v0, v1}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Client(Ljava/lang/String;Ljava/lang/String;)V

    .line 193
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v1

    if-eqz v1, :cond_58

    .line 194
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v1

    const/4 v2, 0x1

    const-string v3, "ro.hozon.car.rearmirror.adjust"

    invoke-static {v1, v3, v2}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->getInt(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 195
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getVcData, rearmirror="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "zzy"

    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 196
    new-instance v3, Lcom/hozonauto/bridge/bean/CarSettingData;

    invoke-direct {v3}, Lcom/hozonauto/bridge/bean/CarSettingData;-><init>()V

    const-string v4, "0x10018"

    .line 197
    iput-object v4, v3, Lcom/hozonauto/bridge/bean/CarSettingData;->action:Ljava/lang/String;

    if-ne v1, v2, :cond_51

    const-string v1, "1"

    .line 199
    iput-object v1, v3, Lcom/hozonauto/bridge/bean/CarSettingData;->value:Ljava/lang/String;

    goto :goto_55

    :cond_51
    const-string v1, "0"

    .line 201
    iput-object v1, v3, Lcom/hozonauto/bridge/bean/CarSettingData;->value:Ljava/lang/String;

    .line 203
    :goto_55
    invoke-virtual {p0, v0, v3}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Unity(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_58
    return-void
.end method

.method public sendData2Client(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 140
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendData2Client  :source ===="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "---------sendMsg: msg:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MultiWindowDataManager"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_1e
    const-string v0, "VehicleSetting"

    .line 142
    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_58

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_58

    const-string v0, "action"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_58

    .line 143
    const-class v0, Lcom/hozonauto/bridge/bean/CarSettingData;

    invoke-static {p2, v0}, Lcom/hozonauto/commonbase/utils/XNGsonUtils;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/bridge/bean/CarSettingData;

    if-eqz v0, :cond_58

    .line 144
    iget-object v0, v0, Lcom/hozonauto/bridge/bean/CarSettingData;->action:Ljava/lang/String;

    const-string v2, "257"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_58

    const-string v0, "sendData2Client  ---------unity init suc"

    .line 146
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 149
    invoke-virtual {p0}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendSkinData2Unity()V

    .line 150
    invoke-virtual {p0}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getVcData()V
    :try_end_53
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_53} :catch_54

    goto :goto_58

    :catch_54
    move-exception v0

    .line 154
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 157
    :cond_58
    :goto_58
    new-instance v0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$3;

    invoke-direct {v0, p0, p1, p2}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$3;-><init>(Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/hozonauto/commonbase/task/TaskProxy;->postBackgroundTask(Ljava/lang/Runnable;)V

    return-void
.end method

.method public sendData2Unity(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 6

    .line 112
    new-instance v0, Lcom/google/gson/GsonBuilder;

    invoke-direct {v0}, Lcom/google/gson/GsonBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/google/gson/GsonBuilder;->serializeSpecialFloatingPointValues()Lcom/google/gson/GsonBuilder;

    invoke-virtual {v0}, Lcom/google/gson/GsonBuilder;->create()Lcom/google/gson/Gson;

    move-result-object v0

    .line 113
    invoke-virtual {v0, p2}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "SR"

    .line 114
    invoke-static {p1, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_19

    goto :goto_37

    .line 117
    :cond_19
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sendData2Unity  :source ===="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "---------sendMsg: msg:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MultiWindowDataManager"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    :goto_37
    new-instance v0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$2;

    invoke-direct {v0, p0, p1, p2}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$2;-><init>(Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-direct {p0, p1, p2}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sSrRequest(Ljava/lang/String;Ljava/lang/Object;)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$2;->sSrDiagnosticRequest:J

    invoke-static {v0}, Lcom/hozonauto/commonbase/task/TaskProxy;->postBackgroundTask(Ljava/lang/Runnable;)V

    const/16 v0, 0xa

    invoke-static {v0, v1, v2}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$2;->sSrBoundary(IJ)V

    return-void
.end method

.method public sendSkinData2Unity()V
    .registers 8

    .line 263
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v0

    const-string v1, "persist.sys.car_skin_mode"

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->get(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 264
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getCache = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MultiWindowDataManager"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 266
    invoke-static {}, Lcom/hozonauto/commonbase/res/theme/ThemesUtil;->isNightMode()Z

    move-result v1

    invoke-virtual {p0, v1}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->setDayNightMode(Z)V

    .line 267
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_ea

    .line 268
    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    .line 269
    const-class v3, Lcom/hozonauto/bridge/bean/SkinDataBean;

    invoke-virtual {v1, v0, v3}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/bridge/bean/SkinDataBean;

    .line 270
    invoke-virtual {v0}, Lcom/hozonauto/bridge/bean/SkinDataBean;->getType()Ljava/lang/String;

    move-result-object v1

    const/4 v3, -0x1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v4

    const/4 v5, 0x2

    const/4 v6, 0x1

    packed-switch v4, :pswitch_data_ec

    goto :goto_66

    :pswitch_49
    const-string v4, "3"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_66

    move v3, v5

    goto :goto_66

    :pswitch_53
    const-string v4, "2"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_66

    move v3, v6

    goto :goto_66

    :pswitch_5d
    const-string v4, "1"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_66

    const/4 v3, 0x0

    :cond_66
    :goto_66
    const-string v1, "0x20107"

    if-eqz v3, :cond_c0

    if-eq v3, v6, :cond_ae

    if-eq v3, v5, :cond_70

    goto/16 :goto_ea

    .line 281
    :cond_70
    invoke-virtual {v0}, Lcom/hozonauto/bridge/bean/SkinDataBean;->getCm()Ljava/lang/String;

    move-result-object v3

    .line 282
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_7e

    .line 283
    invoke-virtual {v0}, Lcom/hozonauto/bridge/bean/SkinDataBean;->getCustom()Ljava/lang/String;

    move-result-object v3

    .line 285
    :cond_7e
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getCache colorValue = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " getCm: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/hozonauto/bridge/bean/SkinDataBean;->getCm()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "  getCustom: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/hozonauto/bridge/bean/SkinDataBean;->getCustom()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 286
    invoke-virtual {p0, v1, v3}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->vcSendMsgToUnity(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_ea

    .line 278
    :cond_ae
    invoke-virtual {v0}, Lcom/hozonauto/bridge/bean/SkinDataBean;->getFestival()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "0x20108"

    invoke-virtual {p0, v1, v0}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->vcSendMsgToUnity(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_ea

    .line 272
    :cond_c0
    invoke-virtual {v0}, Lcom/hozonauto/bridge/bean/SkinDataBean;->getSelected()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->vcSendMsgToUnity(Ljava/lang/String;Ljava/lang/String;)V

    .line 273
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v0

    const-string v1, "persist.sys.car_skin_mode.name"

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->get(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 274
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getCache carName = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "0x20111"

    .line 275
    invoke-virtual {p0, v1, v0}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->vcSendMsgToUnity(Ljava/lang/String;Ljava/lang/String;)V

    :cond_ea
    :goto_ea
    return-void

    nop

    :pswitch_data_ec
    .packed-switch 0x31
        :pswitch_5d
        :pswitch_53
        :pswitch_49
    .end packed-switch
.end method

.method public setDayNightMode(Z)V
    .registers 5

    .line 315
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setDayNightMode: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MultiWindowDataManager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 316
    new-instance v0, Lcom/hozonauto/bridge/bean/CarMapData;

    invoke-direct {v0}, Lcom/hozonauto/bridge/bean/CarMapData;-><init>()V

    .line 320
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/commonbase/res/theme/ThemesUtil;->isLassieMode(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_28

    const-string v1, "lassie"

    goto :goto_2a

    :cond_28
    const-string v1, "default"

    :goto_2a
    const-string v2, "DAY_MODE"

    .line 323
    iput-object v2, v0, Lcom/hozonauto/bridge/bean/CarMapData;->action:Ljava/lang/String;

    .line 324
    new-instance v2, Lcom/hozonauto/sr/unity/data/DayMode;

    if-eqz p1, :cond_35

    const-string p1, "0"

    goto :goto_37

    :cond_35
    const-string p1, "1"

    :goto_37
    invoke-direct {v2, p1, v1}, Lcom/hozonauto/sr/unity/data/DayMode;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v2, v0, Lcom/hozonauto/bridge/bean/CarMapData;->dayMode:Lcom/hozonauto/sr/unity/data/DayMode;

    .line 325
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object p1

    const-string v1, "SR"

    invoke-virtual {p1, v1, v0}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Unity(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public setUnityStatus(Z)V
    .registers 2

    .line 130
    iput-boolean p1, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->mUnityInit:Z

    return-void
.end method

.method public setUnityTypeChangeListener(Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$UnityTypeChangeListener;)V
    .registers 2

    .line 333
    iput-object p1, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->mUnityTypeChangeListener:Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$UnityTypeChangeListener;

    return-void
.end method

.method public vcSendMsgToUnity(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    const-string v0, "MultiWindowDataManager"

    .line 299
    :try_start_2
    new-instance v1, Lcom/hozonauto/bridge/bean/CarSettingData;

    invoke-direct {v1}, Lcom/hozonauto/bridge/bean/CarSettingData;-><init>()V

    .line 300
    iput-object p1, v1, Lcom/hozonauto/bridge/bean/CarSettingData;->action:Ljava/lang/String;

    .line 301
    iput-object p2, v1, Lcom/hozonauto/bridge/bean/CarSettingData;->value:Ljava/lang/String;

    .line 302
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "vcSendMsgToUnity info ===: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance p2, Lcom/google/gson/Gson;

    invoke-direct {p2}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {p2, v1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string p1, "VehicleSetting"

    .line 303
    invoke-virtual {p0, p1, v1}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Unity(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2d} :catch_2e

    goto :goto_47

    :catch_2e
    move-exception p1

    .line 305
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Exception msg = "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_47
    return-void
.end method
