.class public Lcom/hozonauto/libs/carmanager/CarServiceHelper;
.super Ljava/lang/Object;
.source "CarServiceHelper.java"


# static fields
.field private static mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

.field private static mCarPropertyManagerReady:Ljava/lang/Object;


# instance fields
.field private handler:Landroid/os/Handler;

.field public isInit:Z

.field public mCarApiClient:Landroid/car/Car;

.field private mCarAudioManager:Landroid/car/hozon/HozonCarAudioManager;

.field private final mCarConnectionCallback:Landroid/content/ServiceConnection;

.field private final mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

.field public volatile mConnectBinderStatus:Z

.field public mListenerList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hozonauto/libs/carmanager/CarServiceListener;",
            ">;"
        }
    .end annotation
.end field

.field public volatile mNeedReConnect:Z

.field private mRetryCountForCarProperty:I

.field runnable:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 37
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManagerReady:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 36
    iput-boolean v0, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->isInit:Z

    .line 39
    iput-boolean v0, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mConnectBinderStatus:Z

    .line 40
    iput-boolean v0, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mNeedReConnect:Z

    .line 42
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v1}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mListenerList:Ljava/util/List;

    .line 47
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->handler:Landroid/os/Handler;

    .line 48
    iput v0, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mRetryCountForCarProperty:I

    .line 91
    new-instance v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/libs/carmanager/CarServiceHelper$1;-><init>(Lcom/hozonauto/libs/carmanager/CarServiceHelper;)V

    iput-object v0, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarConnectionCallback:Landroid/content/ServiceConnection;

    .line 545
    new-instance v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$3;

    invoke-direct {v0, p0}, Lcom/hozonauto/libs/carmanager/CarServiceHelper$3;-><init>(Lcom/hozonauto/libs/carmanager/CarServiceHelper;)V

    iput-object v0, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    .line 567
    new-instance v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$4;

    invoke-direct {v0, p0}, Lcom/hozonauto/libs/carmanager/CarServiceHelper$4;-><init>(Lcom/hozonauto/libs/carmanager/CarServiceHelper;)V

    iput-object v0, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->runnable:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000()Ljava/lang/Object;
    .registers 1

    .line 33
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManagerReady:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$100()Landroid/car/hardware/property/CarPropertyManager;
    .registers 1

    .line 33
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    return-object v0
.end method

.method static synthetic access$102(Landroid/car/hardware/property/CarPropertyManager;)Landroid/car/hardware/property/CarPropertyManager;
    .registers 1

    .line 33
    sput-object p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    return-object p0
.end method

.method static synthetic access$202(Lcom/hozonauto/libs/carmanager/CarServiceHelper;Landroid/car/hozon/HozonCarAudioManager;)Landroid/car/hozon/HozonCarAudioManager;
    .registers 2

    .line 33
    iput-object p1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarAudioManager:Landroid/car/hozon/HozonCarAudioManager;

    return-object p1
.end method

.method static synthetic access$300(Lcom/hozonauto/libs/carmanager/CarServiceHelper;)Landroid/os/Handler;
    .registers 1

    .line 33
    iget-object p0, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$402(Lcom/hozonauto/libs/carmanager/CarServiceHelper;I)I
    .registers 2

    .line 33
    iput p1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mRetryCountForCarProperty:I

    return p1
.end method

.method static synthetic lambda$setCarHalType$0(III)V
    .registers 6

    .line 863
    :try_start_0
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_2} :catch_36

    const-string v1, "CarServiceHelper"

    if-eqz v0, :cond_30

    .line 864
    :try_start_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setCarHalType =====> propertyId : "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " value : "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " area : "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 865
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    invoke-virtual {v0, p0, p2, p1}, Landroid/car/hardware/property/CarPropertyManager;->setIntProperty(III)V

    goto :goto_3a

    :cond_30
    const-string p0, "setCarHalType =====> mCarPropertyManager == null"

    .line 867
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_35} :catch_36

    goto :goto_3a

    :catch_36
    move-exception p0

    .line 870
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_3a
    return-void
.end method

.method private registerCarPortListener()V
    .registers 5

    .line 496
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const/4 v2, 0x0

    const v3, 0x21612001

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 498
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21612002

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 500
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21612003

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 502
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21612004

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 504
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21612005

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 506
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21612006

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 508
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21612007

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 510
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21612008

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    return-void
.end method


