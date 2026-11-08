.class public Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;
.super Ljava/lang/Object;
.source "LeftCardWarnViewHelper.java"

# interfaces
.implements Lcom/hozonauto/libs/carmanager/CarServiceListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$ApaCanSignalListener;,
        Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$SendCanSignalListener;,
        Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$NavigationHelperHolder;
    }
.end annotation


# static fields
.field private static final DOOR_JAR_AREA_ID:[I


# instance fields
.field private adasIds:[I

.field private apaCanSignalListener:Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$ApaCanSignalListener;

.field private mSendCanSignalListener:Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$SendCanSignalListener;

.field private mSrAdasPropIdMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mSrAdasPropertyMap:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Landroid/car/hardware/CarPropertyValue;",
            ">;"
        }
    .end annotation
.end field

.field private mSrCardSwitchPropMap:Ljava/util/HashMap;

.field private speedValue:F

.field private unityIoThread:Landroid/os/Handler;

.field private final unityThread:Lcom/hozonauto/sr/util/LooperUnityThread;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x4

    new-array v0, v0, [I

    .line 29
    fill-array-data v0, :array_0

    sput-object v0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->DOOR_JAR_AREA_ID:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x1
        0x4
        0x10
        0x40
    .end array-data
.end method

.method public constructor <init>()V
    .locals 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, -0x40800000    # -1.0f

    .line 25
    iput v0, p0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->speedValue:F

    .line 40
    new-instance v0, Lcom/hozonauto/sr/util/LooperUnityThread;

    invoke-direct {v0}, Lcom/hozonauto/sr/util/LooperUnityThread;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->unityThread:Lcom/hozonauto/sr/util/LooperUnityThread;

    .line 41
    invoke-virtual {v0}, Lcom/hozonauto/sr/util/LooperUnityThread;->start()V

    .line 42
    iget-object v0, p0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->mSrCardSwitchPropMap:Ljava/util/HashMap;

    if-nez v0, :cond_0

    .line 43
    invoke-static {}, Lcom/hozonauto/sr/util/SrCardSwitcher;->getPropertyIdMap()Ljava/util/HashMap;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->mSrCardSwitchPropMap:Ljava/util/HashMap;

    :cond_0
    return-void
.end method

.method public static getInstance()Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;
    .locals 1

    .line 48
    invoke-static {}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$NavigationHelperHolder;->access$000()Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;

    move-result-object v0

    return-object v0
.end method

.method private initSrAdasPropertyMap()V
    .locals 6

    .line 162
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->mSrAdasPropIdMap:Ljava/util/HashMap;

    .line 163
    iget-object v0, p0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->adasIds:[I

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget v3, v0, v2

    .line 164
    iget-object v4, p0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->mSrAdasPropIdMap:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 165
    iget-object v4, p0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->mSrAdasPropIdMap:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v5, 0x0

    invoke-virtual {v4, v3, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method static synthetic lambda$setAdasIds$0([I)V
    .locals 2
    # turn_diag_begin
    const/16 v0, -0x1
    const/16 v1, 0x21
    invoke-static {v1, v0}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->card(II)V
    # turn_diag_end

    .line 154
    :try_start_0
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v0

    # turn_diag_begin
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->registrationStart()V
    # turn_diag_end
    invoke-virtual {v0, p0}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->registADASListener([I)V
    # turn_diag_begin
    const/16 v0, -0x1
    const/16 v1, 0x22
    invoke-static {v1, v0}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->card(II)V
    # turn_diag_end
    :try_end_0
    .catch Landroid/car/CarNotConnectedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0
    # turn_diag_begin
    const/16 v0, -0x1
    const/16 v1, 0x6
    invoke-static {v1, v0}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->card(II)V
    # turn_diag_end

    .line 156
    invoke-virtual {p0}, Ljava/lang/RuntimeException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private sendCanSignalToUnity(Landroid/car/hardware/CarPropertyValue;)V
    .locals 5

    .line 88
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v0

    .line 89
    iget-object v1, p0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->mSrAdasPropIdMap:Ljava/util/HashMap;
    # turn_diag_begin
    const/16 v4, 0xb
    invoke-static {p1, v4, v1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->present(Landroid/car/hardware/CarPropertyValue;ILjava/lang/Object;)V
    # turn_diag_end

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/util/HashMap;->size()I

    move-result v1
    # turn_diag_begin
    const/16 v4, 0xc
    invoke-static {p1, v4, v1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->event(Landroid/car/hardware/CarPropertyValue;II)V
    # turn_diag_end

    if-lez v1, :cond_4

    .line 90
    iget-object v1, p0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->mSrAdasPropIdMap:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1
    # turn_diag_begin
    const/16 v4, 0xd
    invoke-static {p1, v4, v1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->event(Landroid/car/hardware/CarPropertyValue;II)V
    # turn_diag_end

    if-eqz v1, :cond_4

    .line 91
    iget-object v1, p0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->mSrAdasPropertyMap:Ljava/util/concurrent/ConcurrentHashMap;

    if-nez v1, :cond_0

    .line 92
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v1, p0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->mSrAdasPropertyMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 94
    :cond_0
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getAreaId()I

    move-result v1

    .line 95
    iget-object v2, p0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->mSrAdasPropertyMap:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "CarPropertyValue propertyId:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " areaId:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " value:"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "LeftCardWarnViewHelper==>"

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    invoke-static {}, Lcom/hozonauto/sr/util/SrUnityHelper;->getInstance()Lcom/hozonauto/sr/util/SrUnityHelper;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/sr/util/SrUnityHelper;->canSendData2Unity()Z

    move-result v1
    # turn_diag_begin
    const/16 v4, 0xe
    invoke-static {p1, v4, v1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->event(Landroid/car/hardware/CarPropertyValue;II)V
    # turn_diag_end

    if-nez v1, :cond_1

    return-void

    .line 100
    :cond_1
    iget-object v1, p0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->mSrCardSwitchPropMap:Ljava/util/HashMap;
    # turn_diag_begin
    const/16 v4, 0x26
    invoke-static {p1, v4, v1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->present(Landroid/car/hardware/CarPropertyValue;ILjava/lang/Object;)V
    # turn_diag_end

    if-eqz v1, :cond_2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1
    # turn_diag_begin
    const/16 v4, 0x27
    invoke-static {p1, v4, v1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->event(Landroid/car/hardware/CarPropertyValue;II)V
    # turn_diag_end

    if-eqz v1, :cond_2

    .line 101
    iget-object v1, p0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->mSendCanSignalListener:Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$SendCanSignalListener;

    invoke-static {p1, v1}, Lcom/hozonauto/sr/util/SrCardSwitcher;->closeFaultCard(Landroid/car/hardware/CarPropertyValue;Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$SendCanSignalListener;)V

    :cond_2
    const v1, 0x26400553

    if-ne v0, v1, :cond_3

    .line 104
    invoke-direct {p0, v0}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->sendDoorProperty(I)V

    goto :goto_0

    .line 106
    :cond_3
    iget-object v0, p0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->unityThread:Lcom/hozonauto/sr/util/LooperUnityThread;

    invoke-virtual {v0, p1}, Lcom/hozonauto/sr/util/LooperUnityThread;->sendMessage(Landroid/car/hardware/CarPropertyValue;)V

    :cond_4
    :goto_0
    return-void
.end method

.method private sendDoorProperty(I)V
    .locals 8

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 119
    :goto_0
    sget-object v2, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->DOOR_JAR_AREA_ID:[I

    array-length v2, v2

    const-string v3, " value:"

    const-string v4, " areaId:"

    const-string v5, "sendDoorProperty propertyId:"

    const-string v6, "LeftCardWarnViewHelper==>"

    if-ge v1, v2, :cond_2

    .line 120
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getCarPropertyManager()Landroid/car/hardware/property/CarPropertyManager;

    move-result-object v2

    sget-object v7, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->DOOR_JAR_AREA_ID:[I

    aget v7, v7, v1

    invoke-virtual {v2, p1, v7}, Landroid/car/hardware/property/CarPropertyManager;->getProperty(II)Landroid/car/hardware/CarPropertyValue;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 122
    invoke-virtual {v2}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    if-nez v0, :cond_0

    if-eqz v7, :cond_0

    move-object v0, v2

    goto :goto_1

    .line 126
    :cond_0
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/car/hardware/CarPropertyValue;->getAreaId()I

    move-result v4

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v6, v3}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 127
    iget-object v3, p0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->unityThread:Lcom/hozonauto/sr/util/LooperUnityThread;

    invoke-virtual {v3, v2}, Lcom/hozonauto/sr/util/LooperUnityThread;->sendMessage(Landroid/car/hardware/CarPropertyValue;)V

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    if-eqz v0, :cond_3

    .line 132
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/car/hardware/CarPropertyValue;->getAreaId()I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v6, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 133
    iget-object p1, p0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->unityThread:Lcom/hozonauto/sr/util/LooperUnityThread;

    invoke-virtual {p1, v0}, Lcom/hozonauto/sr/util/LooperUnityThread;->sendMessage(Landroid/car/hardware/CarPropertyValue;)V

    :cond_3
    return-void
.end method


# virtual methods
.method public addListener()V
    .locals 1

    .line 52
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->removeListener(Lcom/hozonauto/libs/carmanager/CarServiceListener;)Z

    .line 53
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->addListener(Lcom/hozonauto/libs/carmanager/CarServiceListener;)Z

    return-void
.end method

.method public onChangeEvent(Landroid/car/hardware/CarPropertyValue;)V
    .locals 3
    # turn_diag_begin
    const/16 v1, -0x1
    const/16 v0, 0xa
    invoke-static {p1, v0, v1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->event(Landroid/car/hardware/CarPropertyValue;II)V
    # turn_diag_end

    .line 63
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v0

    .line 64
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v1

    const v2, 0x2140062c

    if-eq v2, v1, :cond_0

    const v1, 0x21400c61

    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v2

    if-eq v1, v2, :cond_0

    const v1, 0x21400c18

    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v2

    if-ne v1, v2, :cond_1

    .line 65
    :cond_0
    iget-object v1, p0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->apaCanSignalListener:Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$ApaCanSignalListener;

    if-eqz v1, :cond_1

    .line 66
    invoke-interface {v1, p1}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$ApaCanSignalListener;->onApaCanSignal(Landroid/car/hardware/CarPropertyValue;)V

    :cond_1
    const v1, 0x2160064d

    if-ne v0, v1, :cond_3

    .line 70
    invoke-static {}, Lcom/hozonauto/sr/util/SrUnityHelper;->getInstance()Lcom/hozonauto/sr/util/SrUnityHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/sr/util/SrUnityHelper;->canSendData2Unity()Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    .line 73
    :cond_2
    iget v0, p0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->speedValue:F

    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_4

    .line 74
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    iput v0, p0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->speedValue:F

    .line 75
    iget-object v0, p0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->unityThread:Lcom/hozonauto/sr/util/LooperUnityThread;

    invoke-virtual {v0, p1}, Lcom/hozonauto/sr/util/LooperUnityThread;->sendMessage(Landroid/car/hardware/CarPropertyValue;)V

    goto :goto_0

    .line 78
    :cond_3
    invoke-direct {p0, p1}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->sendCanSignalToUnity(Landroid/car/hardware/CarPropertyValue;)V

    :cond_4
    :goto_0
    return-void
.end method

.method public onConnectSuccess()V
    .locals 2
    # turn_diag_begin
    const/16 v0, -0x1
    const/16 v1, 0x7
    invoke-static {v1, v0}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->card(II)V
    # turn_diag_end

    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 171
    iget-object v0, p0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->unityIoThread:Landroid/os/Handler;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 172
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 174
    :cond_0
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->removeListener(Lcom/hozonauto/libs/carmanager/CarServiceListener;)Z

    return-void
.end method

.method public onDisconnect()V
    .locals 2
    # turn_diag_begin
    const/16 v0, -0x1
    const/16 v1, 0x8
    invoke-static {v1, v0}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->card(II)V
    # turn_diag_end

    return-void
.end method

.method public onErrorEvent(II)V
    .locals 0
    # turn_diag_begin
    invoke-static {p1, p2}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->error(II)V
    # turn_diag_end

    return-void
.end method

.method public reSendSRLastCan2Unity()V
    .locals 6

    const-string v0, "LeftCardWarnViewHelper==>"

    const-string v1, "reSendSRLastCan2Unity"

    .line 183
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 184
    iget-object v1, p0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->mSrAdasPropertyMap:Ljava/util/concurrent/ConcurrentHashMap;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v1

    if-lez v1, :cond_3

    .line 185
    iget-object v1, p0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->mSrAdasPropertyMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    .line 186
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "CarPropertyValues :"

    .line 187
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 188
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const v4, 0x26400553

    .line 189
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 190
    invoke-direct {p0, v4}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->sendDoorProperty(I)V

    goto :goto_0

    .line 192
    :cond_0
    iget-object v4, p0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->mSrAdasPropertyMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v4, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/car/hardware/CarPropertyValue;

    .line 193
    iget-object v4, p0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->mSrCardSwitchPropMap:Ljava/util/HashMap;

    if-eqz v4, :cond_1

    invoke-virtual {v3}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 194
    iget-object v4, p0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->mSendCanSignalListener:Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$SendCanSignalListener;

    invoke-static {v3, v4}, Lcom/hozonauto/sr/util/SrCardSwitcher;->closeFaultCard(Landroid/car/hardware/CarPropertyValue;Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$SendCanSignalListener;)V

    :cond_1
    const-string v4, " { propertyId\uff1a"

    .line 196
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " areaId:"

    .line 197
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Landroid/car/hardware/CarPropertyValue;->getAreaId()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " value:"

    .line 198
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, "},"

    .line 199
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 200
    iget-object v4, p0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->unityThread:Lcom/hozonauto/sr/util/LooperUnityThread;

    invoke-virtual {v4, v3}, Lcom/hozonauto/sr/util/LooperUnityThread;->sendMessage(Landroid/car/hardware/CarPropertyValue;)V

    goto :goto_0

    .line 203
    :cond_2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method public setAdasIds([I)V
    .locals 4
    # turn_diag_begin
    invoke-static {p1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->requested([I)V
    # turn_diag_end

    .line 148
    iput-object p1, p0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->adasIds:[I

    .line 149
    invoke-direct {p0}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->initSrAdasPropertyMap()V

    .line 151
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->unityIoThread:Landroid/os/Handler;

    .line 152
    new-instance v1, Lcom/hozonauto/sr/view/-$$Lambda$LeftCardWarnViewHelper$z5Kd0B-ansQpITd9p33dUwnV60U;

    invoke-direct {v1, p1}, Lcom/hozonauto/sr/view/-$$Lambda$LeftCardWarnViewHelper$z5Kd0B-ansQpITd9p33dUwnV60U;-><init>([I)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    # turn_diag_begin
    move-result v0
    const/16 v1, 0x1
    invoke-static {v1, v0}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->card(II)V
    # turn_diag_end

    return-void
.end method

.method public setApaCanSignalListener(Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$ApaCanSignalListener;)V
    .locals 0

    .line 220
    iput-object p1, p0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->apaCanSignalListener:Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$ApaCanSignalListener;

    return-void
.end method

.method public setSendCanSignalListener(Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$SendCanSignalListener;)V
    .locals 0

    .line 212
    iput-object p1, p0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->mSendCanSignalListener:Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$SendCanSignalListener;

    return-void
.end method
