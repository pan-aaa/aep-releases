.class public Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;
.super Ljava/lang/Object;
.source "WidgetButtonManager.java"


# instance fields
.field private avasMode:I

.field private carAudioManager:Landroid/car/hozon/HozonCarAudioManager;

.field private centerLockOn:I

.field private clickDoorTime:J

.field private isClickDoor:Z

.field private ivCarLock:Landroidx/appcompat/widget/AppCompatImageView;

.field private ivFuelTank:Landroidx/appcompat/widget/AppCompatImageView;

.field private ivPedestrianBeep:Landroidx/appcompat/widget/AppCompatImageView;

.field private ivRearviewMirror:Landroidx/appcompat/widget/AppCompatImageView;

.field private ivSeat:Landroidx/appcompat/widget/AppCompatImageView;

.field private ivSternDoor:Landroidx/appcompat/widget/AppCompatImageView;

.field private final mCarServiceListener:Lcom/hozonauto/libs/carmanager/CarServiceListener;

.field private mContentObserver:Landroid/database/ContentObserver;

.field private mContentResolver:Landroid/content/ContentResolver;

.field private mContext:Landroid/content/Context;

.field private mHandler:Landroid/os/Handler;

.field private oilCapLockOn:I

.field private rearDoorOn:I

.field private seatDoorOn:I


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 56
    iput-wide v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->clickDoorTime:J

    const/4 v0, 0x0

    .line 57
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->isClickDoor:Z

    const/4 v0, 0x0

    .line 58
    iput-object v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->mHandler:Landroid/os/Handler;

    .line 316
    new-instance v0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager$1;-><init>(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->mCarServiceListener:Lcom/hozonauto/libs/carmanager/CarServiceListener;

    .line 372
    new-instance v0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager$2;

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    invoke-direct {v0, p0, v1}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager$2;-><init>(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->mContentObserver:Landroid/database/ContentObserver;

    return-void
.end method

.method static synthetic access$002(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;I)I
    .registers 2

    .line 39
    iput p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->centerLockOn:I

    return p1
.end method

.method static synthetic access$100(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;)V
    .registers 1

    .line 39
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->refreshStatus()V

    return-void
.end method

.method static synthetic access$202(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;I)I
    .registers 2

    .line 39
    iput p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->oilCapLockOn:I

    return p1
.end method

.method static synthetic access$300(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;)I
    .registers 1

    .line 39
    iget p0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->rearDoorOn:I

    return p0
.end method

.method static synthetic access$302(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;I)I
    .registers 2

    .line 39
    iput p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->rearDoorOn:I

    return p1
.end method

.method static synthetic access$400(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;)Z
    .registers 1

    .line 39
    iget-boolean p0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->isClickDoor:Z

    return p0
.end method

.method static synthetic access$402(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;Z)Z
    .registers 2

    .line 39
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->isClickDoor:Z

    return p1
.end method

.method static synthetic access$500(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;)J
    .registers 3

    .line 39
    iget-wide v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->clickDoorTime:J

    return-wide v0
.end method

.method static synthetic access$600(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;)V
    .registers 1

    .line 39
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->getEzeFunctionStatus()V

    return-void
.end method

.method static synthetic access$700(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;)I
    .registers 1

    .line 39
    iget p0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->seatDoorOn:I

    return p0
.end method

.method static synthetic access$800(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;)V
    .registers 1

    .line 39
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->getAvasMode()V

    return-void
.end method

.method private addListener()V
    .registers 3

    .line 167
    iget-object v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->ivCarLock:Landroidx/appcompat/widget/AppCompatImageView;

    new-instance v1, Lcom/hozonauto/multiwindow/manager/-$$Lambda$WidgetButtonManager$1879SoJQHD3whDZoC0-pbgbyQ7M;

    invoke-direct {v1, p0}, Lcom/hozonauto/multiwindow/manager/-$$Lambda$WidgetButtonManager$1879SoJQHD3whDZoC0-pbgbyQ7M;-><init>(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 175
    iget-object v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->ivSternDoor:Landroidx/appcompat/widget/AppCompatImageView;

    new-instance v1, Lcom/hozonauto/multiwindow/manager/-$$Lambda$WidgetButtonManager$GhbktUVdwltMYFTfKbPZaKnup68;

    invoke-direct {v1, p0}, Lcom/hozonauto/multiwindow/manager/-$$Lambda$WidgetButtonManager$GhbktUVdwltMYFTfKbPZaKnup68;-><init>(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 185
    iget-object v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->ivRearviewMirror:Landroidx/appcompat/widget/AppCompatImageView;

    new-instance v1, Lcom/hozonauto/multiwindow/manager/-$$Lambda$WidgetButtonManager$PboaT67OQSZ2BQfOM2aCr8IxP84;

    invoke-direct {v1, p0}, Lcom/hozonauto/multiwindow/manager/-$$Lambda$WidgetButtonManager$PboaT67OQSZ2BQfOM2aCr8IxP84;-><init>(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 187
    iget-object v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->ivFuelTank:Landroidx/appcompat/widget/AppCompatImageView;

    new-instance v1, Lcom/hozonauto/multiwindow/manager/-$$Lambda$WidgetButtonManager$etTHqNcCoWgelEgdng25aRmzN70;

    invoke-direct {v1, p0}, Lcom/hozonauto/multiwindow/manager/-$$Lambda$WidgetButtonManager$etTHqNcCoWgelEgdng25aRmzN70;-><init>(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 201
    iget-object v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->ivSeat:Landroidx/appcompat/widget/AppCompatImageView;

    new-instance v1, Lcom/hozonauto/multiwindow/manager/-$$Lambda$WidgetButtonManager$bLjzLQWZk6bjGjnpYGztjnA_R78;

    invoke-direct {v1, p0}, Lcom/hozonauto/multiwindow/manager/-$$Lambda$WidgetButtonManager$bLjzLQWZk6bjGjnpYGztjnA_R78;-><init>(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 213
    iget-object v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->ivPedestrianBeep:Landroidx/appcompat/widget/AppCompatImageView;

    new-instance v1, Lcom/hozonauto/multiwindow/manager/-$$Lambda$WidgetButtonManager$eL8Ocvin40CwgisOOfUdZrheiQM;

    invoke-direct {v1, p0}, Lcom/hozonauto/multiwindow/manager/-$$Lambda$WidgetButtonManager$eL8Ocvin40CwgisOOfUdZrheiQM;-><init>(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private clickBurialPoint(II)V
    .registers 5

    .line 162
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    if-nez p2, :cond_e

    const/4 p2, 0x0

    goto :goto_14

    :cond_e
    iget-object v1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    :goto_14
    invoke-virtual {v0, p1, p2}, Lcom/hozonauto/commonbase/tracking/TrackingController;->sendCarMenu(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private delayUpdate(III)V
    .registers 6

    .line 412
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "-vehicleProperty-: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " value: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WidgetButtonManager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 413
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->setCarHalType(III)V

    .line 414
    iget-object p2, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->mHandler:Landroid/os/Handler;

    if-eqz p2, :cond_33

    .line 415
    invoke-virtual {p2, p1}, Landroid/os/Handler;->removeMessages(I)V

    .line 416
    iget-object p2, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->mHandler:Landroid/os/Handler;

    const-wide/16 v0, 0xbb8

    invoke-virtual {p2, p1, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_33
    return-void
.end method

.method private getAvasMode()V
    .registers 3

    .line 128
    iget-object v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->carAudioManager:Landroid/car/hozon/HozonCarAudioManager;

    if-eqz v0, :cond_22

    .line 129
    invoke-virtual {v0}, Landroid/car/hozon/HozonCarAudioManager;->getAVASMode()I

    move-result v0

    iput v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->avasMode:I

    .line 130
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "-avasMode: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->avasMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WidgetButtonManager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_22
    return-void
.end method

.method private getEzeFunctionStatus()V
    .registers 4

    .line 138
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v0

    const v1, 0x25400f61

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getIntProperty(II)I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_16

    const/4 v2, 0x2

    if-ne v0, v2, :cond_13

    goto :goto_16

    .line 144
    :cond_13
    iput v1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->seatDoorOn:I

    goto :goto_19

    :cond_16
    :goto_16
    const/4 v0, 0x0

    .line 141
    iput v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->seatDoorOn:I

    :goto_19
    return-void
.end method

.method private getEzeStateToast()Z
    .registers 6

    .line 282
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getCarSpeed()F

    move-result v0

    .line 283
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getEzeStateToast speed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "WidgetButtonManager"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/high16 v1, 0x41700000    # 15.0f

    cmpl-float v0, v0, v1

    const/4 v1, 0x0

    if-lez v0, :cond_32

    .line 285
    sget-object v0, Lcom/hozonauto/commonbase/base/BaseApplication;->baseApplicationInstace:Lcom/hozonauto/commonbase/base/BaseApplication;

    const v2, 0x7f0f0347

    invoke-virtual {v0, v2}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/MultiToastUtils;->showTextToast(Ljava/lang/String;)V

    return v1

    .line 288
    :cond_32
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v0

    const v3, 0x25400643

    const/4 v4, 0x4

    invoke-virtual {v0, v3, v4}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getIntProperty(II)I

    move-result v0

    .line 289
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getEzeStateToast vicePassenger: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v0, :cond_61

    .line 291
    sget-object v0, Lcom/hozonauto/commonbase/base/BaseApplication;->baseApplicationInstace:Lcom/hozonauto/commonbase/base/BaseApplication;

    const v2, 0x7f0f0343

    invoke-virtual {v0, v2}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/MultiToastUtils;->showTextToast(Ljava/lang/String;)V

    return v1

    .line 294
    :cond_61
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v0

    const v3, 0x21400f70

    invoke-virtual {v0, v3, v1}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getIntProperty(II)I

    move-result v0

    .line 295
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getEzeStateToast viceCrashStatus: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_90

    .line 297
    sget-object v0, Lcom/hozonauto/commonbase/base/BaseApplication;->baseApplicationInstace:Lcom/hozonauto/commonbase/base/BaseApplication;

    const v2, 0x7f0f011e

    invoke-virtual {v0, v2}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/MultiToastUtils;->showTextToast(Ljava/lang/String;)V

    return v1

    :cond_90
    return v2
.end method

.method private getSternDoorToast()Z
    .registers 7

    .line 236
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getCarSpeed()F

    move-result v0

    .line 237
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getSternDoorToast speed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, "  getDoorPlg: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->getDoorPlg()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "WidgetButtonManager"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/high16 v1, 0x40a00000    # 5.0f

    cmpl-float v0, v0, v1

    const v1, 0x7f0f034c

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-lez v0, :cond_6b

    .line 241
    invoke-static {}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->getDoorPlg()I

    move-result v0

    const v2, 0x7f0f032b

    if-ne v0, v4, :cond_56

    .line 242
    iget v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->rearDoorOn:I

    if-nez v0, :cond_49

    sget-object v0, Lcom/hozonauto/commonbase/base/BaseApplication;->baseApplicationInstace:Lcom/hozonauto/commonbase/base/BaseApplication;

    invoke-virtual {v0, v2}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_52

    :cond_49
    sget-object v0, Lcom/hozonauto/commonbase/base/BaseApplication;->baseApplicationInstace:Lcom/hozonauto/commonbase/base/BaseApplication;

    const v1, 0x7f0f032c

    invoke-virtual {v0, v1}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_52
    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/MultiToastUtils;->showTextToast(Ljava/lang/String;)V

    goto :goto_6a

    .line 245
    :cond_56
    iget v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->rearDoorOn:I

    if-nez v0, :cond_61

    sget-object v0, Lcom/hozonauto/commonbase/base/BaseApplication;->baseApplicationInstace:Lcom/hozonauto/commonbase/base/BaseApplication;

    invoke-virtual {v0, v2}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_67

    :cond_61
    sget-object v0, Lcom/hozonauto/commonbase/base/BaseApplication;->baseApplicationInstace:Lcom/hozonauto/commonbase/base/BaseApplication;

    invoke-virtual {v0, v1}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_67
    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/MultiToastUtils;->showTextToast(Ljava/lang/String;)V

    :goto_6a
    return v3

    .line 249
    :cond_6b
    invoke-static {}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->getDoorPlg()I

    move-result v0

    if-ne v0, v4, :cond_c1

    .line 250
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v0

    const v1, 0x2140059c

    invoke-virtual {v0, v1, v3}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getIntProperty(II)I

    move-result v0

    .line 251
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getSternDoorToast rearDoorState: "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v0, :cond_a8

    const/4 v1, 0x2

    if-ne v0, v1, :cond_96

    goto :goto_a8

    :cond_96
    const v0, 0x7f0f034d

    .line 259
    iget v1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->rearDoorOn:I

    if-ne v1, v4, :cond_a1

    const v1, 0x7f0f0354

    goto :goto_a4

    :cond_a1
    const v1, 0x7f0f035d

    :goto_a4
    invoke-direct {p0, v0, v1}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->clickBurialPoint(II)V

    goto :goto_f8

    :cond_a8
    :goto_a8
    if-nez v0, :cond_b4

    .line 254
    sget-object v0, Lcom/hozonauto/commonbase/base/BaseApplication;->baseApplicationInstace:Lcom/hozonauto/commonbase/base/BaseApplication;

    const v1, 0x7f0f0349

    .line 255
    invoke-virtual {v0, v1}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_bd

    :cond_b4
    sget-object v0, Lcom/hozonauto/commonbase/base/BaseApplication;->baseApplicationInstace:Lcom/hozonauto/commonbase/base/BaseApplication;

    const v1, 0x7f0f034a

    .line 256
    invoke-virtual {v0, v1}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 254
    :goto_bd
    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/MultiToastUtils;->showTextToast(Ljava/lang/String;)V

    return v3

    .line 262
    :cond_c1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getSternDoorToast rearDoorOn: "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->rearDoorOn:I

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 264
    iget v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->rearDoorOn:I

    if-ne v0, v4, :cond_e5

    .line 265
    sget-object v0, Lcom/hozonauto/commonbase/base/BaseApplication;->baseApplicationInstace:Lcom/hozonauto/commonbase/base/BaseApplication;

    invoke-virtual {v0, v1}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/MultiToastUtils;->showTextToast(Ljava/lang/String;)V

    return v3

    :cond_e5
    if-nez v0, :cond_ef

    .line 269
    iput-boolean v4, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->isClickDoor:Z

    .line 270
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->clickDoorTime:J

    :cond_ef
    const v0, 0x7f0f034e

    const v1, 0x7f0f0361

    .line 272
    invoke-direct {p0, v0, v1}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->clickBurialPoint(II)V

    :goto_f8
    return v4
.end method

.method private getSwitchOn()V
    .registers 4

    .line 111
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->getAvasMode()V

    .line 113
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v0

    const/4 v1, 0x0

    const v2, 0x21400550

    invoke-virtual {v0, v2, v1}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getIntProperty(II)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->centerLockOn:I

    .line 115
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v0

    const v2, 0x21400558

    invoke-virtual {v0, v2, v1}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getIntProperty(II)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->rearDoorOn:I

    .line 117
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v0

    const v2, 0x21400648

    invoke-virtual {v0, v2, v1}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getIntProperty(II)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->oilCapLockOn:I

    .line 120
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->getEzeFunctionStatus()V

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Object;

    .line 121
    iget v2, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->centerLockOn:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    iget v1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->rearDoorOn:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget v1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->oilCapLockOn:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    iget v1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->seatDoorOn:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    const-string v1, "WidgetButtonManager"

    const-string v2, "\u8f66\u95e8\u9501\uff1a{?}--\u5c3e\u95e8\uff1a{?}--\u6cb9\u7bb1\uff1a {?} --\u5ea7\u6905\u6298\u53e0\uff1a{?}"

    invoke-static {v1, v2, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private initHandler()V
    .registers 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "HandlerLeak"
        }
    .end annotation

    .line 393
    new-instance v0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager$3;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager$3;-><init>(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method private openBehindCamera()V
    .registers 3

    const-string v0, "WidgetButtonManager"

    const-string v1, "-openBehindCamera-"

    .line 307
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const v0, 0x7f0f0339

    const/4 v1, 0x0

    .line 308
    invoke-direct {p0, v0, v1}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->clickBurialPoint(II)V

    .line 310
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.hozon.settings.ACTION_AVM"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 313
    iget-object v1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method private refreshStatus()V
    .registers 4

    .line 149
    iget-object v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->ivCarLock:Landroidx/appcompat/widget/AppCompatImageView;

    if-eqz v0, :cond_12

    iget v1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->centerLockOn:I

    if-nez v1, :cond_c

    const v1, 0x7f0703d3

    goto :goto_f

    :cond_c
    const v1, 0x7f0703d4

    :goto_f
    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    .line 150
    :cond_12
    iget-object v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->ivSternDoor:Landroidx/appcompat/widget/AppCompatImageView;

    const/4 v1, 0x1

    if-eqz v0, :cond_25

    iget v2, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->rearDoorOn:I

    if-ne v2, v1, :cond_1f

    const v2, 0x7f07041d

    goto :goto_22

    :cond_1f
    const v2, 0x7f07041c

    :goto_22
    invoke-virtual {v0, v2}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    .line 151
    :cond_25
    iget-object v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->ivFuelTank:Landroidx/appcompat/widget/AppCompatImageView;

    if-eqz v0, :cond_37

    iget v2, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->oilCapLockOn:I

    if-ne v2, v1, :cond_31

    const v2, 0x7f0703da

    goto :goto_34

    :cond_31
    const v2, 0x7f0703d9

    :goto_34
    invoke-virtual {v0, v2}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    .line 152
    :cond_37
    iget-object v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->ivPedestrianBeep:Landroidx/appcompat/widget/AppCompatImageView;

    if-eqz v0, :cond_49

    iget v2, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->avasMode:I

    if-nez v2, :cond_43

    const v2, 0x7f0703e3

    goto :goto_46

    :cond_43
    const v2, 0x7f0703e4

    :goto_46
    invoke-virtual {v0, v2}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    .line 153
    :cond_49
    iget-object v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->ivSeat:Landroidx/appcompat/widget/AppCompatImageView;

    if-eqz v0, :cond_5b

    sget-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sAdasAlwaysOn:Z

    if-eqz v2, :cond_55

    const v1, 0x7f07040e

    goto :goto_58

    :cond_55
    const v1, 0x7f07040f

    :goto_58
    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    :cond_5b
    return-void
.end method


# virtual methods
.method public init(Landroid/app/Activity;Landroid/view/View;)V
    .registers 5

    .line 65
    iput-object p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->mContext:Landroid/content/Context;

    .line 66
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->initHandler()V

    if-eqz p2, :cond_d2

    const p1, 0x7f090199

    .line 68
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/AppCompatImageView;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->ivCarLock:Landroidx/appcompat/widget/AppCompatImageView;

    const p1, 0x7f0901b9

    .line 69
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/AppCompatImageView;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->ivSternDoor:Landroidx/appcompat/widget/AppCompatImageView;

    const p1, 0x7f0901b1

    .line 70
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/AppCompatImageView;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->ivRearviewMirror:Landroidx/appcompat/widget/AppCompatImageView;

    const p1, 0x7f09019f

    .line 71
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/AppCompatImageView;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->ivFuelTank:Landroidx/appcompat/widget/AppCompatImageView;

    const p1, 0x7f0901b4

    .line 72
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/AppCompatImageView;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->ivSeat:Landroidx/appcompat/widget/AppCompatImageView;

    const p1, 0x7f0901af

    .line 73
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/AppCompatImageView;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->ivPedestrianBeep:Landroidx/appcompat/widget/AppCompatImageView;

    .line 76
    iget-object p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/hozonauto/libs/carmanager/ChargeSystemPropertyHelper;->isBatteryVehicle(Landroid/content/Context;)Z

    move-result p1

    .line 77
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "-isBatteryVehicle-: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "WidgetButtonManager"

    invoke-static {v0, p2}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    iget-object p2, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->ivFuelTank:Landroidx/appcompat/widget/AppCompatImageView;

    const/16 v0, 0x8

    const/4 v1, 0x0

    if-eqz p2, :cond_74

    if-eqz p1, :cond_70

    move p1, v0

    goto :goto_71

    :cond_70
    move p1, v1

    .line 79
    :goto_71
    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 81
    :cond_74
    iget-object p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->ivSeat:Landroidx/appcompat/widget/AppCompatImageView;

    if-eqz p1, :cond_7c

    .line 82
    move v0, v1

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_7c
    iget-object p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->ivCarLock:Landroidx/appcompat/widget/AppCompatImageView;

    if-eqz p1, :cond_83

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 85
    :cond_83
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getCarAudioManager()Landroid/car/hozon/HozonCarAudioManager;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->carAudioManager:Landroid/car/hozon/HozonCarAudioManager;

    .line 87
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->getSwitchOn()V

    .line 88
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->refreshStatus()V

    .line 89
    iget-object p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->ivCarLock:Landroidx/appcompat/widget/AppCompatImageView;

    if-eqz p1, :cond_ae

    iget-object p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->ivSternDoor:Landroidx/appcompat/widget/AppCompatImageView;

    if-eqz p1, :cond_ae

    iget-object p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->ivRearviewMirror:Landroidx/appcompat/widget/AppCompatImageView;

    if-eqz p1, :cond_ae

    iget-object p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->ivFuelTank:Landroidx/appcompat/widget/AppCompatImageView;

    if-eqz p1, :cond_ae

    iget-object p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->ivSeat:Landroidx/appcompat/widget/AppCompatImageView;

    if-eqz p1, :cond_ae

    iget-object p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->ivPedestrianBeep:Landroidx/appcompat/widget/AppCompatImageView;

    if-eqz p1, :cond_ae

    .line 90
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->addListener()V

    .line 92
    :cond_ae
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object p1

    iget-object p2, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->mCarServiceListener:Lcom/hozonauto/libs/carmanager/CarServiceListener;

    invoke-virtual {p1, p2}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->addListener(Lcom/hozonauto/libs/carmanager/CarServiceListener;)Z

    .line 94
    iget-object p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->mContentResolver:Landroid/content/ContentResolver;

    if-nez p1, :cond_c5

    .line 95
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->mContentResolver:Landroid/content/ContentResolver;

    .line 97
    :cond_c5
    iget-object p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->mContentResolver:Landroid/content/ContentResolver;

    const-string p2, "android.car.HOZON_AVAS_MODE"

    invoke-static {p2}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    iget-object v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->mContentObserver:Landroid/database/ContentObserver;

    invoke-virtual {p1, p2, v1, v0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    :cond_d2
    return-void
.end method

.method public synthetic lambda$addListener$0$WidgetButtonManager(Landroid/view/View;)V
    .registers 5

    const-string p1, "WidgetButtonManager"

    const-string v0, "-\u8f66\u95e8\u89e3\u95ed\u9501\u5f00\u5173-"

    .line 168
    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 169
    iget p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->centerLockOn:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_10

    const p1, 0x7f0f0361

    goto :goto_13

    :cond_10
    const p1, 0x7f0f0357

    :goto_13
    const v1, 0x7f0f014f

    invoke-direct {p0, v1, p1}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->clickBurialPoint(II)V

    const p1, 0x21400550

    .line 170
    iget v1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->centerLockOn:I

    const/4 v2, 0x0

    if-ne v1, v0, :cond_23

    move v1, v2

    goto :goto_24

    :cond_23
    move v1, v0

    :goto_24
    invoke-direct {p0, p1, v1, v2}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->delayUpdate(III)V

    .line 171
    iget p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->centerLockOn:I

    if-ne p1, v0, :cond_2c

    move v0, v2

    :cond_2c
    iput v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->centerLockOn:I

    .line 172
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->refreshStatus()V

    return-void
.end method

.method public synthetic lambda$addListener$1$WidgetButtonManager(Landroid/view/View;)V
    .registers 5

    const-string p1, "WidgetButtonManager"

    const-string v0, "--\u5c3e\u95e8-"

    .line 176
    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 177
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->getSternDoorToast()Z

    move-result p1

    if-nez p1, :cond_e

    return-void

    :cond_e
    const p1, 0x21400558

    .line 180
    iget v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->rearDoorOn:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_19

    move v0, v1

    goto :goto_1a

    :cond_19
    move v0, v2

    :goto_1a
    invoke-direct {p0, p1, v0, v1}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->delayUpdate(III)V

    .line 181
    iget p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->rearDoorOn:I

    if-ne p1, v2, :cond_22

    goto :goto_23

    :cond_22
    move v1, v2

    :goto_23
    iput v1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->rearDoorOn:I

    .line 182
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->refreshStatus()V

    return-void
.end method

.method public synthetic lambda$addListener$2$WidgetButtonManager(Landroid/view/View;)V
    .registers 2

    .line 185
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->openBehindCamera()V

    return-void
.end method

.method public synthetic lambda$addListener$3$WidgetButtonManager(Landroid/view/View;)V
    .registers 4

    .line 189
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getGearState()I

    move-result p1

    .line 190
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "--\u6cb9\u7bb1-\u6863\u4f4d: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "  oilCapLockOn: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->oilCapLockOn:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "WidgetButtonManager"

    invoke-static {v0, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 192
    iget p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->oilCapLockOn:I

    if-nez p1, :cond_35

    const p1, 0x7f0f0223

    const v0, 0x7f0f0361

    .line 193
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->clickBurialPoint(II)V

    :cond_35
    const p1, 0x21400648

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 196
    invoke-direct {p0, p1, v1, v0}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->delayUpdate(III)V

    .line 197
    iget p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->oilCapLockOn:I

    if-ne p1, v1, :cond_42

    goto :goto_43

    :cond_42
    move v0, v1

    :goto_43
    iput v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->oilCapLockOn:I

    .line 198
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->refreshStatus()V

    return-void
.end method

.method public synthetic lambda$addListener$4$WidgetButtonManager(Landroid/view/View;)V
    .registers 5

    const-string p1, "WidgetButtonManager"

    const-string v0, "-ADAS icon toggle-"

    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sAdasAlwaysOn:Z

    xor-int/lit8 v0, v0, 0x1

    sput-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sAdasAlwaysOn:Z

    iget-object v1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->mContext:Landroid/content/Context;

    invoke-static {v1, v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->ssSaveState(Landroid/content/Context;Z)V

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->refreshStatus()V

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->ssRefreshAdasIcons()V

    return-void
.end method

.method public synthetic lambda$addListener$5$WidgetButtonManager(Landroid/view/View;)V
    .registers 5

    .line 214
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "-\u884c\u4eba\u63d0\u793a\u97f3-"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->avasMode:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "WidgetButtonManager"

    invoke-static {v0, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 217
    iget-object p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->carAudioManager:Landroid/car/hozon/HozonCarAudioManager;

    if-eqz p1, :cond_5c

    .line 218
    iget v1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->avasMode:I

    if-nez v1, :cond_39

    .line 219
    invoke-virtual {p1}, Landroid/car/hozon/HozonCarAudioManager;->getLastAVASMode()I

    move-result p1

    .line 220
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "-getLastAVASMode : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_46

    .line 223
    :cond_39
    sget-object p1, Lcom/hozonauto/commonbase/base/BaseApplication;->baseApplicationInstace:Lcom/hozonauto/commonbase/base/BaseApplication;

    const v0, 0x7f0f036d

    invoke-virtual {p1, v0}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/hozonauto/commonbase/utils/MultiToastUtils;->showTextToast(Ljava/lang/String;)V

    const/4 p1, 0x0

    :goto_46
    const v0, 0x7f0f0334

    .line 225
    iget v1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->avasMode:I

    if-nez v1, :cond_51

    const v1, 0x7f0f035d

    goto :goto_54

    :cond_51
    const v1, 0x7f0f0354

    :goto_54
    invoke-direct {p0, v0, v1}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->clickBurialPoint(II)V

    .line 226
    iget-object v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->carAudioManager:Landroid/car/hozon/HozonCarAudioManager;

    invoke-virtual {v0, p1}, Landroid/car/hozon/HozonCarAudioManager;->setAVASMode(I)V

    :cond_5c
    return-void
.end method

.method public synthetic lambda$refreshBtnStatus$6$WidgetButtonManager(I)V
    .registers 4

    const/4 v0, 0x0

    sparse-switch p1, :sswitch_data_40

    goto :goto_3e

    .line 440
    :sswitch_5
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->getEzeFunctionStatus()V

    .line 441
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->refreshStatus()V

    goto :goto_3e

    .line 435
    :sswitch_c
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object p1

    const v1, 0x21400648

    invoke-virtual {p1, v1, v0}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getIntProperty(II)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->oilCapLockOn:I

    .line 436
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->refreshStatus()V

    goto :goto_3e

    .line 430
    :sswitch_1d
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object p1

    const v1, 0x21400558

    invoke-virtual {p1, v1, v0}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getIntProperty(II)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->rearDoorOn:I

    .line 431
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->refreshStatus()V

    goto :goto_3e

    .line 425
    :sswitch_2e
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object p1

    const v1, 0x21400550

    invoke-virtual {p1, v1, v0}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getIntProperty(II)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->centerLockOn:I

    .line 426
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->refreshStatus()V

    :goto_3e
    return-void

    nop

    :sswitch_data_40
    .sparse-switch
        0x21400550 -> :sswitch_2e
        0x21400558 -> :sswitch_1d
        0x21400648 -> :sswitch_c
        0x25400f60 -> :sswitch_5
    .end sparse-switch
.end method

.method public onDestroyView()V
    .registers 3

    .line 387
    iget-object v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->mContentResolver:Landroid/content/ContentResolver;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->mContentObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 388
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->mCarServiceListener:Lcom/hozonauto/libs/carmanager/CarServiceListener;

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->removeListener(Lcom/hozonauto/libs/carmanager/CarServiceListener;)Z

    return-void
.end method

.method public refreshBtnStatus(I)V
    .registers 4

    .line 421
    iget-object v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/hozonauto/multiwindow/MainActivity;

    new-instance v1, Lcom/hozonauto/multiwindow/manager/-$$Lambda$WidgetButtonManager$_Nw21t4104LaM2lB2u_JGvT3UIo;

    invoke-direct {v1, p0, p1}, Lcom/hozonauto/multiwindow/manager/-$$Lambda$WidgetButtonManager$_Nw21t4104LaM2lB2u_JGvT3UIo;-><init>(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;I)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public updateIcon()V
    .registers 3

    .line 102
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->refreshStatus()V

    .line 104
    iget-object v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->ivRearviewMirror:Landroidx/appcompat/widget/AppCompatImageView;

    const v1, 0x7f07040c

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    return-void
.end method
