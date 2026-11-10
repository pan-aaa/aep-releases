.class public Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;
.super Ljava/lang/Object;
.source "DockCardCarInfoUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$FaultStateCallBack;
    }
.end annotation


# instance fields
.field public carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

.field private faultStateCallBack:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$FaultStateCallBack;

.field private hasFault:Z

.field private initLogBuilder:Ljava/lang/StringBuilder;

.field private isGearP:Z

.field private final leftBeltStatus:[I

.field private leftBeltTag:Z

.field private leftIgnore:Z

.field private mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

.field public mCarStatusViewLists:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;",
            ">;"
        }
    .end annotation
.end field

.field private final mHandler:Landroid/os/Handler;

.field private final midBeltStatus:[I

.field private midBeltTag:Z

.field private midIgnore:Z

.field private final rightBeltStatus:[I

.field private rightBeltTag:Z

.field private rightIgnore:Z

.field private showByBackFault:Z

.field private showCardByOtherFault:Z

.field private showFaultCardDueToFrontSeatBelt:Z

.field private showIgnoreBtn:Z

.field private showSmallCardByOtherFault:Z


# direct methods
.method public constructor <init>()V
    .registers 4

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-direct {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    .line 27
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarStatusViewLists:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 39
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showCardByOtherFault:Z

    .line 42
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showByBackFault:Z

    .line 45
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showIgnoreBtn:Z

    .line 47
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->hasFault:Z

    .line 50
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showFaultCardDueToFrontSeatBelt:Z

    .line 53
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->leftBeltTag:Z

    .line 56
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->midBeltTag:Z

    .line 59
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->rightBeltTag:Z

    const/4 v1, 0x2

    new-array v2, v1, [I

    .line 64
    fill-array-data v2, :array_56

    iput-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->leftBeltStatus:[I

    new-array v2, v1, [I

    .line 65
    fill-array-data v2, :array_5e

    iput-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->midBeltStatus:[I

    new-array v1, v1, [I

    .line 66
    fill-array-data v1, :array_66

    iput-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->rightBeltStatus:[I

    const/4 v1, 0x1

    .line 69
    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->isGearP:Z

    .line 72
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showSmallCardByOtherFault:Z

    .line 74
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->initLogBuilder:Ljava/lang/StringBuilder;

    .line 76
    new-instance v1, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$1;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$1;-><init>(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mHandler:Landroid/os/Handler;

    .line 905
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->leftIgnore:Z

    .line 906
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->midIgnore:Z

    .line 907
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->rightIgnore:Z

    return-void

    :array_56
    .array-data 4
        -0x1
        0x0
    .end array-data

    :array_5e
    .array-data 4
        -0x1
        0x0
    .end array-data

    :array_66
    .array-data 4
        -0x1
        0x0
    .end array-data
.end method

.method static synthetic access$000(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;)Z
    .registers 1

    .line 23
    iget-boolean p0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showCardByOtherFault:Z

    return p0
.end method

.method static synthetic access$100(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;)Z
    .registers 1

    .line 23
    iget-boolean p0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->isGearP:Z

    return p0
.end method

.method static synthetic access$200(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;)Z
    .registers 1

    .line 23
    iget-boolean p0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showIgnoreBtn:Z

    return p0
.end method

.method static synthetic access$202(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;Z)Z
    .registers 2

    .line 23
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showIgnoreBtn:Z

    return p1
.end method

.method static synthetic access$302(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;Z)Z
    .registers 2

    .line 23
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showByBackFault:Z

    return p1
.end method

.method static synthetic access$400(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;)Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$FaultStateCallBack;
    .registers 1

    .line 23
    iget-object p0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->faultStateCallBack:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$FaultStateCallBack;

    return-object p0
.end method

.method static synthetic access$500(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;)Z
    .registers 1

    .line 23
    iget-boolean p0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showSmallCardByOtherFault:Z

    return p0
.end method

.method static synthetic access$600(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;)Landroid/os/Handler;
    .registers 1

    .line 23
    iget-object p0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$700(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;)Z
    .registers 1

    .line 23
    iget-boolean p0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showFaultCardDueToFrontSeatBelt:Z

    return p0
.end method

.method private checkBackSeatBelt()V
    .registers 6

    .line 1080
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "lbSeat state\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLBSeated()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " leftBeltTag:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->leftBeltTag:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "\nmbSeat state\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    .line 1081
    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getMBSeated()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " midBeltTag:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->midBeltTag:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "\nrbSeat state\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    .line 1082
    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRBSeated()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " rightBeltTag:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->rightBeltTag:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DockCardCarInfoUtil"

    .line 1080
    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1083
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLBSeated()I

    move-result v0

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v0, v4, :cond_6d

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLBSeated()I

    move-result v0

    if-ne v0, v2, :cond_6a

    goto :goto_6d

    .line 1089
    :cond_6a
    iput-boolean v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->leftBeltTag:Z

    goto :goto_76

    .line 1084
    :cond_6d
    :goto_6d
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->leftBeltTag:Z

    if-nez v0, :cond_76

    .line 1085
    iput-boolean v4, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->leftBeltTag:Z

    .line 1086
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->sendIgnoreMessage()V

    .line 1091
    :cond_76
    :goto_76
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getMBSeated()I

    move-result v0

    if-eq v0, v4, :cond_8a

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getMBSeated()I

    move-result v0

    if-ne v0, v2, :cond_87

    goto :goto_8a

    .line 1097
    :cond_87
    iput-boolean v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->midBeltTag:Z

    goto :goto_93

    .line 1092
    :cond_8a
    :goto_8a
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->midBeltTag:Z

    if-nez v0, :cond_93

    .line 1093
    iput-boolean v4, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->midBeltTag:Z

    .line 1094
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->sendIgnoreMessage()V

    .line 1099
    :cond_93
    :goto_93
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRBSeated()I

    move-result v0

    if-eq v0, v4, :cond_a7

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRBSeated()I

    move-result v0

    if-ne v0, v2, :cond_a4

    goto :goto_a7

    .line 1105
    :cond_a4
    iput-boolean v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->rightBeltTag:Z

    goto :goto_b0

    .line 1100
    :cond_a7
    :goto_a7
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->rightBeltTag:Z

    if-nez v0, :cond_b0

    .line 1101
    iput-boolean v4, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->rightBeltTag:Z

    .line 1102
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->sendIgnoreMessage()V

    .line 1108
    :cond_b0
    :goto_b0
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->leftBeltTag:Z

    if-nez v0, :cond_c5

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->midBeltTag:Z

    if-nez v0, :cond_c5

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->rightBeltTag:Z

    if-nez v0, :cond_c5

    .line 1109
    iput-boolean v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showIgnoreBtn:Z

    .line 1110
    iput-boolean v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showByBackFault:Z

    .line 1111
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v4}, Landroid/os/Handler;->removeMessages(I)V

    .line 1113
    :cond_c5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "show ignore state:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showIgnoreBtn:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private checkCarInfo()V
    .registers 14

    .line 978
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->tirePressureFault()Z

    move-result v0

    .line 980
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->doorFault()Z

    move-result v1

    .line 982
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->coverFault()Z

    move-result v2

    .line 984
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->frontSeatBeltFault()Z

    move-result v3

    .line 986
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->checkBackSeatBelt()V

    .line 988
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->tireLowBatteryFault()Z

    move-result v4

    .line 991
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->tireLeakFault()Z

    move-result v5

    .line 994
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->tirePressureInvalidFault()Z

    move-result v6

    .line 997
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->tireTempInvalidFault()Z

    move-result v7

    .line 1000
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->tirePressureSensorFault()Z

    move-result v8

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-nez v0, :cond_3e

    if-nez v1, :cond_3e

    if-nez v2, :cond_3e

    if-nez v3, :cond_3e

    if-nez v4, :cond_3e

    if-nez v5, :cond_3e

    if-nez v6, :cond_3e

    if-nez v7, :cond_3e

    if-eqz v8, :cond_3c

    goto :goto_3e

    :cond_3c
    move v11, v9

    goto :goto_3f

    :cond_3e
    :goto_3e
    move v11, v10

    .line 1003
    :goto_3f
    iput-boolean v11, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showCardByOtherFault:Z

    .line 1004
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "pressure_abnormal\uff1a"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v12, " door:"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v12, " cover:"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v12, " frontSeat:"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v12, " low_battery\uff1a"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v12, " leak:"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v12, " pressure_invalid:"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v12, " temp_invalid:"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v12, " sensorFail:"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const-string v12, "DockCardCarInfoUtil"

    invoke-static {v12, v11}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v0, :cond_a6

    if-nez v4, :cond_a6

    if-nez v5, :cond_a6

    if-nez v6, :cond_a6

    if-nez v7, :cond_a6

    if-eqz v8, :cond_a4

    goto :goto_a6

    :cond_a4
    move v1, v9

    goto :goto_a7

    :cond_a6
    :goto_a6
    move v1, v10

    :goto_a7
    if-nez v0, :cond_b8

    if-nez v3, :cond_b8

    if-nez v4, :cond_b8

    if-nez v5, :cond_b8

    if-nez v6, :cond_b8

    if-nez v7, :cond_b8

    if-eqz v8, :cond_b6

    goto :goto_b8

    :cond_b6
    move v0, v9

    goto :goto_b9

    :cond_b8
    :goto_b8
    move v0, v10

    .line 1015
    :goto_b9
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showSmallCardByOtherFault:Z

    .line 1017
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    if-eqz v0, :cond_ea

    .line 1019
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->tirePressureNotLearnFault()Z

    move-result v0

    .line 1020
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " learn:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v12, v2}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v1, :cond_e0

    if-eqz v0, :cond_de

    goto :goto_e0

    :cond_de
    move v1, v9

    goto :goto_e1

    :cond_e0
    :goto_e0
    move v1, v10

    .line 1023
    :goto_e1
    iget-boolean v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showCardByOtherFault:Z

    if-nez v2, :cond_e7

    if-eqz v0, :cond_e8

    :cond_e7
    move v9, v10

    :cond_e8
    iput-boolean v9, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showCardByOtherFault:Z

    .line 1025
    :cond_ea
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->handleDisplayMessage(Z)V

    return-void
.end method

.method private checkSeatBeltDisplayCondition()V
    .registers 13

    .line 910
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    const/4 v0, 0x1

    .line 913
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->leftIgnore:Z

    .line 914
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->midIgnore:Z

    .line 915
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->rightIgnore:Z

    .line 916
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "start checkSeatBeltDisplayCondition--leftSeatBeltCanValue:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->leftBeltStatus:[I

    aget v2, v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " leftBeltDisplayStatus:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->leftBeltStatus:[I

    const/4 v4, 0x0

    aget v3, v3, v4

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " midSeatBeltCanValue:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->midBeltStatus:[I

    aget v5, v5, v0

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " midBeltDisplayStatus:"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->midBeltStatus:[I

    aget v6, v6, v4

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " rightSeatBeltCanValue:"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->midBeltStatus:[I

    aget v7, v7, v0

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " rightBeltDisplayStatus:"

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->rightBeltStatus:[I

    aget v8, v8, v4

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v8, "DockCardCarInfoUtil"

    invoke-static {v8, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 918
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLBSeated()I

    move-result v1

    const/4 v9, 0x3

    const/4 v10, -0x1

    if-eqz v1, :cond_96

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLBSeated()I

    move-result v1

    if-ne v1, v9, :cond_78

    goto :goto_96

    .line 925
    :cond_78
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->leftBeltStatus:[I

    aget v11, v1, v4

    if-ne v11, v10, :cond_83

    .line 926
    aput v4, v1, v4

    .line 927
    iput-boolean v4, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->leftIgnore:Z

    goto :goto_a6

    .line 928
    :cond_83
    aget v11, v1, v4

    if-nez v11, :cond_a6

    .line 929
    aget v1, v1, v0

    iget-object v11, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v11}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLBSeated()I

    move-result v11

    if-eq v1, v11, :cond_a6

    .line 930
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->leftBeltStatus:[I

    aput v0, v1, v4

    goto :goto_a6

    .line 920
    :cond_96
    :goto_96
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->leftBeltStatus:[I

    aget v11, v1, v4

    if-eqz v11, :cond_a0

    aget v1, v1, v4

    if-ne v1, v0, :cond_a2

    .line 921
    :cond_a0
    iput-boolean v4, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->midIgnore:Z

    .line 923
    :cond_a2
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->leftBeltStatus:[I

    aput v10, v1, v4

    .line 934
    :cond_a6
    :goto_a6
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->leftBeltStatus:[I

    iget-object v11, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v11}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLBSeated()I

    move-result v11

    aput v11, v1, v0

    .line 937
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getMBSeated()I

    move-result v1

    if-eqz v1, :cond_df

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getMBSeated()I

    move-result v1

    if-ne v1, v9, :cond_c1

    goto :goto_df

    .line 944
    :cond_c1
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->midBeltStatus:[I

    aget v11, v1, v4

    if-ne v11, v10, :cond_cc

    .line 945
    aput v4, v1, v4

    .line 946
    iput-boolean v4, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->midIgnore:Z

    goto :goto_ef

    .line 947
    :cond_cc
    aget v11, v1, v4

    if-nez v11, :cond_ef

    .line 948
    aget v1, v1, v0

    iget-object v11, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v11}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getMBSeated()I

    move-result v11

    if-eq v1, v11, :cond_ef

    .line 949
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->midBeltStatus:[I

    aput v0, v1, v4

    goto :goto_ef

    .line 939
    :cond_df
    :goto_df
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->midBeltStatus:[I

    aget v11, v1, v4

    if-eqz v11, :cond_e9

    aget v1, v1, v4

    if-ne v1, v0, :cond_eb

    .line 940
    :cond_e9
    iput-boolean v4, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->midIgnore:Z

    .line 942
    :cond_eb
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->midBeltStatus:[I

    aput v10, v1, v4

    .line 953
    :cond_ef
    :goto_ef
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->midBeltStatus:[I

    iget-object v11, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v11}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getMBSeated()I

    move-result v11

    aput v11, v1, v0

    .line 956
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRBSeated()I

    move-result v1

    if-eqz v1, :cond_128

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRBSeated()I

    move-result v1

    if-ne v1, v9, :cond_10a

    goto :goto_128

    .line 963
    :cond_10a
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->rightBeltStatus:[I

    aget v9, v1, v4

    if-ne v9, v10, :cond_115

    .line 964
    aput v4, v1, v4

    .line 965
    iput-boolean v4, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->rightIgnore:Z

    goto :goto_138

    .line 966
    :cond_115
    aget v9, v1, v4

    if-nez v9, :cond_138

    .line 967
    aget v1, v1, v0

    iget-object v9, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v9}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRBSeated()I

    move-result v9

    if-eq v1, v9, :cond_138

    .line 968
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->rightBeltStatus:[I

    aput v0, v1, v4

    goto :goto_138

    .line 958
    :cond_128
    :goto_128
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->rightBeltStatus:[I

    aget v9, v1, v4

    if-eqz v9, :cond_132

    aget v1, v1, v4

    if-ne v1, v0, :cond_134

    .line 959
    :cond_132
    iput-boolean v4, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->rightIgnore:Z

    .line 961
    :cond_134
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->rightBeltStatus:[I

    aput v10, v1, v4

    .line 972
    :cond_138
    :goto_138
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->rightBeltStatus:[I

    iget-object v9, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v9}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRBSeated()I

    move-result v9

    aput v9, v1, v0

    .line 973
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "end checkSeatBeltDisplayCondition--leftSeatBeltCanValue:"

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->leftBeltStatus:[I

    aget v9, v9, v0

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->leftBeltStatus:[I

    aget v2, v2, v4

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->midBeltStatus:[I

    aget v2, v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->midBeltStatus:[I

    aget v2, v2, v4

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->midBeltStatus:[I

    aget v0, v2, v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->rightBeltStatus:[I

    aget v0, v0, v4

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private coverFault()Z
    .registers 2

    .line 1040
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isFrontCoverOpen()Z

    move-result v0

    if-nez v0, :cond_13

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isBackCoverOpen()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_13

    :cond_11
    const/4 v0, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 v0, 0x1

    :goto_14
    return v0
.end method

.method private doorFault()Z
    .registers 2

    .line 1035
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFDoorOpen()Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFDoorOpen()Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBDoorOpen()Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBDoorOpen()Z

    move-result v0

    if-eqz v0, :cond_21

    goto :goto_23

    :cond_21
    const/4 v0, 0x0

    goto :goto_24

    :cond_23
    :goto_23
    const/4 v0, 0x1

    :goto_24
    return v0
.end method

.method private frontSeatBeltFault()Z
    .registers 4

    .line 1045
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLFSeated()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_24

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLFSeated()I

    move-result v0

    const/4 v2, 0x2

    if-eq v0, v2, :cond_24

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRFSeated()I

    move-result v0

    if-eq v0, v1, :cond_24

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRFSeated()I

    move-result v0

    if-ne v0, v2, :cond_23

    goto :goto_24

    :cond_23
    const/4 v1, 0x0

    :cond_24
    :goto_24
    return v1
.end method

.method private handleBackSeatBelt(II)V
    .registers 4

    const/16 v0, 0x10

    if-eq p1, v0, :cond_19

    const/16 v0, 0x20

    if-eq p1, v0, :cond_13

    const/16 v0, 0x40

    if-eq p1, v0, :cond_d

    goto :goto_1e

    .line 759
    :cond_d
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {p1, p2}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRBSeated(I)V

    goto :goto_1e

    .line 756
    :cond_13
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {p1, p2}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setMBSeated(I)V

    goto :goto_1e

    .line 753
    :cond_19
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {p1, p2}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLBSeated(I)V

    .line 762
    :goto_1e
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarStatusViewLists:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_24
    :goto_24
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_38

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;

    if-eqz p2, :cond_24

    .line 764
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-interface {p2, v0}, Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;->updateCarSeatStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    goto :goto_24

    .line 767
    :cond_38
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->checkSeatBeltDisplayCondition()V

    .line 768
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "handleSeatStatusUpdate---leftIgnore: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->leftIgnore:Z

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p2, " midIgnore: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->midIgnore:Z

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p2, " rightIgnore:"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->rightIgnore:Z

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "DockCardCarInfoUtil"

    invoke-static {p2, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 770
    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->leftIgnore:Z

    if-eqz p1, :cond_74

    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->midIgnore:Z

    if-eqz p1, :cond_74

    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->rightIgnore:Z

    if-eqz p1, :cond_74

    return-void

    .line 773
    :cond_74
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->checkCarInfo()V

    return-void
.end method

.method private handleDisplayMessage(Z)V
    .registers 13

    .line 1117
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->faultStateCallBack:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$FaultStateCallBack;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_126

    .line 1119
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "showCardByOtherFault\uff1a"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showCardByOtherFault:Z

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " showByBackFault:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showByBackFault:Z

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " isGearP:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->isGearP:Z

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "DockCardCarInfoUtil"

    invoke-static {v3, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1120
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showCardByOtherFault:Z

    if-nez v0, :cond_3d

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showByBackFault:Z

    if-eqz v0, :cond_3b

    goto :goto_3d

    :cond_3b
    move v0, v2

    goto :goto_3e

    :cond_3d
    :goto_3d
    move v0, v1

    :goto_3e
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->hasFault:Z

    .line 1122
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    if-eqz v0, :cond_61

    .line 1123
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showByBackFault:Z

    if-eqz v0, :cond_5e

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->leftBeltStatus:[I

    aget v0, v0, v2

    if-eqz v0, :cond_5c

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->midBeltStatus:[I

    aget v0, v0, v2

    if-eqz v0, :cond_5c

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->rightBeltStatus:[I

    aget v0, v0, v2

    if-nez v0, :cond_5e

    :cond_5c
    move v0, v1

    goto :goto_5f

    :cond_5e
    move v0, v2

    :goto_5f
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showByBackFault:Z

    .line 1125
    :cond_61
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->isGearP:Z

    const-wide/16 v4, 0x3a98

    const-string v6, "sendEmptyMessageDelayed DISMISS_MESSAGE_15"

    const/4 v7, 0x2

    const/4 v8, 0x3

    if-eqz v0, :cond_88

    if-eqz p1, :cond_7f

    .line 1127
    invoke-static {v3, v6}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1128
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v8}, Landroid/os/Handler;->removeMessages(I)V

    .line 1129
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v7}, Landroid/os/Handler;->removeMessages(I)V

    .line 1130
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v7, v4, v5}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 1132
    :cond_7f
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->faultStateCallBack:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$FaultStateCallBack;

    iget-boolean v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showIgnoreBtn:Z

    invoke-interface {v0, p1, v3}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$FaultStateCallBack;->showFaultCard(ZZ)V

    goto/16 :goto_126

    .line 1134
    :cond_88
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result p1

    if-eqz p1, :cond_a6

    .line 1136
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->leftBeltStatus:[I

    aget v0, p1, v2

    if-nez v0, :cond_96

    .line 1137
    aput v1, p1, v2

    .line 1139
    :cond_96
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->midBeltStatus:[I

    aget v0, p1, v2

    if-nez v0, :cond_9e

    .line 1140
    aput v1, p1, v2

    .line 1142
    :cond_9e
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->rightBeltStatus:[I

    aget v0, p1, v2

    if-nez v0, :cond_a6

    .line 1143
    aput v1, p1, v2

    .line 1146
    :cond_a6
    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showByBackFault:Z

    if-eqz p1, :cond_bc

    const-string p1, "sendEmptyMessageDelayed DISMISS_MESSAGE_60"

    .line 1147
    invoke-static {v3, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1148
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, v8}, Landroid/os/Handler;->removeMessages(I)V

    .line 1149
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mHandler:Landroid/os/Handler;

    const-wide/32 v9, 0xea60

    invoke-virtual {p1, v8, v9, v10}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 1151
    :cond_bc
    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showCardByOtherFault:Z

    if-eqz p1, :cond_cd

    .line 1152
    invoke-static {v3, v6}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1153
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, v7}, Landroid/os/Handler;->removeMessages(I)V

    .line 1154
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, v7, v4, v5}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 1156
    :cond_cd
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result p1

    if-eqz p1, :cond_11d

    .line 1157
    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showCardByOtherFault:Z

    if-eqz p1, :cond_df

    .line 1158
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->faultStateCallBack:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$FaultStateCallBack;

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showIgnoreBtn:Z

    invoke-interface {p1, v1, v0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$FaultStateCallBack;->showFaultCard(ZZ)V

    goto :goto_126

    .line 1160
    :cond_df
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->leftBeltStatus:[I

    aget v0, p1, v2

    if-eqz v0, :cond_115

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->midBeltStatus:[I

    aget v3, v0, v2

    if-eqz v3, :cond_115

    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->rightBeltStatus:[I

    aget v4, v3, v2

    if-nez v4, :cond_f2

    goto :goto_115

    .line 1164
    :cond_f2
    aget p1, p1, v2

    const/4 v4, -0x1

    if-ne p1, v4, :cond_107

    aget p1, v0, v2

    if-ne p1, v4, :cond_107

    aget p1, v3, v2

    if-ne p1, v4, :cond_107

    .line 1165
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->faultStateCallBack:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$FaultStateCallBack;

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showIgnoreBtn:Z

    invoke-interface {p1, v2, v0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$FaultStateCallBack;->showFaultCard(ZZ)V

    goto :goto_126

    .line 1167
    :cond_107
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->faultStateCallBack:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$FaultStateCallBack;

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v8}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    iget-boolean v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showIgnoreBtn:Z

    invoke-interface {p1, v0, v3}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$FaultStateCallBack;->showFaultCard(ZZ)V

    goto :goto_126

    .line 1161
    :cond_115
    :goto_115
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->faultStateCallBack:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$FaultStateCallBack;

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showIgnoreBtn:Z

    invoke-interface {p1, v1, v0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$FaultStateCallBack;->showFaultCard(ZZ)V

    goto :goto_126

    .line 1172
    :cond_11d
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->faultStateCallBack:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$FaultStateCallBack;

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->hasFault:Z

    iget-boolean v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showIgnoreBtn:Z

    invoke-interface {p1, v0, v3}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$FaultStateCallBack;->showFaultCard(ZZ)V

    .line 1176
    :cond_126
    :goto_126
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->faultStateCallBack:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$FaultStateCallBack;

    if-eqz p1, :cond_137

    .line 1177
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showSmallCardByOtherFault:Z

    if-nez v0, :cond_134

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showByBackFault:Z

    if-eqz v0, :cond_133

    goto :goto_134

    :cond_133
    move v1, v2

    :cond_134
    :goto_134
    invoke-interface {p1, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$FaultStateCallBack;->showSmallFaultCard(Z)V

    :cond_137
    return-void
.end method

.method private handleFrontSeatBelt(II)V
    .registers 5

    const/4 v0, 0x1

    if-eq p1, v0, :cond_d

    const/4 v1, 0x4

    if-eq p1, v1, :cond_7

    goto :goto_12

    .line 736
    :cond_7
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {p1, p2}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRFSeated(I)V

    goto :goto_12

    .line 733
    :cond_d
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {p1, p2}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLFSeated(I)V

    .line 739
    :goto_12
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarStatusViewLists:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_18
    :goto_18
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;

    if-eqz p2, :cond_18

    .line 741
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-interface {p2, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;->updateCarSeatStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    goto :goto_18

    .line 744
    :cond_2c
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLFSeated()I

    move-result p1

    if-eq p1, v0, :cond_4f

    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLFSeated()I

    move-result p1

    const/4 p2, 0x2

    if-eq p1, p2, :cond_4f

    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    .line 745
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRFSeated()I

    move-result p1

    if-eq p1, v0, :cond_4f

    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRFSeated()I

    move-result p1

    if-ne p1, p2, :cond_4e

    goto :goto_4f

    :cond_4e
    const/4 v0, 0x0

    :cond_4f
    :goto_4f
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showFaultCardDueToFrontSeatBelt:Z

    .line 746
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->checkCarInfo()V

    .line 747
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "handleFrontSeatBelt--showFaultCardDueToFrontSeatBelt:"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showFaultCardDueToFrontSeatBelt:Z

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "DockCardCarInfoUtil"

    invoke-static {p2, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private sendIgnoreMessage()V
    .registers 2

    const/4 v0, 0x1

    .line 1185
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showIgnoreBtn:Z

    .line 1186
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showByBackFault:Z

    return-void
.end method

.method private tireLeakFault()Z
    .registers 2

    .line 1055
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTireLeak()Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTireLeak()Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTireLeak()Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTireLeak()Z

    move-result v0

    if-eqz v0, :cond_21

    goto :goto_23

    :cond_21
    const/4 v0, 0x0

    goto :goto_24

    :cond_23
    :goto_23
    const/4 v0, 0x1

    :goto_24
    return v0
.end method

.method private tireLowBatteryFault()Z
    .registers 2

    .line 1050
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTireLowBattery()Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTireLowBattery()Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTireLowBattery()Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTireLowBattery()Z

    move-result v0

    if-eqz v0, :cond_21

    goto :goto_23

    :cond_21
    const/4 v0, 0x0

    goto :goto_24

    :cond_23
    :goto_23
    const/4 v0, 0x1

    :goto_24
    return v0
.end method

.method private tirePressureFault()Z
    .registers 2

    .line 1030
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTirePressureAbnormal()Z

    move-result v0

    if-nez v0, :cond_43

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTireTempAbnormal()Z

    move-result v0

    if-nez v0, :cond_43

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTirePressureAbnormal()Z

    move-result v0

    if-nez v0, :cond_43

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTireTempAbnormal()Z

    move-result v0

    if-nez v0, :cond_43

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTirePressureAbnormal()Z

    move-result v0

    if-nez v0, :cond_43

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTireTempAbnormal()Z

    move-result v0

    if-nez v0, :cond_43

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTirePressureAbnormal()Z

    move-result v0

    if-nez v0, :cond_43

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTireTempAbnormal()Z

    move-result v0

    if-eqz v0, :cond_41

    goto :goto_43

    :cond_41
    const/4 v0, 0x0

    goto :goto_44

    :cond_43
    :goto_43
    const/4 v0, 0x1

    :goto_44
    return v0
.end method

.method private tirePressureInvalidFault()Z
    .registers 2

    .line 1060
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLfInvalid()Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRfInvalid()Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLbInvalid()Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRbInvalid()Z

    move-result v0

    if-eqz v0, :cond_21

    goto :goto_23

    :cond_21
    const/4 v0, 0x0

    goto :goto_24

    :cond_23
    :goto_23
    const/4 v0, 0x1

    :goto_24
    return v0
.end method

.method private tirePressureNotLearnFault()Z
    .registers 2

    .line 1075
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLfNotLearn()Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLbNotLearn()Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRfNotLearn()Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRbNotLearn()Z

    move-result v0

    if-eqz v0, :cond_21

    goto :goto_23

    :cond_21
    const/4 v0, 0x0

    goto :goto_24

    :cond_23
    :goto_23
    const/4 v0, 0x1

    :goto_24
    return v0
.end method

.method private tirePressureSensorFault()Z
    .registers 2

    .line 1070
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFSensor()Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFSensor()Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBSensor()Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBSensor()Z

    move-result v0

    if-eqz v0, :cond_21

    goto :goto_23

    :cond_21
    const/4 v0, 0x0

    goto :goto_24

    :cond_23
    :goto_23
    const/4 v0, 0x1

    :goto_24
    return v0
.end method

.method private tireTempInvalidFault()Z
    .registers 2

    .line 1065
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTempInvalid()Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTempInvalid()Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTempInvalid()Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTempInvalid()Z

    move-result v0

    if-eqz v0, :cond_21

    goto :goto_23

    :cond_21
    const/4 v0, 0x0

    goto :goto_24

    :cond_23
    :goto_23
    const/4 v0, 0x1

    :goto_24
    return v0
.end method


# virtual methods
.method public fetchBackCover()V
    .registers 6

    const-string v0, "DockCardCarInfoUtil"

    .line 257
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    if-eqz v1, :cond_41

    const v2, 0x21400558

    const/4 v3, 0x0

    .line 260
    :try_start_a
    invoke-virtual {v1, v2, v3}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v1

    .line 261
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    const/4 v4, 0x1

    if-ne v1, v4, :cond_14

    move v3, v4

    :cond_14
    invoke-virtual {v2, v3}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setBackCoverOpen(Z)V

    .line 262
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->initLogBuilder:Ljava/lang/StringBuilder;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\nINIT-HZ_REAR_DOOR_ON--status:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_2d
    .catch Landroid/car/CarNotConnectedException; {:try_start_a .. :try_end_2d} :catch_38
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a .. :try_end_2d} :catch_2e

    goto :goto_41

    :catch_2e
    move-exception v1

    const-string v2, "Car not connected in fetchBackCover():"

    .line 267
    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 268
    invoke-virtual {v1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_41

    :catch_38
    move-exception v1

    const-string v2, "Car not connected in fetchBackCover(): "

    .line 264
    invoke-static {v0, v2}, Lcom/hozonauto/commonbase/log/LogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 265
    invoke-virtual {v1}, Ljava/lang/RuntimeException;->printStackTrace()V

    :cond_41
    :goto_41
    return-void
.end method

.method public fetchDoorStatus()V
    .registers 11

    const-string v0, "DockCardCarInfoUtil"

    .line 291
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    if-eqz v1, :cond_99

    const v2, 0x26400553

    const/4 v3, 0x1

    .line 294
    :try_start_a
    invoke-virtual {v1, v2, v3}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v1

    .line 295
    iget-object v4, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    const/4 v5, 0x4

    invoke-virtual {v4, v2, v5}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v4

    .line 296
    iget-object v5, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    const/16 v6, 0x10

    invoke-virtual {v5, v2, v6}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v5

    .line 297
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    const/16 v7, 0x40

    invoke-virtual {v6, v2, v7}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v2

    .line 298
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    const/4 v7, 0x0

    const/16 v8, 0xff

    if-eq v1, v8, :cond_30

    if-eqz v1, :cond_30

    move v9, v3

    goto :goto_31

    :cond_30
    move v9, v7

    :goto_31
    invoke-virtual {v6, v9}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLFDoorOpen(Z)V

    .line 299
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-eq v4, v8, :cond_3c

    if-eqz v4, :cond_3c

    move v9, v3

    goto :goto_3d

    :cond_3c
    move v9, v7

    :goto_3d
    invoke-virtual {v6, v9}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRFDoorOpen(Z)V

    .line 300
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-eq v5, v8, :cond_48

    if-eqz v5, :cond_48

    move v9, v3

    goto :goto_49

    :cond_48
    move v9, v7

    :goto_49
    invoke-virtual {v6, v9}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLBDoorOpen(Z)V

    .line 301
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-eq v2, v8, :cond_53

    if-eqz v2, :cond_53

    goto :goto_54

    :cond_53
    move v3, v7

    :goto_54
    invoke-virtual {v6, v3}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRBDoorOpen(Z)V

    .line 302
    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->initLogBuilder:Ljava/lang/StringBuilder;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\nINIT-HZ_DDCU1_DOORAJAR--lfStatus:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " rfStatus:"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " lbStatus\uff1a"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " rbStatus:"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_85
    .catch Landroid/car/CarNotConnectedException; {:try_start_a .. :try_end_85} :catch_90
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a .. :try_end_85} :catch_86

    goto :goto_99

    :catch_86
    move-exception v1

    const-string v2, "Car not connected in fetchDoorStatus():"

    .line 307
    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 308
    invoke-virtual {v1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_99

    :catch_90
    move-exception v1

    const-string v2, "Car not connected in fetchDoorStatus(): "

    .line 304
    invoke-static {v0, v2}, Lcom/hozonauto/commonbase/log/LogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 305
    invoke-virtual {v1}, Ljava/lang/RuntimeException;->printStackTrace()V

    :cond_99
    :goto_99
    return-void
.end method

.method public fetchFrontCover()V
    .registers 6

    const-string v0, "DockCardCarInfoUtil"

    .line 274
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    if-eqz v1, :cond_41

    const v2, 0x21400551

    const/4 v3, 0x0

    .line 277
    :try_start_a
    invoke-virtual {v1, v2, v3}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v1

    .line 278
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    const/4 v4, 0x1

    if-ne v1, v4, :cond_14

    move v3, v4

    :cond_14
    invoke-virtual {v2, v3}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setFrontCoverOpen(Z)V

    .line 279
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->initLogBuilder:Ljava/lang/StringBuilder;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\nINIT-HZ_HOOD_AJAR_STATUS--status:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_2d
    .catch Landroid/car/CarNotConnectedException; {:try_start_a .. :try_end_2d} :catch_38
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a .. :try_end_2d} :catch_2e

    goto :goto_41

    :catch_2e
    move-exception v1

    const-string v2, "Car not connected in fetchFrontCover():"

    .line 284
    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 285
    invoke-virtual {v1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_41

    :catch_38
    move-exception v1

    const-string v2, "Car not connected in fetchFrontCover(): "

    .line 281
    invoke-static {v0, v2}, Lcom/hozonauto/commonbase/log/LogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 282
    invoke-virtual {v1}, Ljava/lang/RuntimeException;->printStackTrace()V

    :cond_41
    :goto_41
    return-void
.end method

.method public fetchGearStatus()V
    .registers 6

    const-string v0, "DockCardCarInfoUtil"

    .line 464
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    if-eqz v1, :cond_47

    const v2, 0x2140062c

    const/4 v3, 0x0

    .line 466
    :try_start_a
    invoke-virtual {v1, v2, v3}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_12

    move v3, v2

    .line 467
    :cond_12
    iput-boolean v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->isGearP:Z

    .line 468
    invoke-static {}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->getInstance()Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    move-result-object v2

    iget-boolean v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->isGearP:Z

    invoke-virtual {v2, v3}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->updateGearStatus(Z)V

    .line 469
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->initLogBuilder:Ljava/lang/StringBuilder;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\nINIT-HZ_GEAR_STATUS--gear:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_33
    .catch Landroid/car/CarNotConnectedException; {:try_start_a .. :try_end_33} :catch_3e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a .. :try_end_33} :catch_34

    goto :goto_47

    :catch_34
    move-exception v1

    const-string v2, "Car not connected in fetchGearStatus():"

    .line 474
    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 475
    invoke-virtual {v1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_47

    :catch_3e
    move-exception v1

    const-string v2, "Car not connected in fetchGearStatus(): "

    .line 471
    invoke-static {v0, v2}, Lcom/hozonauto/commonbase/log/LogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 472
    invoke-virtual {v1}, Ljava/lang/RuntimeException;->printStackTrace()V

    :cond_47
    :goto_47
    return-void
.end method

.method public fetchLearnSts()V
    .registers 11

    const-string v0, "DockCardCarInfoUtil"

    .line 434
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    if-eqz v1, :cond_c2

    .line 435
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v1

    if-nez v1, :cond_d

    return-void

    .line 440
    :cond_d
    :try_start_d
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    const v2, 0x2740190e

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v1

    .line 441
    iget-object v4, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    const/4 v5, 0x2

    invoke-virtual {v4, v2, v5}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v4

    .line 442
    iget-object v5, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    const/4 v6, 0x4

    invoke-virtual {v5, v2, v6}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v5

    .line 443
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    const/16 v7, 0x8

    invoke-virtual {v6, v2, v7}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v2

    .line 444
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    const v7, 0xffff

    const/4 v8, 0x0

    if-ne v1, v7, :cond_37

    move v9, v3

    goto :goto_38

    :cond_37
    move v9, v8

    :goto_38
    invoke-virtual {v6, v9}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLfTPMSTimeOut(Z)V

    .line 445
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v4, v7, :cond_41

    move v9, v3

    goto :goto_42

    :cond_41
    move v9, v8

    :goto_42
    invoke-virtual {v6, v9}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRfTPMSTimeOut(Z)V

    .line 446
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v5, v7, :cond_4b

    move v9, v3

    goto :goto_4c

    :cond_4b
    move v9, v8

    :goto_4c
    invoke-virtual {v6, v9}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLbTPMSTimeOut(Z)V

    .line 447
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v2, v7, :cond_55

    move v7, v3

    goto :goto_56

    :cond_55
    move v7, v8

    :goto_56
    invoke-virtual {v6, v7}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRbTPMSTimeOut(Z)V

    .line 448
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-nez v1, :cond_5f

    move v7, v3

    goto :goto_60

    :cond_5f
    move v7, v8

    :goto_60
    invoke-virtual {v6, v7}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLfNotLearn(Z)V

    .line 449
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-nez v4, :cond_69

    move v7, v3

    goto :goto_6a

    :cond_69
    move v7, v8

    :goto_6a
    invoke-virtual {v6, v7}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRfNotLearn(Z)V

    .line 450
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-nez v5, :cond_73

    move v7, v3

    goto :goto_74

    :cond_73
    move v7, v8

    :goto_74
    invoke-virtual {v6, v7}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLbNotLearn(Z)V

    .line 451
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-nez v2, :cond_7c

    goto :goto_7d

    :cond_7c
    move v3, v8

    :goto_7d
    invoke-virtual {v6, v3}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRbNotLearn(Z)V

    .line 452
    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->initLogBuilder:Ljava/lang/StringBuilder;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\nINIT-HZ_TYRE_LEARNT_STATUS--lfStatus:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " rfStatus:"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " lbStatus:"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " rbStatus:"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_ae
    .catch Landroid/car/CarNotConnectedException; {:try_start_d .. :try_end_ae} :catch_b9
    .catch Ljava/lang/IllegalArgumentException; {:try_start_d .. :try_end_ae} :catch_af

    goto :goto_c2

    :catch_af
    move-exception v1

    const-string v2, "Car not connected in fetchLearnSts():"

    .line 457
    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 458
    invoke-virtual {v1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_c2

    :catch_b9
    move-exception v1

    const-string v2, "Car not connected in fetchLearnSts(): "

    .line 454
    invoke-static {v0, v2}, Lcom/hozonauto/commonbase/log/LogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 455
    invoke-virtual {v1}, Ljava/lang/RuntimeException;->printStackTrace()V

    :cond_c2
    :goto_c2
    return-void
.end method

.method public fetchSeatStatus()V
    .registers 11

    const-string v0, "DockCardCarInfoUtil"

    .line 140
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    if-eqz v1, :cond_d1

    const/4 v2, 0x1

    const v3, 0x25400642

    .line 143
    :try_start_a
    invoke-virtual {v1, v3, v2}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v1

    .line 144
    iget-object v4, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    const/4 v5, 0x4

    invoke-virtual {v4, v3, v5}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v4

    .line 145
    iget-object v5, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    const/16 v6, 0x10

    invoke-virtual {v5, v3, v6}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v5

    .line 146
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    const/16 v7, 0x20

    invoke-virtual {v6, v3, v7}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v6

    .line 147
    iget-object v7, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    const/16 v8, 0x40

    invoke-virtual {v7, v3, v8}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v3

    .line 148
    iget-object v7, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->initLogBuilder:Ljava/lang/StringBuilder;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\nINIT-HZ_CDCS_SEATBELTRMD--lfStatus:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " rfStatus:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " lbStatus\uff1a"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " mbStatus:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " rbStatus:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 149
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v7

    const/4 v8, 0x0

    if-eqz v7, :cond_7c

    const v7, 0xffff

    if-ne v1, v7, :cond_70

    move v1, v8

    :cond_70
    if-ne v4, v7, :cond_73

    move v4, v8

    :cond_73
    if-ne v5, v7, :cond_76

    move v5, v8

    :cond_76
    if-ne v6, v7, :cond_79

    move v6, v8

    :cond_79
    if-ne v3, v7, :cond_7c

    move v3, v8

    .line 156
    :cond_7c
    iget-object v7, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v7, v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLFSeated(I)V

    .line 157
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v1, v4}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRFSeated(I)V

    .line 158
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v1, v5}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLBSeated(I)V

    .line 159
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v1, v6}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setMBSeated(I)V

    .line 160
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v1, v3}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRBSeated(I)V

    .line 162
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLFSeated()I

    move-result v1

    if-eq v1, v2, :cond_b8

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLFSeated()I

    move-result v1

    const/4 v3, 0x2

    if-eq v1, v3, :cond_b8

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    .line 163
    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRFSeated()I

    move-result v1

    if-eq v1, v2, :cond_b8

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRFSeated()I

    move-result v1

    if-ne v1, v3, :cond_b7

    goto :goto_b8

    :cond_b7
    move v2, v8

    :cond_b8
    :goto_b8
    iput-boolean v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showFaultCardDueToFrontSeatBelt:Z

    .line 164
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->checkSeatBeltDisplayCondition()V
    :try_end_bd
    .catch Landroid/car/CarNotConnectedException; {:try_start_a .. :try_end_bd} :catch_c8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a .. :try_end_bd} :catch_be

    goto :goto_d1

    :catch_be
    move-exception v1

    const-string v2, "Car not connected in fetchSeatStatus():"

    .line 169
    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 170
    invoke-virtual {v1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_d1

    :catch_c8
    move-exception v1

    const-string v2, "Car not connected in fetchSeatStatus(): "

    .line 166
    invoke-static {v0, v2}, Lcom/hozonauto/commonbase/log/LogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 167
    invoke-virtual {v1}, Ljava/lang/RuntimeException;->printStackTrace()V

    :cond_d1
    :goto_d1
    return-void
.end method

.method public fetchTireLowBattery()V
    .registers 11

    const-string v0, "DockCardCarInfoUtil"

    .line 314
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    if-eqz v1, :cond_ba

    const v2, 0x2540057e

    const/4 v3, 0x1

    .line 317
    :try_start_a
    invoke-virtual {v1, v2, v3}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v1

    .line 318
    iget-object v4, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    const/4 v5, 0x4

    invoke-virtual {v4, v2, v5}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v4

    .line 319
    iget-object v5, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    const/16 v6, 0x10

    invoke-virtual {v5, v2, v6}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v5

    .line 320
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    const/16 v7, 0x40

    invoke-virtual {v6, v2, v7}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v2

    .line 321
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    const v7, 0xffff

    const/4 v8, 0x0

    if-ne v1, v7, :cond_2f

    move v9, v3

    goto :goto_30

    :cond_2f
    move v9, v8

    :goto_30
    invoke-virtual {v6, v9}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLfTPMSTimeOut(Z)V

    .line 322
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v4, v7, :cond_39

    move v9, v3

    goto :goto_3a

    :cond_39
    move v9, v8

    :goto_3a
    invoke-virtual {v6, v9}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRfTPMSTimeOut(Z)V

    .line 323
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v5, v7, :cond_43

    move v9, v3

    goto :goto_44

    :cond_43
    move v9, v8

    :goto_44
    invoke-virtual {v6, v9}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLbTPMSTimeOut(Z)V

    .line 324
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v2, v7, :cond_4d

    move v7, v3

    goto :goto_4e

    :cond_4d
    move v7, v8

    :goto_4e
    invoke-virtual {v6, v7}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRbTPMSTimeOut(Z)V

    .line 325
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v1, v3, :cond_57

    move v7, v3

    goto :goto_58

    :cond_57
    move v7, v8

    :goto_58
    invoke-virtual {v6, v7}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLFTireLowBattery(Z)V

    .line 326
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v4, v3, :cond_61

    move v7, v3

    goto :goto_62

    :cond_61
    move v7, v8

    :goto_62
    invoke-virtual {v6, v7}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRFTireLowBattery(Z)V

    .line 327
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v5, v3, :cond_6b

    move v7, v3

    goto :goto_6c

    :cond_6b
    move v7, v8

    :goto_6c
    invoke-virtual {v6, v7}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLBTireLowBattery(Z)V

    .line 328
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v2, v3, :cond_74

    goto :goto_75

    :cond_74
    move v3, v8

    :goto_75
    invoke-virtual {v6, v3}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRBTireLowBattery(Z)V

    .line 329
    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->initLogBuilder:Ljava/lang/StringBuilder;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\nHZ_BDCS4_TYRE_LOWBATTERY--lfBattery:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " rfBattery:"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " lbBattery\uff1a"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " rbBattery:"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_a6
    .catch Landroid/car/CarNotConnectedException; {:try_start_a .. :try_end_a6} :catch_b1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a .. :try_end_a6} :catch_a7

    goto :goto_ba

    :catch_a7
    move-exception v1

    const-string v2, "Car not connected in fetchTireLowBattery():"

    .line 334
    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 335
    invoke-virtual {v1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_ba

    :catch_b1
    move-exception v1

    const-string v2, "Car not connected in fetchTireLowBattery(): "

    .line 331
    invoke-static {v0, v2}, Lcom/hozonauto/commonbase/log/LogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 332
    invoke-virtual {v1}, Ljava/lang/RuntimeException;->printStackTrace()V

    :cond_ba
    :goto_ba
    return-void
.end method

.method public fetchTirePresWarn()V
    .registers 12

    const-string v0, "DockCardCarInfoUtil"

    .line 341
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    if-eqz v1, :cond_c7

    const v2, 0x2540057a

    const/4 v3, 0x1

    .line 344
    :try_start_a
    invoke-virtual {v1, v2, v3}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v1

    .line 345
    iget-object v4, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    const/4 v5, 0x4

    invoke-virtual {v4, v2, v5}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v4

    .line 346
    iget-object v5, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    const/16 v6, 0x10

    invoke-virtual {v5, v2, v6}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v5

    .line 347
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    const/16 v7, 0x40

    invoke-virtual {v6, v2, v7}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v2

    .line 348
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    const v7, 0xffff

    const/4 v8, 0x0

    if-ne v1, v7, :cond_2f

    move v9, v3

    goto :goto_30

    :cond_2f
    move v9, v8

    :goto_30
    invoke-virtual {v6, v9}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLfTPMSTimeOut(Z)V

    .line 349
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v4, v7, :cond_39

    move v9, v3

    goto :goto_3a

    :cond_39
    move v9, v8

    :goto_3a
    invoke-virtual {v6, v9}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRfTPMSTimeOut(Z)V

    .line 350
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v5, v7, :cond_43

    move v9, v3

    goto :goto_44

    :cond_43
    move v9, v8

    :goto_44
    invoke-virtual {v6, v9}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLbTPMSTimeOut(Z)V

    .line 351
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v2, v7, :cond_4d

    move v7, v3

    goto :goto_4e

    :cond_4d
    move v7, v8

    :goto_4e
    invoke-virtual {v6, v7}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRbTPMSTimeOut(Z)V

    .line 352
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    const/4 v7, 0x2

    const/4 v9, 0x3

    if-eq v1, v9, :cond_5c

    if-ne v1, v7, :cond_5a

    goto :goto_5c

    :cond_5a
    move v10, v8

    goto :goto_5d

    :cond_5c
    :goto_5c
    move v10, v3

    :goto_5d
    invoke-virtual {v6, v10}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLFTirePressureAbnormal(Z)V

    .line 353
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-eq v4, v9, :cond_69

    if-ne v4, v7, :cond_67

    goto :goto_69

    :cond_67
    move v10, v8

    goto :goto_6a

    :cond_69
    :goto_69
    move v10, v3

    :goto_6a
    invoke-virtual {v6, v10}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRFTirePressureAbnormal(Z)V

    .line 354
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-eq v5, v9, :cond_76

    if-ne v5, v7, :cond_74

    goto :goto_76

    :cond_74
    move v10, v8

    goto :goto_77

    :cond_76
    :goto_76
    move v10, v3

    :goto_77
    invoke-virtual {v6, v10}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLBTirePressureAbnormal(Z)V

    .line 355
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-eq v2, v9, :cond_82

    if-ne v2, v7, :cond_81

    goto :goto_82

    :cond_81
    move v3, v8

    :cond_82
    :goto_82
    invoke-virtual {v6, v3}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRBTirePressureAbnormal(Z)V

    .line 356
    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->initLogBuilder:Ljava/lang/StringBuilder;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\nINIT-HZ_BDCS4_TYRE_PRESSUREWARN--lfStatus:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " rfStatus:"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " lbStatus\uff1a"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " rbStatus:"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_b3
    .catch Landroid/car/CarNotConnectedException; {:try_start_a .. :try_end_b3} :catch_be
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a .. :try_end_b3} :catch_b4

    goto :goto_c7

    :catch_b4
    move-exception v1

    const-string v2, "Car not connected in fetchTirePresWarn():"

    .line 361
    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 362
    invoke-virtual {v1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_c7

    :catch_be
    move-exception v1

    const-string v2, "Car not connected in fetchTirePresWarn(): "

    .line 358
    invoke-static {v0, v2}, Lcom/hozonauto/commonbase/log/LogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 359
    invoke-virtual {v1}, Ljava/lang/RuntimeException;->printStackTrace()V

    :cond_c7
    :goto_c7
    return-void
.end method

.method public fetchTirePressure()V
    .registers 10

    const-string v0, "DockCardCarInfoUtil"

    .line 368
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    if-eqz v1, :cond_cd

    .line 371
    :try_start_6
    const-class v2, [Ljava/lang/Float;

    const v3, 0x2161057f

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4}, Landroid/car/hardware/property/CarPropertyManager;->getProperty(Ljava/lang/Class;II)Landroid/car/hardware/CarPropertyValue;

    move-result-object v1

    if-nez v1, :cond_18

    const-string v1, "INIT-HZ_BDCS4_TYRE_PRESSURE---pressure is NULL"

    .line 373
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 376
    :cond_18
    invoke-virtual {v1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/Float;

    if-nez v1, :cond_26

    const-string v1, "INIT-HZ_BDCS4_TYRE_PRESSURE---preValue is NULL"

    .line 378
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 381
    :cond_26
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->initLogBuilder:Ljava/lang/StringBuilder;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\nINIT-HZ_BDCS4_TYRE_PRESSURE---value: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 382
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    aget-object v3, v1, v4

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    const/high16 v5, 0x437f0000    # 255.0f

    cmpl-float v3, v3, v5

    const/4 v6, 0x1

    if-nez v3, :cond_51

    move v3, v6

    goto :goto_52

    :cond_51
    move v3, v4

    :goto_52
    invoke-virtual {v2, v3}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLfInvalid(Z)V

    .line 383
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    aget-object v3, v1, v6

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    cmpl-float v3, v3, v5

    if-nez v3, :cond_63

    move v3, v6

    goto :goto_64

    :cond_63
    move v3, v4

    :goto_64
    invoke-virtual {v2, v3}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRfInvalid(Z)V

    .line 384
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    const/4 v3, 0x2

    aget-object v7, v1, v3

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v7

    cmpl-float v7, v7, v5

    if-nez v7, :cond_76

    move v7, v6

    goto :goto_77

    :cond_76
    move v7, v4

    :goto_77
    invoke-virtual {v2, v7}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLbInvalid(Z)V

    .line 385
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    const/4 v7, 0x3

    aget-object v8, v1, v7

    invoke-virtual {v8}, Ljava/lang/Float;->floatValue()F

    move-result v8

    cmpl-float v5, v8, v5

    if-nez v5, :cond_89

    move v5, v6

    goto :goto_8a

    :cond_89
    move v5, v4

    :goto_8a
    invoke-virtual {v2, v5}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRbInvalid(Z)V

    .line 386
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    aget-object v4, v1, v4

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    invoke-virtual {v2, v4}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setlFPressure(F)V

    .line 387
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    aget-object v4, v1, v6

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    invoke-virtual {v2, v4}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setrFPressure(F)V

    .line 388
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    aget-object v3, v1, v3

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setlBPressure(F)V

    .line 389
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    aget-object v1, v1, v7

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-virtual {v2, v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setrBPressure(F)V
    :try_end_b9
    .catch Landroid/car/CarNotConnectedException; {:try_start_6 .. :try_end_b9} :catch_c4
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6 .. :try_end_b9} :catch_ba

    goto :goto_cd

    :catch_ba
    move-exception v1

    const-string v2, "Car not connected in fetchTirePressure():"

    .line 394
    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 395
    invoke-virtual {v1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_cd

    :catch_c4
    move-exception v1

    const-string v2, "Car not connected in fetchTirePressure(): "

    .line 391
    invoke-static {v0, v2}, Lcom/hozonauto/commonbase/log/LogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 392
    invoke-virtual {v1}, Ljava/lang/RuntimeException;->printStackTrace()V

    :cond_cd
    :goto_cd
    return-void
.end method

.method public fetchTireQuickLeak()V
    .registers 11

    const-string v0, "DockCardCarInfoUtil"

    .line 203
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    if-eqz v1, :cond_ba

    const v2, 0x2540057c

    const/4 v3, 0x1

    .line 206
    :try_start_a
    invoke-virtual {v1, v2, v3}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v1

    .line 207
    iget-object v4, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    const/4 v5, 0x4

    invoke-virtual {v4, v2, v5}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v4

    .line 208
    iget-object v5, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    const/16 v6, 0x10

    invoke-virtual {v5, v2, v6}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v5

    .line 209
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    const/16 v7, 0x40

    invoke-virtual {v6, v2, v7}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v2

    .line 210
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    const v7, 0xffff

    const/4 v8, 0x0

    if-ne v1, v7, :cond_2f

    move v9, v3

    goto :goto_30

    :cond_2f
    move v9, v8

    :goto_30
    invoke-virtual {v6, v9}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLfTPMSTimeOut(Z)V

    .line 211
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v4, v7, :cond_39

    move v9, v3

    goto :goto_3a

    :cond_39
    move v9, v8

    :goto_3a
    invoke-virtual {v6, v9}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRfTPMSTimeOut(Z)V

    .line 212
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v5, v7, :cond_43

    move v9, v3

    goto :goto_44

    :cond_43
    move v9, v8

    :goto_44
    invoke-virtual {v6, v9}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLbTPMSTimeOut(Z)V

    .line 213
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v2, v7, :cond_4d

    move v7, v3

    goto :goto_4e

    :cond_4d
    move v7, v8

    :goto_4e
    invoke-virtual {v6, v7}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRbTPMSTimeOut(Z)V

    .line 214
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v1, v3, :cond_57

    move v7, v3

    goto :goto_58

    :cond_57
    move v7, v8

    :goto_58
    invoke-virtual {v6, v7}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLFTireLeak(Z)V

    .line 215
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v4, v3, :cond_61

    move v7, v3

    goto :goto_62

    :cond_61
    move v7, v8

    :goto_62
    invoke-virtual {v6, v7}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRFTireLeak(Z)V

    .line 216
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v5, v3, :cond_6b

    move v7, v3

    goto :goto_6c

    :cond_6b
    move v7, v8

    :goto_6c
    invoke-virtual {v6, v7}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLBTireLeak(Z)V

    .line 217
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v2, v3, :cond_74

    goto :goto_75

    :cond_74
    move v3, v8

    :goto_75
    invoke-virtual {v6, v3}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRBTireLeak(Z)V

    .line 218
    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->initLogBuilder:Ljava/lang/StringBuilder;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\nINIT-HZ_BDCS4_TYRE_QUCIKLEAK--lfLeak:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " rfLeak:"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " lbLeak\uff1a"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " rbLeak:"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_a6
    .catch Landroid/car/CarNotConnectedException; {:try_start_a .. :try_end_a6} :catch_b1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a .. :try_end_a6} :catch_a7

    goto :goto_ba

    :catch_a7
    move-exception v1

    const-string v2, "Car not connected in fetchTireQuickLeak():"

    .line 223
    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 224
    invoke-virtual {v1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_ba

    :catch_b1
    move-exception v1

    const-string v2, "Car not connected in fetchTireQuickLeak(): "

    .line 220
    invoke-static {v0, v2}, Lcom/hozonauto/commonbase/log/LogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 221
    invoke-virtual {v1}, Ljava/lang/RuntimeException;->printStackTrace()V

    :cond_ba
    :goto_ba
    return-void
.end method

.method public fetchTireSensorFailure()V
    .registers 11

    const-string v0, "DockCardCarInfoUtil"

    .line 230
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    if-eqz v1, :cond_ba

    const v2, 0x2540057d

    const/4 v3, 0x1

    .line 233
    :try_start_a
    invoke-virtual {v1, v2, v3}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v1

    .line 234
    iget-object v4, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    const/4 v5, 0x4

    invoke-virtual {v4, v2, v5}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v4

    .line 235
    iget-object v5, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    const/16 v6, 0x10

    invoke-virtual {v5, v2, v6}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v5

    .line 236
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    const/16 v7, 0x40

    invoke-virtual {v6, v2, v7}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v2

    .line 237
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    const v7, 0xffff

    const/4 v8, 0x0

    if-ne v1, v7, :cond_2f

    move v9, v3

    goto :goto_30

    :cond_2f
    move v9, v8

    :goto_30
    invoke-virtual {v6, v9}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLfTPMSTimeOut(Z)V

    .line 238
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v4, v7, :cond_39

    move v9, v3

    goto :goto_3a

    :cond_39
    move v9, v8

    :goto_3a
    invoke-virtual {v6, v9}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRfTPMSTimeOut(Z)V

    .line 239
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v5, v7, :cond_43

    move v9, v3

    goto :goto_44

    :cond_43
    move v9, v8

    :goto_44
    invoke-virtual {v6, v9}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLbTPMSTimeOut(Z)V

    .line 240
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v2, v7, :cond_4d

    move v7, v3

    goto :goto_4e

    :cond_4d
    move v7, v8

    :goto_4e
    invoke-virtual {v6, v7}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRbTPMSTimeOut(Z)V

    .line 241
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v1, v3, :cond_57

    move v7, v3

    goto :goto_58

    :cond_57
    move v7, v8

    :goto_58
    invoke-virtual {v6, v7}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLFSensor(Z)V

    .line 242
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v4, v3, :cond_61

    move v7, v3

    goto :goto_62

    :cond_61
    move v7, v8

    :goto_62
    invoke-virtual {v6, v7}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRFSensor(Z)V

    .line 243
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v5, v3, :cond_6b

    move v7, v3

    goto :goto_6c

    :cond_6b
    move v7, v8

    :goto_6c
    invoke-virtual {v6, v7}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLBSensor(Z)V

    .line 244
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v2, v3, :cond_74

    goto :goto_75

    :cond_74
    move v3, v8

    :goto_75
    invoke-virtual {v6, v3}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRBSensor(Z)V

    .line 245
    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->initLogBuilder:Ljava/lang/StringBuilder;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\nINIT-HZ_BDCS4_TYRE_SENSORFAILURE--lfSensor:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " rfSensor:"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " lbSensor\uff1a"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " rbSensor:"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_a6
    .catch Landroid/car/CarNotConnectedException; {:try_start_a .. :try_end_a6} :catch_b1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a .. :try_end_a6} :catch_a7

    goto :goto_ba

    :catch_a7
    move-exception v1

    const-string v2, "Car not connected in fetchTireSensorFailure():"

    .line 250
    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 251
    invoke-virtual {v1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_ba

    :catch_b1
    move-exception v1

    const-string v2, "Car not connected in fetchTireSensorFailure(): "

    .line 247
    invoke-static {v0, v2}, Lcom/hozonauto/commonbase/log/LogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 248
    invoke-virtual {v1}, Ljava/lang/RuntimeException;->printStackTrace()V

    :cond_ba
    :goto_ba
    return-void
.end method

.method public fetchTireTemp()V
    .registers 10

    const-string v0, "DockCardCarInfoUtil"

    .line 401
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    if-eqz v1, :cond_c5

    .line 404
    :try_start_6
    const-class v2, [Ljava/lang/Integer;

    const v3, 0x21410580

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4}, Landroid/car/hardware/property/CarPropertyManager;->getProperty(Ljava/lang/Class;II)Landroid/car/hardware/CarPropertyValue;

    move-result-object v1

    if-nez v1, :cond_18

    const-string v1, "INIT-HZ_BDCS4_TYRE_TEMPERATURE---temperature is NULL"

    .line 406
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 409
    :cond_18
    invoke-virtual {v1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/Integer;

    if-nez v1, :cond_26

    const-string v1, "INIT-HZ_BDCS4_TYRE_TEMPERATURE---tempValue is NULL"

    .line 411
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 414
    :cond_26
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->initLogBuilder:Ljava/lang/StringBuilder;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\nINIT-HZ_BDCS4_TYRE_TEMPERATURE---value: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 415
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    aget-object v3, v1, v4

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/16 v5, 0xff

    const/4 v6, 0x1

    if-ne v3, v5, :cond_4f

    move v3, v6

    goto :goto_50

    :cond_4f
    move v3, v4

    :goto_50
    invoke-virtual {v2, v3}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLFTempInvalid(Z)V

    .line 416
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    aget-object v3, v1, v6

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v3, v5, :cond_5f

    move v3, v6

    goto :goto_60

    :cond_5f
    move v3, v4

    :goto_60
    invoke-virtual {v2, v3}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRFTempInvalid(Z)V

    .line 417
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    const/4 v3, 0x2

    aget-object v7, v1, v3

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    if-ne v7, v5, :cond_70

    move v7, v6

    goto :goto_71

    :cond_70
    move v7, v4

    :goto_71
    invoke-virtual {v2, v7}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLBTempInvalid(Z)V

    .line 418
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    const/4 v7, 0x3

    aget-object v8, v1, v7

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    if-ne v8, v5, :cond_81

    move v5, v6

    goto :goto_82

    :cond_81
    move v5, v4

    :goto_82
    invoke-virtual {v2, v5}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRBTempInvalid(Z)V

    .line 419
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    aget-object v4, v1, v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setlFTemp(I)V

    .line 420
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    aget-object v4, v1, v6

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setrFTemp(I)V

    .line 421
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    aget-object v3, v1, v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setlBTemp(I)V

    .line 422
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    aget-object v1, v1, v7

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v2, v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setrBTemp(I)V
    :try_end_b1
    .catch Landroid/car/CarNotConnectedException; {:try_start_6 .. :try_end_b1} :catch_bc
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6 .. :try_end_b1} :catch_b2

    goto :goto_c5

    :catch_b2
    move-exception v1

    const-string v2, "Car not connected in fetchTireTemp():"

    .line 427
    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 428
    invoke-virtual {v1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_c5

    :catch_bc
    move-exception v1

    const-string v2, "Car not connected in fetchTireTemp(): "

    .line 424
    invoke-static {v0, v2}, Lcom/hozonauto/commonbase/log/LogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 425
    invoke-virtual {v1}, Ljava/lang/RuntimeException;->printStackTrace()V

    :cond_c5
    :goto_c5
    return-void
.end method

.method public fetchTireTempWarn()V
    .registers 11

    const-string v0, "DockCardCarInfoUtil"

    .line 176
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    if-eqz v1, :cond_ba

    const v2, 0x2540057b

    const/4 v3, 0x1

    .line 179
    :try_start_a
    invoke-virtual {v1, v2, v3}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v1

    .line 180
    iget-object v4, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    const/4 v5, 0x4

    invoke-virtual {v4, v2, v5}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v4

    .line 181
    iget-object v5, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    const/16 v6, 0x10

    invoke-virtual {v5, v2, v6}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v5

    .line 182
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    const/16 v7, 0x40

    invoke-virtual {v6, v2, v7}, Landroid/car/hardware/property/CarPropertyManager;->getIntProperty(II)I

    move-result v2

    .line 183
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    const v7, 0xffff

    const/4 v8, 0x0

    if-ne v1, v7, :cond_2f

    move v9, v3

    goto :goto_30

    :cond_2f
    move v9, v8

    :goto_30
    invoke-virtual {v6, v9}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLfTPMSTimeOut(Z)V

    .line 184
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v4, v7, :cond_39

    move v9, v3

    goto :goto_3a

    :cond_39
    move v9, v8

    :goto_3a
    invoke-virtual {v6, v9}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRfTPMSTimeOut(Z)V

    .line 185
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v5, v7, :cond_43

    move v9, v3

    goto :goto_44

    :cond_43
    move v9, v8

    :goto_44
    invoke-virtual {v6, v9}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLbTPMSTimeOut(Z)V

    .line 186
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v2, v7, :cond_4d

    move v7, v3

    goto :goto_4e

    :cond_4d
    move v7, v8

    :goto_4e
    invoke-virtual {v6, v7}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRbTPMSTimeOut(Z)V

    .line 187
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v1, v3, :cond_57

    move v7, v3

    goto :goto_58

    :cond_57
    move v7, v8

    :goto_58
    invoke-virtual {v6, v7}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLFTireTempAbnormal(Z)V

    .line 188
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v4, v3, :cond_61

    move v7, v3

    goto :goto_62

    :cond_61
    move v7, v8

    :goto_62
    invoke-virtual {v6, v7}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRFTireTempAbnormal(Z)V

    .line 189
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v5, v3, :cond_6b

    move v7, v3

    goto :goto_6c

    :cond_6b
    move v7, v8

    :goto_6c
    invoke-virtual {v6, v7}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLBTireTempAbnormal(Z)V

    .line 190
    iget-object v6, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v2, v3, :cond_74

    goto :goto_75

    :cond_74
    move v3, v8

    :goto_75
    invoke-virtual {v6, v3}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRBTireTempAbnormal(Z)V

    .line 191
    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->initLogBuilder:Ljava/lang/StringBuilder;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\nINIT-HZ_BDCS4_TYRE_TEMPERATUREWARN--lfStatus:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " rfStatus:"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " lbStatus\uff1a"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " rbStatus:"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_a6
    .catch Landroid/car/CarNotConnectedException; {:try_start_a .. :try_end_a6} :catch_b1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a .. :try_end_a6} :catch_a7

    goto :goto_ba

    :catch_a7
    move-exception v1

    const-string v2, "Car not connected in fetchTireTempWarn():"

    .line 196
    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 197
    invoke-virtual {v1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_ba

    :catch_b1
    move-exception v1

    const-string v2, "Car not connected in fetchTireTempWarn(): "

    .line 193
    invoke-static {v0, v2}, Lcom/hozonauto/commonbase/log/LogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 194
    invoke-virtual {v1}, Ljava/lang/RuntimeException;->printStackTrace()V

    :cond_ba
    :goto_ba
    return-void
.end method

.method public handleBackCoverUpdate(Landroid/car/hardware/CarPropertyValue;)V
    .registers 5

    .line 831
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 832
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getAreaId()I

    move-result p1

    .line 833
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onChangeEvent:HZ_REAR_DOOR_ON---value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " area: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "DockCardCarInfoUtil"

    invoke-static {v1, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 834
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    const/4 v1, 0x1

    if-ne v0, v1, :cond_32

    goto :goto_33

    :cond_32
    const/4 v1, 0x0

    :goto_33
    invoke-virtual {p1, v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setBackCoverOpen(Z)V

    .line 835
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarStatusViewLists:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3c
    :goto_3c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_50

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;

    if-eqz v0, :cond_3c

    .line 837
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-interface {v0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;->updateCarCoverStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    goto :goto_3c

    .line 840
    :cond_50
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->checkCarInfo()V

    return-void
.end method

.method public handleClearRuntime(Landroid/car/hardware/CarPropertyValue;)V
    .registers 6

    .line 849
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 850
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onChangeEvent-HZ_POWER_MODE: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DockCardCarInfoUtil"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x2

    if-ne p1, v0, :cond_61

    const/4 p1, 0x0

    .line 852
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->leftBeltTag:Z

    .line 853
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->midBeltTag:Z

    .line 854
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->rightBeltTag:Z

    .line 855
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->leftBeltStatus:[I

    const/4 v2, -0x1

    aput v2, v0, p1

    const/4 v3, 0x1

    .line 856
    aput p1, v0, v3

    .line 857
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->midBeltStatus:[I

    aput v2, v0, p1

    .line 858
    aput p1, v0, v3

    .line 859
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->rightBeltStatus:[I

    aput v2, v0, p1

    .line 860
    aput p1, v0, v3

    .line 862
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->requestRefresh()V

    .line 863
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SET-HzVehiclePropertyIds.HZ_SEAT_ALARM_ON:1 mCarPropertyManager:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 864
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    if-eqz v0, :cond_61

    const v1, 0x21400f84

    .line 865
    invoke-virtual {v0, v1, p1, v3}, Landroid/car/hardware/property/CarPropertyManager;->setIntProperty(III)V

    :cond_61
    return-void
.end method

.method public handleDoorStatusUpdate(Landroid/car/hardware/CarPropertyValue;)V
    .registers 7

    .line 690
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 691
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getAreaId()I

    move-result p1

    .line 692
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onChangeEvent:HZ_DDCU1_DOORAJAR---value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " area: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "DockCardCarInfoUtil"

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    const/16 v2, 0xff

    const/4 v3, 0x1

    if-eq p1, v3, :cond_5f

    const/4 v4, 0x4

    if-eq p1, v4, :cond_54

    const/16 v4, 0x10

    if-eq p1, v4, :cond_49

    const/16 v4, 0x40

    if-eq p1, v4, :cond_3e

    goto :goto_69

    .line 704
    :cond_3e
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-eq v0, v2, :cond_45

    if-eqz v0, :cond_45

    move v1, v3

    :cond_45
    invoke-virtual {p1, v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRBDoorOpen(Z)V

    goto :goto_69

    .line 701
    :cond_49
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-eq v0, v2, :cond_50

    if-eqz v0, :cond_50

    move v1, v3

    :cond_50
    invoke-virtual {p1, v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLBDoorOpen(Z)V

    goto :goto_69

    .line 698
    :cond_54
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-eq v0, v2, :cond_5b

    if-eqz v0, :cond_5b

    move v1, v3

    :cond_5b
    invoke-virtual {p1, v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRFDoorOpen(Z)V

    goto :goto_69

    .line 695
    :cond_5f
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-eq v0, v2, :cond_66

    if-eqz v0, :cond_66

    move v1, v3

    :cond_66
    invoke-virtual {p1, v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLFDoorOpen(Z)V

    .line 707
    :goto_69
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarStatusViewLists:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_6f
    :goto_6f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_83

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;

    if-eqz v0, :cond_6f

    .line 709
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-interface {v0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;->updateCarDoorStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    goto :goto_6f

    .line 712
    :cond_83
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->checkCarInfo()V

    return-void
.end method

.method public handleFrontCoverUpdate(Landroid/car/hardware/CarPropertyValue;)V
    .registers 5

    .line 817
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 818
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getAreaId()I

    move-result p1

    .line 819
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onChangeEvent:HZ_HOOD_AJAR_STATUS---value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " area: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "DockCardCarInfoUtil"

    invoke-static {v1, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 820
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    const/4 v1, 0x1

    if-ne v0, v1, :cond_32

    goto :goto_33

    :cond_32
    const/4 v1, 0x0

    :goto_33
    invoke-virtual {p1, v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setFrontCoverOpen(Z)V

    .line 821
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarStatusViewLists:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3c
    :goto_3c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_50

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;

    if-eqz v0, :cond_3c

    .line 823
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-interface {v0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;->updateCarCoverStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    goto :goto_3c

    .line 826
    :cond_50
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->checkCarInfo()V

    return-void
.end method

.method public handleSeatStatusUpdate(Landroid/car/hardware/CarPropertyValue;)V
    .registers 5

    .line 717
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 718
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getAreaId()I

    move-result p1

    .line 719
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onChangeEvent:HZ_CDCS_SEATBELTRMD---value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " area: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "DockCardCarInfoUtil"

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 720
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v1

    if-eqz v1, :cond_38

    const v1, 0xffff

    if-ne v0, v1, :cond_38

    const/4 v0, 0x0

    :cond_38
    const/4 v1, 0x1

    if-eq p1, v1, :cond_43

    const/4 v1, 0x4

    if-ne p1, v1, :cond_3f

    goto :goto_43

    .line 726
    :cond_3f
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->handleBackSeatBelt(II)V

    goto :goto_46

    .line 724
    :cond_43
    :goto_43
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->handleFrontSeatBelt(II)V

    :goto_46
    return-void
.end method

.method public handleTireLowBatteryUpdate(Landroid/car/hardware/CarPropertyValue;)V
    .registers 7

    .line 596
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 597
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getAreaId()I

    move-result p1

    .line 598
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onChangeEvent:HZ_BDCS4_TYRE_LOWBATTERY--value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " area: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "DockCardCarInfoUtil"

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const v1, 0xffff

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq p1, v3, :cond_78

    const/4 v4, 0x4

    if-eq p1, v4, :cond_65

    const/16 v4, 0x10

    if-eq p1, v4, :cond_52

    const/16 v4, 0x40

    if-eq p1, v4, :cond_3f

    goto :goto_8a

    .line 613
    :cond_3f
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v0, v1, :cond_45

    move v1, v3

    goto :goto_46

    :cond_45
    move v1, v2

    :goto_46
    invoke-virtual {p1, v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRbTPMSTimeOut(Z)V

    .line 614
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v0, v3, :cond_4e

    move v2, v3

    :cond_4e
    invoke-virtual {p1, v2}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRBTireLowBattery(Z)V

    goto :goto_8a

    .line 609
    :cond_52
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v0, v1, :cond_58

    move v1, v3

    goto :goto_59

    :cond_58
    move v1, v2

    :goto_59
    invoke-virtual {p1, v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLbTPMSTimeOut(Z)V

    .line 610
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v0, v3, :cond_61

    move v2, v3

    :cond_61
    invoke-virtual {p1, v2}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLBTireLowBattery(Z)V

    goto :goto_8a

    .line 605
    :cond_65
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v0, v1, :cond_6b

    move v1, v3

    goto :goto_6c

    :cond_6b
    move v1, v2

    :goto_6c
    invoke-virtual {p1, v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRfTPMSTimeOut(Z)V

    .line 606
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v0, v3, :cond_74

    move v2, v3

    :cond_74
    invoke-virtual {p1, v2}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRFTireLowBattery(Z)V

    goto :goto_8a

    .line 601
    :cond_78
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v0, v1, :cond_7e

    move v1, v3

    goto :goto_7f

    :cond_7e
    move v1, v2

    :goto_7f
    invoke-virtual {p1, v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLfTPMSTimeOut(Z)V

    .line 602
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v0, v3, :cond_87

    move v2, v3

    :cond_87
    invoke-virtual {p1, v2}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLFTireLowBattery(Z)V

    .line 617
    :goto_8a
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarStatusViewLists:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_90
    :goto_90
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;

    if-eqz v0, :cond_90

    .line 619
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-interface {v0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;->updateCarTireStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    goto :goto_90

    .line 622
    :cond_a4
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->checkCarInfo()V

    return-void
.end method

.method public handleTirePresWarnUpdate(Landroid/car/hardware/CarPropertyValue;)V
    .registers 9

    .line 485
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 486
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getAreaId()I

    move-result p1

    .line 487
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onChangeEvent:HZ_BDCS4_TYRE_PRESSUREWARN---value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " area: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "DockCardCarInfoUtil"

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x2

    const/4 v2, 0x3

    const v3, 0xffff

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eq p1, v5, :cond_81

    const/4 v6, 0x4

    if-eq p1, v6, :cond_6c

    const/16 v6, 0x10

    if-eq p1, v6, :cond_57

    const/16 v6, 0x40

    if-eq p1, v6, :cond_42

    goto/16 :goto_95

    .line 502
    :cond_42
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v0, v3, :cond_48

    move v3, v5

    goto :goto_49

    :cond_48
    move v3, v4

    :goto_49
    invoke-virtual {p1, v3}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRbTPMSTimeOut(Z)V

    .line 503
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-eq v0, v2, :cond_52

    if-ne v0, v1, :cond_53

    :cond_52
    move v4, v5

    :cond_53
    invoke-virtual {p1, v4}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRBTirePressureAbnormal(Z)V

    goto :goto_95

    .line 498
    :cond_57
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v0, v3, :cond_5d

    move v3, v5

    goto :goto_5e

    :cond_5d
    move v3, v4

    :goto_5e
    invoke-virtual {p1, v3}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLbTPMSTimeOut(Z)V

    .line 499
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-eq v0, v2, :cond_67

    if-ne v0, v1, :cond_68

    :cond_67
    move v4, v5

    :cond_68
    invoke-virtual {p1, v4}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLBTirePressureAbnormal(Z)V

    goto :goto_95

    .line 494
    :cond_6c
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v0, v3, :cond_72

    move v3, v5

    goto :goto_73

    :cond_72
    move v3, v4

    :goto_73
    invoke-virtual {p1, v3}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRfTPMSTimeOut(Z)V

    .line 495
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-eq v0, v2, :cond_7c

    if-ne v0, v1, :cond_7d

    :cond_7c
    move v4, v5

    :cond_7d
    invoke-virtual {p1, v4}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRFTirePressureAbnormal(Z)V

    goto :goto_95

    .line 490
    :cond_81
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v0, v3, :cond_87

    move v3, v5

    goto :goto_88

    :cond_87
    move v3, v4

    :goto_88
    invoke-virtual {p1, v3}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLfTPMSTimeOut(Z)V

    .line 491
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-eq v0, v2, :cond_91

    if-ne v0, v1, :cond_92

    :cond_91
    move v4, v5

    :cond_92
    invoke-virtual {p1, v4}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLFTirePressureAbnormal(Z)V

    .line 506
    :goto_95
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarStatusViewLists:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_9b
    :goto_9b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_af

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;

    if-eqz v0, :cond_9b

    .line 508
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-interface {v0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;->updateCarTireStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    goto :goto_9b

    .line 511
    :cond_af
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->checkCarInfo()V

    return-void
.end method

.method public handleTirePressureUpdate(Landroid/car/hardware/CarPropertyValue;)V
    .registers 8

    .line 515
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Float;

    const-string v1, "DockCardCarInfoUtil"

    if-nez v0, :cond_10

    const-string p1, "onChangeEvent-HZ_BDCS4_TYRE_PRESSURE---value is NULL"

    .line 517
    invoke-static {v1, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 520
    :cond_10
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getAreaId()I

    move-result p1

    .line 521
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onChangeEvent:HZ_BDCS4_TYRE_PRESSURE---value: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " area: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 522
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    const/4 v1, 0x0

    aget-object v2, v0, v1

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    const/high16 v3, 0x437f0000    # 255.0f

    cmpl-float v2, v2, v3

    const/4 v4, 0x1

    if-nez v2, :cond_46

    move v2, v4

    goto :goto_47

    :cond_46
    move v2, v1

    :goto_47
    invoke-virtual {p1, v2}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLfInvalid(Z)V

    .line 523
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    aget-object v2, v0, v1

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-virtual {p1, v2}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setlFPressure(F)V

    .line 524
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    aget-object v2, v0, v4

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    cmpl-float v2, v2, v3

    if-nez v2, :cond_63

    move v2, v4

    goto :goto_64

    :cond_63
    move v2, v1

    :goto_64
    invoke-virtual {p1, v2}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRfInvalid(Z)V

    .line 525
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    aget-object v2, v0, v4

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-virtual {p1, v2}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setrFPressure(F)V

    .line 526
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    const/4 v2, 0x2

    aget-object v5, v0, v2

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    cmpl-float v5, v5, v3

    if-nez v5, :cond_81

    move v5, v4

    goto :goto_82

    :cond_81
    move v5, v1

    :goto_82
    invoke-virtual {p1, v5}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLbInvalid(Z)V

    .line 527
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    aget-object v2, v0, v2

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-virtual {p1, v2}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setlBPressure(F)V

    .line 528
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    const/4 v2, 0x3

    aget-object v5, v0, v2

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    cmpl-float v3, v5, v3

    if-nez v3, :cond_9e

    move v1, v4

    :cond_9e
    invoke-virtual {p1, v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRbInvalid(Z)V

    .line 529
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    aget-object v0, v0, v2

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-virtual {p1, v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setrBPressure(F)V

    .line 530
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarStatusViewLists:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_b2
    :goto_b2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;

    if-eqz v0, :cond_b2

    .line 532
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-interface {v0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;->updateCarTireStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    goto :goto_b2

    .line 535
    :cond_c6
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->checkCarInfo()V

    return-void
.end method

.method public handleTireQuickLeakUpdate(Landroid/car/hardware/CarPropertyValue;)V
    .registers 7

    .line 627
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 628
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getAreaId()I

    move-result p1

    .line 629
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onChangeEvent:HZ_BDCS4_TYRE_QUCIKLEAK--value"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " area: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "DockCardCarInfoUtil"

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const v1, 0xffff

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq p1, v3, :cond_78

    const/4 v4, 0x4

    if-eq p1, v4, :cond_65

    const/16 v4, 0x10

    if-eq p1, v4, :cond_52

    const/16 v4, 0x40

    if-eq p1, v4, :cond_3f

    goto :goto_8a

    .line 644
    :cond_3f
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v0, v1, :cond_45

    move v1, v3

    goto :goto_46

    :cond_45
    move v1, v2

    :goto_46
    invoke-virtual {p1, v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRbTPMSTimeOut(Z)V

    .line 645
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v0, v3, :cond_4e

    move v2, v3

    :cond_4e
    invoke-virtual {p1, v2}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRBTireLeak(Z)V

    goto :goto_8a

    .line 640
    :cond_52
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v0, v1, :cond_58

    move v1, v3

    goto :goto_59

    :cond_58
    move v1, v2

    :goto_59
    invoke-virtual {p1, v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLbTPMSTimeOut(Z)V

    .line 641
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v0, v3, :cond_61

    move v2, v3

    :cond_61
    invoke-virtual {p1, v2}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLBTireLeak(Z)V

    goto :goto_8a

    .line 636
    :cond_65
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v0, v1, :cond_6b

    move v1, v3

    goto :goto_6c

    :cond_6b
    move v1, v2

    :goto_6c
    invoke-virtual {p1, v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRfTPMSTimeOut(Z)V

    .line 637
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v0, v3, :cond_74

    move v2, v3

    :cond_74
    invoke-virtual {p1, v2}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRFTireLeak(Z)V

    goto :goto_8a

    .line 632
    :cond_78
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v0, v1, :cond_7e

    move v1, v3

    goto :goto_7f

    :cond_7e
    move v1, v2

    :goto_7f
    invoke-virtual {p1, v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLfTPMSTimeOut(Z)V

    .line 633
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v0, v3, :cond_87

    move v2, v3

    :cond_87
    invoke-virtual {p1, v2}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLFTireLeak(Z)V

    .line 648
    :goto_8a
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarStatusViewLists:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_90
    :goto_90
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;

    if-eqz v0, :cond_90

    .line 650
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-interface {v0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;->updateCarTireStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    goto :goto_90

    .line 653
    :cond_a4
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->checkCarInfo()V

    return-void
.end method

.method public handleTireSensorFailureUpdate(Landroid/car/hardware/CarPropertyValue;)V
    .registers 7

    .line 658
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 659
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getAreaId()I

    move-result p1

    .line 660
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onChangeEvent:HZ_BDCS4_TYRE_SENSORFAILURE---value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " area: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "DockCardCarInfoUtil"

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const v1, 0xffff

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq p1, v3, :cond_78

    const/4 v4, 0x4

    if-eq p1, v4, :cond_65

    const/16 v4, 0x10

    if-eq p1, v4, :cond_52

    const/16 v4, 0x40

    if-eq p1, v4, :cond_3f

    goto :goto_8a

    .line 675
    :cond_3f
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v0, v1, :cond_45

    move v1, v3

    goto :goto_46

    :cond_45
    move v1, v2

    :goto_46
    invoke-virtual {p1, v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRbTPMSTimeOut(Z)V

    .line 676
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v0, v3, :cond_4e

    move v2, v3

    :cond_4e
    invoke-virtual {p1, v2}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRBSensor(Z)V

    goto :goto_8a

    .line 671
    :cond_52
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v0, v1, :cond_58

    move v1, v3

    goto :goto_59

    :cond_58
    move v1, v2

    :goto_59
    invoke-virtual {p1, v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLbTPMSTimeOut(Z)V

    .line 672
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v0, v3, :cond_61

    move v2, v3

    :cond_61
    invoke-virtual {p1, v2}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLBSensor(Z)V

    goto :goto_8a

    .line 667
    :cond_65
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v0, v1, :cond_6b

    move v1, v3

    goto :goto_6c

    :cond_6b
    move v1, v2

    :goto_6c
    invoke-virtual {p1, v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRfTPMSTimeOut(Z)V

    .line 668
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v0, v3, :cond_74

    move v2, v3

    :cond_74
    invoke-virtual {p1, v2}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRFSensor(Z)V

    goto :goto_8a

    .line 663
    :cond_78
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v0, v1, :cond_7e

    move v1, v3

    goto :goto_7f

    :cond_7e
    move v1, v2

    :goto_7f
    invoke-virtual {p1, v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLfTPMSTimeOut(Z)V

    .line 664
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v0, v3, :cond_87

    move v2, v3

    :cond_87
    invoke-virtual {p1, v2}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLFSensor(Z)V

    .line 679
    :goto_8a
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarStatusViewLists:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_90
    :goto_90
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;

    if-eqz v0, :cond_90

    .line 681
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-interface {v0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;->updateCarTireStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    goto :goto_90

    .line 684
    :cond_a4
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->checkCarInfo()V

    return-void
.end method

.method public handleTireTempUpdate(Landroid/car/hardware/CarPropertyValue;)V
    .registers 8

    .line 570
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Integer;

    const-string v1, "DockCardCarInfoUtil"

    if-nez v0, :cond_10

    const-string p1, "onChangeEvent-HZ_BDCS4_TYRE_TEMPERATURE---value is NULL"

    .line 572
    invoke-static {v1, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 575
    :cond_10
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getAreaId()I

    move-result p1

    .line 576
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onChangeEvent:HZ_BDCS4_TYRE_TEMPERATURE---value: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " area: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 577
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    const/4 v1, 0x0

    aget-object v2, v0, v1

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/16 v3, 0xff

    const/4 v4, 0x1

    if-ne v2, v3, :cond_44

    move v2, v4

    goto :goto_45

    :cond_44
    move v2, v1

    :goto_45
    invoke-virtual {p1, v2}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLFTempInvalid(Z)V

    .line 578
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    aget-object v2, v0, v1

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {p1, v2}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setlFTemp(I)V

    .line 579
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    aget-object v2, v0, v4

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ne v2, v3, :cond_5f

    move v2, v4

    goto :goto_60

    :cond_5f
    move v2, v1

    :goto_60
    invoke-virtual {p1, v2}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRFTempInvalid(Z)V

    .line 580
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    aget-object v2, v0, v4

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {p1, v2}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setrFTemp(I)V

    .line 581
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    const/4 v2, 0x2

    aget-object v5, v0, v2

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-ne v5, v3, :cond_7b

    move v5, v4

    goto :goto_7c

    :cond_7b
    move v5, v1

    :goto_7c
    invoke-virtual {p1, v5}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLBTempInvalid(Z)V

    .line 582
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    aget-object v2, v0, v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {p1, v2}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setlBTemp(I)V

    .line 583
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    const/4 v2, 0x3

    aget-object v5, v0, v2

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-ne v5, v3, :cond_96

    move v1, v4

    :cond_96
    invoke-virtual {p1, v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRBTempInvalid(Z)V

    .line 584
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    aget-object v0, v0, v2

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setrBTemp(I)V

    .line 585
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarStatusViewLists:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_aa
    :goto_aa
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_be

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;

    if-eqz v0, :cond_aa

    .line 587
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-interface {v0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;->updateCarTireStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    goto :goto_aa

    .line 590
    :cond_be
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->checkCarInfo()V

    return-void
.end method

.method public handleTireTempWarnUpdate(Landroid/car/hardware/CarPropertyValue;)V
    .registers 7

    .line 540
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 541
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getAreaId()I

    move-result p1

    .line 542
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onChangeEvent:HZ_BDCS4_TYRE_TEMPERATUREWARN---value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " area: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "DockCardCarInfoUtil"

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const v1, 0xffff

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq p1, v3, :cond_78

    const/4 v4, 0x4

    if-eq p1, v4, :cond_65

    const/16 v4, 0x10

    if-eq p1, v4, :cond_52

    const/16 v4, 0x40

    if-eq p1, v4, :cond_3f

    goto :goto_8a

    .line 557
    :cond_3f
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v0, v1, :cond_45

    move v1, v3

    goto :goto_46

    :cond_45
    move v1, v2

    :goto_46
    invoke-virtual {p1, v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRbTPMSTimeOut(Z)V

    .line 558
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v0, v3, :cond_4e

    move v2, v3

    :cond_4e
    invoke-virtual {p1, v2}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRBTireTempAbnormal(Z)V

    goto :goto_8a

    .line 553
    :cond_52
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v0, v1, :cond_58

    move v1, v3

    goto :goto_59

    :cond_58
    move v1, v2

    :goto_59
    invoke-virtual {p1, v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLbTPMSTimeOut(Z)V

    .line 554
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v0, v3, :cond_61

    move v2, v3

    :cond_61
    invoke-virtual {p1, v2}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLBTireTempAbnormal(Z)V

    goto :goto_8a

    .line 549
    :cond_65
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v0, v1, :cond_6b

    move v1, v3

    goto :goto_6c

    :cond_6b
    move v1, v2

    :goto_6c
    invoke-virtual {p1, v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRfTPMSTimeOut(Z)V

    .line 550
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v0, v3, :cond_74

    move v2, v3

    :cond_74
    invoke-virtual {p1, v2}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRFTireTempAbnormal(Z)V

    goto :goto_8a

    .line 545
    :cond_78
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v0, v1, :cond_7e

    move v1, v3

    goto :goto_7f

    :cond_7e
    move v1, v2

    :goto_7f
    invoke-virtual {p1, v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLfTPMSTimeOut(Z)V

    .line 546
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-ne v0, v3, :cond_87

    move v2, v3

    :cond_87
    invoke-virtual {p1, v2}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLFTireTempAbnormal(Z)V

    .line 561
    :goto_8a
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarStatusViewLists:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_90
    :goto_90
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;

    if-eqz v0, :cond_90

    .line 563
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-interface {v0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;->updateCarTireStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    goto :goto_90

    .line 566
    :cond_a4
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->checkCarInfo()V

    return-void
.end method

.method public handlerGearUpdate(Landroid/car/hardware/CarPropertyValue;)V
    .registers 4

    .line 874
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 875
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onChangeEvent-HZ_GEAR_STATUS:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DockCardCarInfoUtil"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    if-ne p1, v0, :cond_24

    goto :goto_25

    :cond_24
    const/4 v0, 0x0

    .line 876
    :goto_25
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->isGearP:Z

    .line 877
    invoke-static {}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->getInstance()Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    move-result-object p1

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->isGearP:Z

    invoke-virtual {p1, v0}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->updateGearStatus(Z)V

    .line 878
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->checkCarInfo()V

    return-void
.end method

.method public handlerLearnTst(Landroid/car/hardware/CarPropertyValue;)V
    .registers 7

    .line 781
    :try_start_0
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 784
    :cond_7
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 785
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getAreaId()I

    move-result p1

    const-string v1, "DockCardCarInfoUtil"

    .line 786
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onChangeEvent-HZ_TYRE_LEARNT_STATUS_areaId:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " value:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    const v2, 0xffff

    const/4 v3, 0x1

    if-eq p1, v3, :cond_66

    const/4 v4, 0x2

    if-eq p1, v4, :cond_5b

    const/4 v4, 0x4

    if-eq p1, v4, :cond_50

    const/16 v4, 0x8

    if-eq p1, v4, :cond_45

    goto :goto_70

    .line 801
    :cond_45
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-eq v0, v2, :cond_4b

    if-nez v0, :cond_4c

    :cond_4b
    move v1, v3

    :cond_4c
    invoke-virtual {p1, v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRbNotLearn(Z)V

    goto :goto_70

    .line 797
    :cond_50
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-eq v0, v2, :cond_56

    if-nez v0, :cond_57

    :cond_56
    move v1, v3

    :cond_57
    invoke-virtual {p1, v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLbNotLearn(Z)V

    goto :goto_70

    .line 793
    :cond_5b
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-eq v0, v2, :cond_61

    if-nez v0, :cond_62

    :cond_61
    move v1, v3

    :cond_62
    invoke-virtual {p1, v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRfNotLearn(Z)V

    goto :goto_70

    .line 789
    :cond_66
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-eq v0, v2, :cond_6c

    if-nez v0, :cond_6d

    :cond_6c
    move v1, v3

    :cond_6d
    invoke-virtual {p1, v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLfNotLearn(Z)V

    .line 804
    :goto_70
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarStatusViewLists:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_76
    :goto_76
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;

    if-eqz v0, :cond_76

    .line 806
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-interface {v0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;->updateCarTireStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    goto :goto_76

    .line 809
    :cond_8a
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->checkCarInfo()V
    :try_end_8d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_8d} :catch_8e

    goto :goto_92

    :catch_8e
    move-exception p1

    .line 811
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_92
    return-void
.end method

.method public handlerRunMode(Landroid/car/hardware/CarPropertyValue;)V
    .registers 5

    const-string v0, "DockCardCarInfoUtil"

    .line 886
    :try_start_2
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 887
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onChangeEvent-HZ_POWER_MCU_MODE:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x5

    if-ne p1, v1, :cond_55

    .line 891
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->requestRefresh()V

    const/4 p1, 0x0

    .line 892
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->leftBeltTag:Z

    .line 893
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->midBeltTag:Z

    .line 894
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->rightBeltTag:Z

    .line 895
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SET-HzVehiclePropertyIds.HZ_SEAT_ALARM_ON:1 mCarPropertyManager:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 896
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    if-eqz v0, :cond_55

    .line 897
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    const v1, 0x21400f84

    const/4 v2, 0x1

    invoke-virtual {v0, v1, p1, v2}, Landroid/car/hardware/property/CarPropertyManager;->setIntProperty(III)V
    :try_end_50
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_50} :catch_51

    goto :goto_55

    :catch_51
    move-exception p1

    .line 901
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_55
    :goto_55
    return-void
.end method

.method public hasFault()Z
    .registers 2

    .line 1216
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->hasFault:Z

    return v0
.end method

.method public removeHideMessage()V
    .registers 3

    .line 1220
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "removeHideMessage hasFault:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->hasFault:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DockCardCarInfoUtil"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1221
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->hasFault:Z

    if-eqz v0, :cond_1d

    return-void

    .line 1222
    :cond_1d
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 1223
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method

.method public removeIgnoreMessage()V
    .registers 4

    const-string v0, "DockCardCarInfoUtil"

    const-string v1, "SET-HzVehiclePropertyIds.HZ_SEAT_ALARM_ON:0"

    .line 1194
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1195
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    const/4 v1, 0x0

    const v2, 0x21400f84

    invoke-virtual {v0, v2, v1, v1}, Landroid/car/hardware/property/CarPropertyManager;->setIntProperty(III)V

    .line 1196
    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showByBackFault:Z

    .line 1197
    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->showIgnoreBtn:Z

    .line 1198
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setLBSeated(I)V

    .line 1199
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0, v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setMBSeated(I)V

    .line 1200
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {v0, v1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->setRBSeated(I)V

    .line 1201
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 1202
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarStatusViewLists:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_30
    :goto_30
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_44

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;

    if-eqz v1, :cond_30

    .line 1204
    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->carStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-interface {v1, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;->updateCarSeatStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    goto :goto_30

    .line 1208
    :cond_44
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->checkCarInfo()V

    return-void
.end method

.method public requestRefresh()V
    .registers 4

    const-string v0, "DockCardCarInfoUtil"

    const-string v1, "requestRefresh()---------begin"

    .line 120
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->fetchTirePresWarn()V

    .line 122
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->fetchTireLowBattery()V

    .line 123
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->fetchTirePressure()V

    .line 124
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->fetchTireTempWarn()V

    .line 125
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->fetchTireQuickLeak()V

    .line 126
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->fetchTireSensorFailure()V

    .line 127
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->fetchTireTemp()V

    .line 128
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->fetchLearnSts()V

    .line 129
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->fetchDoorStatus()V

    .line 130
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->fetchSeatStatus()V

    .line 131
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->fetchFrontCover()V

    .line 132
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->fetchBackCover()V

    .line 133
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->fetchGearStatus()V

    .line 134
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "requestRefresh()---------finish---------"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->initLogBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 136
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->checkCarInfo()V

    return-void
.end method

.method public setCarPropertyManager(Landroid/car/hardware/property/CarPropertyManager;)V
    .registers 2

    .line 112
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarPropertyManager:Landroid/car/hardware/property/CarPropertyManager;

    return-void
.end method

.method public setCarStatusView(Ljava/util/ArrayList;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;",
            ">;)V"
        }
    .end annotation

    .line 116
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->mCarStatusViewLists:Ljava/util/ArrayList;

    return-void
.end method

.method public setFaultStateCallBack(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$FaultStateCallBack;)V
    .registers 2

    .line 107
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->faultStateCallBack:Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$FaultStateCallBack;

    .line 108
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil;->checkCarInfo()V

    return-void
.end method