# virtual methods
.method public adasVoiceManagerRegisterListener()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 297
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const/4 v2, 0x0

    const v3, 0x21400800

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 298
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x214008b4

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 299
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x214008b3

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 300
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x214008b7

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 301
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x214008b9

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 302
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21400819

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 303
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x214008bc

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 304
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x214008be

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 305
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x214008d3

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 306
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x214008d4

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 307
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x214008d6

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 308
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x214008d5

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 309
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x214008da

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 310
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x214008d9

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 311
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x214008db

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 312
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21400898

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 313
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x214008ec

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 314
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x2140180b

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 315
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x214008f6

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 316
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x2140089a

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 317
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x2140089b

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 318
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x214008dc

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 319
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x2140082d

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 320
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21401809

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 321
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x214008f0

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 322
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21401800

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 323
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x2140180a

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 324
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x214008f1

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 325
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x214008ef

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 327
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21400830

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 329
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21400836

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 331
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x26400820

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 333
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21400839

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 335
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x214009c9

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 337
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21400c7b

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 339
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21400c7d

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 341
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x214009f0

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 343
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x214009ef

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    return-void
.end method

.method public addListener(Lcom/hozonauto/libs/carmanager/CarServiceListener;)Z
    .registers 3

    .line 607
    iget-object v0, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mListenerList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x1

    return p1
.end method

.method public carPropertyEnergyFlowOts2Listener()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 530
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const/4 v2, 0x0

    const v3, 0x2140062b

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 531
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x2140067e

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 532
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x2160064d

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 533
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x2160067c

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 534
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x2141064b

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    return-void
.end method

.method public checkCarPropertyManager()V
    .registers 6

    const-string v0, "CarServiceHelper"

    const-string v1, "checkCarPropertyManager"

    .line 174
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 177
    :try_start_7
    sget-object v1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    if-eqz v1, :cond_3e

    .line 178
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "checkCarPropertyManager:mCarPropertyManager:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 179
    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mListenerList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_27
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_37

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hozonauto/libs/carmanager/CarServiceListener;

    .line 180
    invoke-interface {v2}, Lcom/hozonauto/libs/carmanager/CarServiceListener;->onConnectSuccess()V

    goto :goto_27

    .line 182
    :cond_37
    sget-object v1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManagerReady:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    goto/16 :goto_c9

    .line 184
    :cond_3e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "checkCarPropertyManager:retry get mCarPropertyManager:  isConnected:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->isConnected()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 185
    invoke-virtual {p0}, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_c9

    .line 186
    iget v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mRetryCountForCarProperty:I

    const/4 v2, 0x5

    if-ge v1, v2, :cond_c9

    .line 187
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mRetryCountForCarProperty:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mRetryCountForCarProperty:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    iget v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mRetryCountForCarProperty:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mRetryCountForCarProperty:I

    .line 189
    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarApiClient:Landroid/car/Car;

    const-string v2, "property"

    invoke-virtual {v1, v2}, Landroid/car/Car;->getCarManager(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/car/hardware/property/CarPropertyManager;

    sput-object v1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    .line 190
    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->handler:Landroid/os/Handler;

    new-instance v2, Lcom/hozonauto/libs/carmanager/CarServiceHelper$2;

    invoke-direct {v2, p0}, Lcom/hozonauto/libs/carmanager/CarServiceHelper$2;-><init>(Lcom/hozonauto/libs/carmanager/CarServiceHelper;)V

    const-wide/16 v3, 0x3e8

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_95
    .catch Landroid/car/CarNotConnectedException; {:try_start_7 .. :try_end_95} :catch_b0
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_95} :catch_96

    goto :goto_c9

    :catch_96
    move-exception v1

    .line 204
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Car not connected in Exception"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_c9

    :catch_b0
    move-exception v1

    .line 202
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Car not connected in CarNotConnectedException"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/RuntimeException;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_c9
    :goto_c9
    return-void
.end method

