.class public Lcom/hozonauto/commonbase/carservice/adas/ADASService;
.super Ljava/lang/Object;
.source "ADASService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/commonbase/carservice/adas/ADASService$Holder;
    }
.end annotation


# instance fields
.field private final listeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hozonauto/commonbase/carservice/adas/ADASListener;",
            ">;"
        }
    .end annotation
.end field

.field private mAdasProxy:Lap_datatype_package/ics/si_adasdataservice/v0/proxy/SI_ADASdataServiceProxy;

.field private mIsInit:Z

.field private final mLock:Ljava/lang/Object;

.field private mSubscribeState:I
    .annotation build Landroidx/annotation/GuardedBy;
        value = "mLock"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 33
    iput-object v0, p0, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->mAdasProxy:Lap_datatype_package/ics/si_adasdataservice/v0/proxy/SI_ADASdataServiceProxy;

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->listeners:Ljava/util/List;

    const/4 v0, 0x1

    .line 36
    iput v0, p0, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->mSubscribeState:I

    .line 38
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->mLock:Ljava/lang/Object;

    return-void
.end method

.method static synthetic access$100(Lcom/hozonauto/commonbase/carservice/adas/ADASService;[Ljava/lang/String;)I
    .registers 2

    .line 25
    invoke-direct {p0, p1}, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->checkResult([Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$200(Lcom/hozonauto/commonbase/carservice/adas/ADASService;)Lap_datatype_package/ics/si_adasdataservice/v0/proxy/SI_ADASdataServiceProxy;
    .registers 1

    .line 25
    iget-object p0, p0, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->mAdasProxy:Lap_datatype_package/ics/si_adasdataservice/v0/proxy/SI_ADASdataServiceProxy;

    return-object p0
.end method

.method static synthetic access$202(Lcom/hozonauto/commonbase/carservice/adas/ADASService;Lap_datatype_package/ics/si_adasdataservice/v0/proxy/SI_ADASdataServiceProxy;)Lap_datatype_package/ics/si_adasdataservice/v0/proxy/SI_ADASdataServiceProxy;
    .registers 2

    .line 25
    iput-object p1, p0, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->mAdasProxy:Lap_datatype_package/ics/si_adasdataservice/v0/proxy/SI_ADASdataServiceProxy;

    return-object p1
.end method

.method static synthetic access$300(Lcom/hozonauto/commonbase/carservice/adas/ADASService;)Ljava/lang/Object;
    .registers 1

    .line 25
    iget-object p0, p0, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$400(Lcom/hozonauto/commonbase/carservice/adas/ADASService;)I
    .registers 1

    .line 25
    iget p0, p0, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->mSubscribeState:I

    return p0
.end method

.method static synthetic access$402(Lcom/hozonauto/commonbase/carservice/adas/ADASService;I)I
    .registers 2

    .line 25
    iput p1, p0, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->mSubscribeState:I

    return p1
.end method

.method static synthetic access$500(Lcom/hozonauto/commonbase/carservice/adas/ADASService;)V
    .registers 1

    .line 25
    invoke-direct {p0}, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->subscribe()V

    return-void
.end method

.method static synthetic access$600(Lcom/hozonauto/commonbase/carservice/adas/ADASService;)Ljava/util/List;
    .registers 1

    .line 25
    iget-object p0, p0, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->listeners:Ljava/util/List;

    return-object p0
.end method

.method private checkResult([Ljava/lang/String;)I
    .registers 5

    .line 172
    array-length v0, p1

    if-lez v0, :cond_15

    const/4 v0, 0x0

    .line 173
    :goto_4
    array-length v1, p1

    if-ge v0, v1, :cond_15

    .line 174
    aget-object v1, p1, v0

    const-string v2, "1"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    return v0

    :cond_12
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_15
    const/4 p1, -0x1

    return p1
.end method

.method private findAdasDataService()V
    .registers 4

    .line 70
    new-instance v0, Lcom/hozonauto/commonbase/carservice/adas/ADASService$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/commonbase/carservice/adas/ADASService$1;-><init>(Lcom/hozonauto/commonbase/carservice/adas/ADASService;)V

    const-string v1, "zfADASService"

    const-string v2, "---- findAdasDataService():  StartFindService "

    .line 102
    invoke-static {v1, v2}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/help/SOAServiceHandlerThreadHelper;->getInstance()Lcom/hozonauto/commonbase/carservice/help/SOAServiceHandlerThreadHelper;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/commonbase/carservice/help/SOAServiceHandlerThreadHelper;->getLooper()Landroid/os/Looper;

    move-result-object v1

    const-string v2, "1"

    invoke-static {v2, v0, v1}, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/SI_ADASdataServiceProxy;->StartFindService(Ljava/lang/String;Lics/com/runtime/FindHandleCallback;Landroid/os/Looper;)Lics/com/runtime/FindHandle;

    return-void
.end method

.method public static getInstance()Lcom/hozonauto/commonbase/carservice/adas/ADASService;
    .registers 1

    .line 57
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/adas/ADASService$Holder;->access$000()Lcom/hozonauto/commonbase/carservice/adas/ADASService;

    move-result-object v0

    return-object v0
.end method

.method private subscribe()V
    .registers 3

    const-string v0, "zfADASService"

    const-string v1, "subscribe()"

    .line 111
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 112
    iget-object v1, p0, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->mAdasProxy:Lap_datatype_package/ics/si_adasdataservice/v0/proxy/SI_ADASdataServiceProxy;

    if-nez v1, :cond_11

    const-string v1, "ADAS proxy is null!"

    .line 113
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 116
    :cond_11
    iget-object v0, v1, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/SI_ADASdataServiceProxy;->ADASdataProperties_Field:Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;

    new-instance v1, Lcom/hozonauto/commonbase/carservice/adas/ADASService$2;

    invoke-direct {v1, p0}, Lcom/hozonauto/commonbase/carservice/adas/ADASService$2;-><init>(Lcom/hozonauto/commonbase/carservice/adas/ADASService;)V

    invoke-virtual {v0, v1}, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;->SetReceiveHandler(Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field$ADASdataProperties_FieldReceiveHandler;)V

    .line 131
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->mAdasProxy:Lap_datatype_package/ics/si_adasdataservice/v0/proxy/SI_ADASdataServiceProxy;

    iget-object v0, v0, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/SI_ADASdataServiceProxy;->ADASdataProperties_Field:Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;

    new-instance v1, Lcom/hozonauto/commonbase/carservice/adas/ADASService$3;

    invoke-direct {v1, p0}, Lcom/hozonauto/commonbase/carservice/adas/ADASService$3;-><init>(Lcom/hozonauto/commonbase/carservice/adas/ADASService;)V

    invoke-virtual {v0, v1}, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;->SetSubscriptionStateChangeHandler(Lics/com/runtime/ComProxySubscribedStateChangedCallback;)V

    .line 141
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->mAdasProxy:Lap_datatype_package/ics/si_adasdataservice/v0/proxy/SI_ADASdataServiceProxy;

    iget-object v0, v0, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/SI_ADASdataServiceProxy;->ADASdataProperties_Field:Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;

    invoke-virtual {v0}, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;->Subscribe()V

    return-void
.end method


# virtual methods
.method public addListeners(Lcom/hozonauto/commonbase/carservice/adas/ADASListener;)V
    .registers 3

    .line 45
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->listeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    .line 46
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->listeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_d
    return-void
.end method

.method public init()V
    .registers 2

    .line 61
    iget-boolean v0, p0, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->mIsInit:Z

    if-nez v0, :cond_14

    .line 62
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/help/SOAServiceHandlerThreadHelper;->getInstance()Lcom/hozonauto/commonbase/carservice/help/SOAServiceHandlerThreadHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/carservice/help/SOAServiceHandlerThreadHelper;->start()V

    .line 63
    invoke-static {}, Lics/com/ComRuntime;->Init()V

    .line 64
    invoke-direct {p0}, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->findAdasDataService()V

    const/4 v0, 0x1

    .line 65
    iput-boolean v0, p0, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->mIsInit:Z

    :cond_14
    return-void
.end method

.method public startObserve()V
    .registers 3

    .line 148
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->mAdasProxy:Lap_datatype_package/ics/si_adasdataservice/v0/proxy/SI_ADASdataServiceProxy;

    if-eqz v0, :cond_10

    const-string v0, "zfADASService"

    const-string v1, "----- startObserve() -----"

    .line 149
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 150
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->mAdasProxy:Lap_datatype_package/ics/si_adasdataservice/v0/proxy/SI_ADASdataServiceProxy;

    invoke-virtual {v0}, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/SI_ADASdataServiceProxy;->start()V

    :cond_10
    return-void
.end method

.method public stopObserve()V
    .registers 3

    .line 158
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->mAdasProxy:Lap_datatype_package/ics/si_adasdataservice/v0/proxy/SI_ADASdataServiceProxy;

    if-eqz v0, :cond_17

    const-string v0, "zfADASService"

    const-string v1, "----- stopObserve() -----"

    .line 159
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 160
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->mAdasProxy:Lap_datatype_package/ics/si_adasdataservice/v0/proxy/SI_ADASdataServiceProxy;

    iget-object v0, v0, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/SI_ADASdataServiceProxy;->ADASdataProperties_Field:Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;

    invoke-virtual {v0}, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/ADASdataProperties_Field;->UnSubscribe()V

    .line 161
    iget-object v0, p0, Lcom/hozonauto/commonbase/carservice/adas/ADASService;->mAdasProxy:Lap_datatype_package/ics/si_adasdataservice/v0/proxy/SI_ADASdataServiceProxy;

    invoke-virtual {v0}, Lap_datatype_package/ics/si_adasdataservice/v0/proxy/SI_ADASdataServiceProxy;->stop()V

    :cond_17
    return-void
.end method