.method public declared-synchronized connect(Landroid/content/pm/PackageManager;Landroid/content/Context;Landroid/os/Handler;)Z
    .registers 6

    monitor-enter p0

    :try_start_1
    const-string v0, "CarServiceHelper"

    const-string v1, "connect"

    .line 59
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "android.hardware.type.automotive"

    .line 61
    invoke-virtual {p1, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3f

    const-string p1, "CarServiceHelper"

    const-string v0, "has FEATURE_AUTOMOTIVE"

    .line 62
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x1

    .line 63
    iput-boolean p1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mNeedReConnect:Z

    .line 64
    iget-object v0, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarApiClient:Landroid/car/Car;

    if-nez v0, :cond_26

    .line 65
    iget-object v0, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarConnectionCallback:Landroid/content/ServiceConnection;

    invoke-static {p2, v0, p3}, Landroid/car/Car;->createCar(Landroid/content/Context;Landroid/content/ServiceConnection;Landroid/os/Handler;)Landroid/car/Car;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarApiClient:Landroid/car/Car;

    .line 67
    :cond_26
    iget-boolean p2, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->isInit:Z

    if-nez p2, :cond_36

    .line 68
    iget-object p2, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarApiClient:Landroid/car/Car;

    if-eqz p2, :cond_33

    .line 69
    iget-object p2, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarApiClient:Landroid/car/Car;

    invoke-virtual {p2}, Landroid/car/Car;->connect()V

    .line 71
    :cond_33
    iput-boolean p1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->isInit:Z

    goto :goto_3d

    :cond_36
    const-string p2, "CarServiceHelper"

    const-string p3, "isInit == true, not init"

    .line 73
    invoke-static {p2, p3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3d
    .catchall {:try_start_1 .. :try_end_3d} :catchall_49

    .line 75
    :goto_3d
    monitor-exit p0

    return p1

    :cond_3f
    :try_start_3f
    const-string p1, "CarServiceHelper"

    const-string p2, "has not FEATURE_AUTOMOTIVE, not request"

    .line 77
    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_46
    .catchall {:try_start_3f .. :try_end_46} :catchall_49

    const/4 p1, 0x0

    .line 78
    monitor-exit p0

    return p1

    :catchall_49
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public fetchDriveMode()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 722
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    if-nez v0, :cond_6

    const/4 v0, -0x1

    return v0

    :cond_6
    const v1, 0x2140062a

    const/4 v2, 0x0

    .line 725
    invoke-virtual {v0, v1, v2}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v0

    return v0
.end method

.method public fetchPedalOn()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 730
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    if-nez v0, :cond_6

    const/4 v0, -0x1

    return v0

    :cond_6
    const v1, 0x21400637

    const/4 v2, 0x0

    .line 733
    invoke-virtual {v0, v1, v2}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v0

    return v0
.end method

.method public getCarAudioManager()Landroid/car/hozon/HozonCarAudioManager;
    .registers 2

    .line 625
    iget-object v0, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarAudioManager:Landroid/car/hozon/HozonCarAudioManager;

    return-object v0
.end method

.method public getCarPropertyManager()Landroid/car/hardware/property/CarPropertyManager;
    .registers 2

    .line 620
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    return-object v0
.end method

.method public getCarPropertyManagerReady()Ljava/lang/Object;
    .registers 2

    .line 51
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManagerReady:Ljava/lang/Object;

    return-object v0
.end method

.method public getCarSpeed()F
    .registers 4

    .line 898
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    if-nez v0, :cond_7

    const/high16 v0, -0x40800000    # -1.0f

    return v0

    :cond_7
    const v1, 0x2160064d

    const/4 v2, -0x1

    .line 901
    invoke-virtual {v0, v1, v2}, Landroid/car/hardware/property/CarPropertyManager;->getFloatProperty(II)F

    move-result v0

    return v0
.end method

.method public getGearState()I
    .registers 4

    .line 917
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    const/4 v1, -0x1

    if-nez v0, :cond_6

    return v1

    :cond_6
    const v2, 0x2140062c

    .line 920
    invoke-virtual {v0, v2, v1}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v0

    return v0
.end method

.method public getIntProperty(II)I
    .registers 4

    .line 891
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    if-nez v0, :cond_6

    const/4 p1, -0x1

    return p1

    .line 894
    :cond_6
    invoke-virtual {v0, p1, p2}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result p1

    return p1
.end method

.method public isConnected()Z
    .registers 2

    .line 88
    iget-boolean v0, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mConnectBinderStatus:Z

    return v0
.end method

.method public leftCardCarInfoManagerRegisterListener()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 210
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const/4 v2, 0x0

    const v3, 0x2161057f

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 212
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x2540057a

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 214
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21410580

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 216
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x2540057b

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 218
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x26400553

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 220
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21400551

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 222
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21400558

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 224
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21400648

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 226
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21400687

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 228
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21400550

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 230
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x25400f60

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 232
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x25400f61

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 234
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x25400642

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 236
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x2540057e

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 238
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x2540057c

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 240
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x2540057d

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 242
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x2740190e

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 244
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x25400643

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 246
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21600693

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 251
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x2140062a

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 252
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21400637

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 254
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21600601

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 256
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21600602

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 258
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21600620

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 260
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21400633

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 264
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21400582

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 266
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x2140062c

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 268
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x2160064d

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-virtual {v0, v1, v3, v4}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 270
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21400618

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 272
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21400649

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 283
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21400f34

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    const-string v0, "CarServiceHelper"

    const-string v1, "mcu power register"

    .line 284
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 285
    invoke-virtual {p0}, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->nnpPilotPropertyManagerRegisterListener()V

    .line 286
    invoke-virtual {p0}, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->adasVoiceManagerRegisterListener()V

    .line 287
    invoke-direct {p0}, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->registerCarPortListener()V

    .line 289
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21400f39

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 291
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21400c61

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 293
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21400c18

    invoke-virtual {v0, v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    return-void
.end method

.method public nnpPilotPropertyManagerRegisterListener()V
    .registers 6

    const-string v0, "CarServiceHelper"

    const-string v1, "nnpPilotPropertyManagerRegisterListener"

    .line 459
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 461
    :try_start_7
    sget-object v1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v2, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x214008f4

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 462
    sget-object v1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v2, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21400816

    invoke-virtual {v1, v2, v3, v4}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 463
    sget-object v1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v2, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x26400817

    invoke-virtual {v1, v2, v3, v4}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 464
    sget-object v1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v2, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21400819

    invoke-virtual {v1, v2, v3, v4}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 465
    sget-object v1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v2, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21400814

    invoke-virtual {v1, v2, v3, v4}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 466
    sget-object v1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v2, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21400815

    invoke-virtual {v1, v2, v3, v4}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 467
    sget-object v1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v2, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21400844

    invoke-virtual {v1, v2, v3, v4}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 468
    sget-object v1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v2, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x214008da

    invoke-virtual {v1, v2, v3, v4}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 469
    sget-object v1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v2, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x214008ec

    invoke-virtual {v1, v2, v3, v4}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 470
    sget-object v1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v2, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21400c59

    invoke-virtual {v1, v2, v3, v4}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 473
    sget-object v1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v2, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x2140089b

    invoke-virtual {v1, v2, v3, v4}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 474
    sget-object v1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v2, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x214008f6

    invoke-virtual {v1, v2, v3, v4}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 476
    sget-object v1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v2, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x2140082e

    invoke-virtual {v1, v2, v3, v4}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 477
    sget-object v1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v2, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x2140082d

    invoke-virtual {v1, v2, v3, v4}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 478
    sget-object v1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v2, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x214008ed

    invoke-virtual {v1, v2, v3, v4}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 479
    sget-object v1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v2, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x214008ea

    invoke-virtual {v1, v2, v3, v4}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 480
    sget-object v1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v2, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21400695

    invoke-virtual {v1, v2, v3, v4}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 481
    sget-object v1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v2, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x21400696

    invoke-virtual {v1, v2, v3, v4}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    .line 483
    sget-object v1, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v2, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const v3, 0x2140054a

    invoke-virtual {v1, v2, v3, v4}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z
    :try_end_c6
    .catch Landroid/car/CarNotConnectedException; {:try_start_7 .. :try_end_c6} :catch_c7

    goto :goto_e3

    :catch_c7
    move-exception v1

    .line 486
    invoke-virtual {v1}, Ljava/lang/RuntimeException;->printStackTrace()V

    .line 487
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "nnpPilotPropertyManagerRegisterListener error:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/RuntimeException;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_e3
    return-void
.end method

.method public registADASListener([I)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 538
    sget-object v0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->manager(Ljava/lang/Object;)V

    if-eqz v0, :cond_1f

    .line 539
    array-length v0, p1

    const/4 v1, 0x0

    :goto_9
    if-ge v1, v0, :cond_1f

    aget v2, p1, v1

    .line 540
    sget-object v3, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    iget-object v4, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->mCarPropertyEventListener:Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;

    const/4 v5, 0x0

    invoke-static {v2}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->registerCall(I)V

    invoke-virtual {v3, v4, v2, v5}, Landroid/car/hardware/property/CarPropertyManager;->registerCallback(Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;IF)Z

    move-result v5

    invoke-static {v2, v5}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->registerReturn(IZ)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_1f
    return-void
.end method

.method public declared-synchronized setCarHalType(III)V
    .registers 5

    monitor-enter p0

    .line 861
    :try_start_1
    new-instance v0, Lcom/hozonauto/libs/carmanager/-$$Lambda$CarServiceHelper$1FZBlIuQWnWpAL6lyC3ma-3he14;

    invoke-direct {v0, p1, p2, p3}, Lcom/hozonauto/libs/carmanager/-$$Lambda$CarServiceHelper$1FZBlIuQWnWpAL6lyC3ma-3he14;-><init>(III)V

    invoke-static {v0}, Lcom/hozonauto/libs/carmanager/utils/RunUtils;->async(Ljava/lang/Runnable;)V
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_b

    .line 873
    monitor-exit p0

    return-void

    :catchall_b
    move-exception p1

    monitor-exit p0

    throw p1
.end method
