.class public Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;
.super Landroid/widget/FrameLayout;
.source "SmallFaultCardView.java"

# interfaces
.implements Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;


# instance fields
.field private configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

.field private flag:I

.field private final handler:Lcom/hozonauto/commonbase/utils/WeakHandler;

.field private leakFlag:I

.field private leakTimer:Ljava/util/Timer;

.field private mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

.field private mCarStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

.field private seatTimer:Ljava/util/Timer;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 46
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 40
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->flag:I

    .line 41
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->leakFlag:I

    .line 345
    new-instance p1, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView$1;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, p0, v0}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView$1;-><init>(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->handler:Lcom/hozonauto/commonbase/utils/WeakHandler;

    .line 47
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->onCreateView()V

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;)Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;
    .registers 1

    .line 29
    iget-object p0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    return-object p0
.end method

.method static synthetic access$100(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;Landroid/view/View;II)V
    .registers 4

    .line 29
    invoke-direct {p0, p1, p2, p3}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->setSeatBeltFlick(Landroid/view/View;II)V

    return-void
.end method

.method static synthetic access$200(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;Landroid/view/View;ZI)V
    .registers 4

    .line 29
    invoke-direct {p0, p1, p2, p3}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->setTireFlick(Landroid/view/View;ZI)V

    return-void
.end method

.method static synthetic access$300(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;)I
    .registers 1

    .line 29
    iget p0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->flag:I

    return p0
.end method

.method static synthetic access$302(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;I)I
    .registers 2

    .line 29
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->flag:I

    return p1
.end method

.method static synthetic access$400(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;)Lcom/hozonauto/commonbase/utils/WeakHandler;
    .registers 1

    .line 29
    iget-object p0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->handler:Lcom/hozonauto/commonbase/utils/WeakHandler;

    return-object p0
.end method

.method static synthetic access$500(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;)I
    .registers 1

    .line 29
    iget p0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->leakFlag:I

    return p0
.end method

.method static synthetic access$502(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;I)I
    .registers 2

    .line 29
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->leakFlag:I

    return p1
.end method

.method private initCarModelUI()V
    .registers 4

    .line 61
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp36()Z

    move-result v0

    if-eqz v0, :cond_a

    const v0, 0x7f07018f

    goto :goto_17

    .line 63
    :cond_a
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp41()Z

    move-result v0

    if-eqz v0, :cond_14

    const v0, 0x7f070191

    goto :goto_17

    :cond_14
    const v0, 0x7f070190

    .line 66
    :goto_17
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->beltCarModel:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 67
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp41()Z

    move-result v0

    if-eqz v0, :cond_52

    .line 68
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->seatLf:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    .line 69
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f060f85

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 70
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->seatRf:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    .line 71
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f060f7a

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    :cond_52
    return-void
.end method

.method static synthetic lambda$onCreateView$0(Landroid/view/View;)V
    .registers 1

    .line 54
    invoke-static {}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->getInstance()Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->clickIgnoreBtn()V

    return-void
.end method

.method private onCreateView()V
    .registers 3

    .line 51
    new-instance v0, Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;-><init>(Landroid/content/res/Configuration;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    .line 52
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, p0, v1}, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    .line 53
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->getRoot()Landroid/widget/FrameLayout;

    move-result-object v0

    const v1, 0x7f070526

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundResource(I)V

    .line 54
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->backSeatLayout:Landroid/widget/RelativeLayout;

    sget-object v1, Lcom/hozonauto/multiwindow/map/nav/fault/-$$Lambda$SmallFaultCardView$R_QW1tiZFK6kQMBqR154Maucwjs;->INSTANCE:Lcom/hozonauto/multiwindow/map/nav/fault/-$$Lambda$SmallFaultCardView$R_QW1tiZFK6kQMBqR154Maucwjs;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 55
    invoke-static {}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->getInstance()Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->setCarStatusView(Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;)V

    .line 56
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->initCarModelUI()V

    return-void
.end method

.method private pressureLeakFlicker(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 10

    .line 420
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTireLeak()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1c

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTireLeak()Z

    move-result v0

    if-nez v0, :cond_1c

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTireLeak()Z

    move-result v0

    if-nez v0, :cond_1c

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTireLeak()Z

    move-result v0

    if-eqz v0, :cond_1a

    goto :goto_1c

    :cond_1a
    move v0, v1

    goto :goto_1d

    :cond_1c
    :goto_1c
    const/4 v0, 0x1

    :goto_1d
    if-eqz v0, :cond_39

    .line 422
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->leakTimer:Ljava/util/Timer;

    if-nez v0, :cond_4f

    .line 423
    iput v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->leakFlag:I

    .line 424
    new-instance v2, Ljava/util/Timer;

    invoke-direct {v2}, Ljava/util/Timer;-><init>()V

    iput-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->leakTimer:Ljava/util/Timer;

    .line 425
    new-instance v3, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView$3;

    invoke-direct {v3, p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView$3;-><init>(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0xfa

    invoke-virtual/range {v2 .. v7}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    goto :goto_4f

    .line 438
    :cond_39
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->leakTimer:Ljava/util/Timer;

    if-eqz p1, :cond_48

    .line 439
    invoke-virtual {p1}, Ljava/util/Timer;->cancel()V

    .line 440
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->leakTimer:Ljava/util/Timer;

    invoke-virtual {p1}, Ljava/util/Timer;->purge()I

    const/4 p1, 0x0

    .line 441
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->leakTimer:Ljava/util/Timer;

    .line 443
    :cond_48
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->handler:Lcom/hozonauto/commonbase/utils/WeakHandler;

    const/16 v0, 0x3e6

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/utils/WeakHandler;->removeMessages(I)V

    :cond_4f
    :goto_4f
    return-void
.end method

.method private seatFlicker(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 10

    .line 388
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLFSeated()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-eq v0, v2, :cond_23

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRFSeated()I

    move-result v0

    if-eq v0, v2, :cond_23

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLBSeated()I

    move-result v0

    if-eq v0, v2, :cond_23

    .line 389
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getMBSeated()I

    move-result v0

    if-eq v0, v2, :cond_23

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRBSeated()I

    move-result v0

    if-ne v0, v2, :cond_21

    goto :goto_23

    :cond_21
    move v0, v1

    goto :goto_24

    :cond_23
    :goto_23
    const/4 v0, 0x1

    :goto_24
    if-eqz v0, :cond_40

    .line 391
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->seatTimer:Ljava/util/Timer;

    if-nez v0, :cond_56

    .line 392
    iput v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->flag:I

    .line 393
    new-instance v2, Ljava/util/Timer;

    invoke-direct {v2}, Ljava/util/Timer;-><init>()V

    iput-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->seatTimer:Ljava/util/Timer;

    .line 394
    new-instance v3, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView$2;

    invoke-direct {v3, p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView$2;-><init>(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x1f4

    invoke-virtual/range {v2 .. v7}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    goto :goto_56

    .line 407
    :cond_40
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->seatTimer:Ljava/util/Timer;

    if-eqz p1, :cond_4f

    .line 408
    invoke-virtual {p1}, Ljava/util/Timer;->cancel()V

    .line 409
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->seatTimer:Ljava/util/Timer;

    invoke-virtual {p1}, Ljava/util/Timer;->purge()I

    const/4 p1, 0x0

    .line 410
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->seatTimer:Ljava/util/Timer;

    .line 412
    :cond_4f
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->handler:Lcom/hozonauto/commonbase/utils/WeakHandler;

    const/16 v0, 0x3e7

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/utils/WeakHandler;->removeMessages(I)V

    :cond_56
    :goto_56
    return-void
.end method

.method private setLbTirePressureState(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 8

    .line 290
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getlBPressure()F

    move-result v0

    .line 291
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTirePressureAbnormal()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_26

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTireLowBattery()Z

    move-result v1

    if-nez v1, :cond_26

    .line 292
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTireLeak()Z

    move-result v1

    if-nez v1, :cond_26

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBSensor()Z

    move-result v1

    if-nez v1, :cond_26

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLbInvalid()Z

    move-result v1

    if-eqz v1, :cond_24

    goto :goto_26

    :cond_24
    move v1, v2

    goto :goto_27

    :cond_26
    :goto_26
    const/4 v1, 0x1

    :goto_27
    const v3, 0x7f100365

    if-eqz v1, :cond_37

    .line 294
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureLb:Landroid/widget/TextView;

    const v4, 0x7f100366

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextAppearance(I)V

    goto :goto_3e

    .line 296
    :cond_37
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureLb:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextAppearance(I)V

    .line 299
    :goto_3e
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLbTPMSTimeOut()Z

    move-result v1

    const-string v4, "-.-"

    if-eqz v1, :cond_5c

    .line 300
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureLb:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 301
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureLb:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTextAppearance(I)V

    .line 302
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureLb:Landroid/widget/TextView;

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_8a

    :cond_5c
    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x41200000    # 10.0f

    mul-float/2addr v0, v1

    .line 304
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v1

    .line 305
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLbInvalid()Z

    move-result v1

    .line 306
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTireLeak()Z

    move-result v3

    .line 307
    iget-object v5, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v5, v5, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureLb:Landroid/widget/TextView;

    if-eqz v1, :cond_77

    goto :goto_7b

    :cond_77
    invoke-static {v0}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v4

    :goto_7b
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 309
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->pressureLeakFlicker(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    if-nez v3, :cond_8a

    .line 311
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureLb:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 314
    :cond_8a
    :goto_8a
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureLb:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureLb:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " bar"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private setLfTirePressureState(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 8

    .line 233
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getlFPressure()F

    move-result v0

    .line 235
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTirePressureAbnormal()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_26

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTireLowBattery()Z

    move-result v1

    if-nez v1, :cond_26

    .line 236
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTireLeak()Z

    move-result v1

    if-nez v1, :cond_26

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFSensor()Z

    move-result v1

    if-nez v1, :cond_26

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLfInvalid()Z

    move-result v1

    if-eqz v1, :cond_24

    goto :goto_26

    :cond_24
    move v1, v2

    goto :goto_27

    :cond_26
    :goto_26
    const/4 v1, 0x1

    :goto_27
    const v3, 0x7f100365

    if-eqz v1, :cond_37

    .line 238
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureLf:Landroid/widget/TextView;

    const v4, 0x7f100366

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextAppearance(I)V

    goto :goto_3e

    .line 240
    :cond_37
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureLf:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextAppearance(I)V

    .line 243
    :goto_3e
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLfTPMSTimeOut()Z

    move-result v1

    const-string v4, "-.-"

    if-eqz v1, :cond_5c

    .line 244
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureLf:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 245
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureLf:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTextAppearance(I)V

    .line 246
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureLf:Landroid/widget/TextView;

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_8a

    :cond_5c
    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x41200000    # 10.0f

    mul-float/2addr v0, v1

    .line 248
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v1

    .line 249
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLfInvalid()Z

    move-result v1

    .line 250
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTireLeak()Z

    move-result v3

    .line 251
    iget-object v5, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v5, v5, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureLf:Landroid/widget/TextView;

    if-eqz v1, :cond_77

    goto :goto_7b

    :cond_77
    invoke-static {v0}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v4

    :goto_7b
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 253
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->pressureLeakFlicker(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    if-nez v3, :cond_8a

    .line 255
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureLf:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 258
    :cond_8a
    :goto_8a
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureLf:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureLf:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " bar"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private setRbTirePressureState(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 8

    .line 318
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getrBPressure()F

    move-result v0

    .line 319
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTirePressureAbnormal()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_26

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTireLowBattery()Z

    move-result v1

    if-nez v1, :cond_26

    .line 320
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTireLeak()Z

    move-result v1

    if-nez v1, :cond_26

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBSensor()Z

    move-result v1

    if-nez v1, :cond_26

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRbInvalid()Z

    move-result v1

    if-eqz v1, :cond_24

    goto :goto_26

    :cond_24
    move v1, v2

    goto :goto_27

    :cond_26
    :goto_26
    const/4 v1, 0x1

    :goto_27
    const v3, 0x7f100365

    if-eqz v1, :cond_37

    .line 322
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureRb:Landroid/widget/TextView;

    const v4, 0x7f100366

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextAppearance(I)V

    goto :goto_3e

    .line 324
    :cond_37
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureRb:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextAppearance(I)V

    .line 327
    :goto_3e
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRbTPMSTimeOut()Z

    move-result v1

    const-string v4, "-.-"

    if-eqz v1, :cond_5c

    .line 328
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureRb:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 329
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureRb:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTextAppearance(I)V

    .line 330
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureRb:Landroid/widget/TextView;

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_8a

    :cond_5c
    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x41200000    # 10.0f

    mul-float/2addr v0, v1

    .line 332
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v1

    .line 333
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRbInvalid()Z

    move-result v1

    .line 334
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTireLeak()Z

    move-result v3

    .line 335
    iget-object v5, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v5, v5, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureRb:Landroid/widget/TextView;

    if-eqz v1, :cond_77

    goto :goto_7b

    :cond_77
    invoke-static {v0}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v4

    :goto_7b
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 337
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->pressureLeakFlicker(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    if-nez v3, :cond_8a

    .line 339
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureRb:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 342
    :cond_8a
    :goto_8a
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureRb:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureRb:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " bar"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private setRfTirePressureState(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 8

    .line 262
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getrFPressure()F

    move-result v0

    .line 263
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTirePressureAbnormal()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_26

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTireLowBattery()Z

    move-result v1

    if-nez v1, :cond_26

    .line 264
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTireLeak()Z

    move-result v1

    if-nez v1, :cond_26

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFSensor()Z

    move-result v1

    if-nez v1, :cond_26

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRfInvalid()Z

    move-result v1

    if-eqz v1, :cond_24

    goto :goto_26

    :cond_24
    move v1, v2

    goto :goto_27

    :cond_26
    :goto_26
    const/4 v1, 0x1

    :goto_27
    const v3, 0x7f100365

    if-eqz v1, :cond_37

    .line 266
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureRf:Landroid/widget/TextView;

    const v4, 0x7f100366

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextAppearance(I)V

    goto :goto_3e

    .line 268
    :cond_37
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureRf:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextAppearance(I)V

    .line 271
    :goto_3e
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRfTPMSTimeOut()Z

    move-result v1

    const-string v4, "-.-"

    if-eqz v1, :cond_5c

    .line 272
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureRf:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 273
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureRf:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTextAppearance(I)V

    .line 274
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureRf:Landroid/widget/TextView;

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_8a

    :cond_5c
    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x41200000    # 10.0f

    mul-float/2addr v0, v1

    .line 276
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v1

    .line 277
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRfInvalid()Z

    move-result v1

    .line 278
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTireLeak()Z

    move-result v3

    .line 279
    iget-object v5, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v5, v5, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureRf:Landroid/widget/TextView;

    if-eqz v1, :cond_77

    goto :goto_7b

    :cond_77
    invoke-static {v0}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v4

    :goto_7b
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 281
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->pressureLeakFlicker(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    if-nez v3, :cond_8a

    .line 283
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureRf:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 286
    :cond_8a
    :goto_8a
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureRf:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tirepressureRf:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " bar"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private setSeatBeltFlick(Landroid/view/View;II)V
    .registers 7

    const/4 v0, 0x0

    const/4 v1, 0x4

    const/4 v2, 0x2

    if-ne p3, v2, :cond_c

    if-nez p2, :cond_8

    move v0, v1

    .line 372
    :cond_8
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_14

    :cond_c
    const/4 p2, 0x1

    if-ne p3, p2, :cond_10

    goto :goto_11

    :cond_10
    move v0, v1

    .line 374
    :goto_11
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_14
    return-void
.end method

.method private setTireFlick(Landroid/view/View;ZI)V
    .registers 5

    const/4 v0, 0x0

    if-eqz p2, :cond_a

    if-nez p3, :cond_6

    const/4 v0, 0x4

    .line 380
    :cond_6
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_d

    .line 382
    :cond_a
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_d
    return-void
.end method


# virtual methods
.method protected bridge synthetic generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 29
    invoke-super {p0}, Landroid/widget/FrameLayout;->generateDefaultLayoutParams()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 29
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
    .registers 2

    .line 29
    invoke-super {p0}, Landroid/widget/FrameLayout;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    return-object v0
.end method

.method public synthetic lambda$updateCarSeatStatus$2$SmallFaultCardView(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 2

    .line 476
    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->showSeatStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    return-void
.end method

.method public synthetic lambda$updateCarTireStatus$1$SmallFaultCardView(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 2

    .line 466
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mCarStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    .line 467
    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->showTirePressure(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    .line 468
    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->showTireTemp(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    .line 469
    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->showTireWarnPic(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 4

    .line 481
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 482
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isThemeChanged(Landroid/content/res/Configuration;)Z

    move-result p1

    if-eqz p1, :cond_52

    .line 483
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->getRoot()Landroid/widget/FrameLayout;

    move-result-object p1

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f070526

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const p1, 0x7f070190

    .line 485
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp36()Z

    move-result v0

    if-eqz v0, :cond_2c

    const p1, 0x7f07018f

    goto :goto_35

    .line 487
    :cond_2c
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp41()Z

    move-result v0

    if-eqz v0, :cond_35

    const p1, 0x7f070191

    .line 490
    :cond_35
    :goto_35
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->beltCarModel:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 491
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tireCarModel:Landroid/widget/ImageView;

    const v0, 0x7f070551

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 492
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mCarStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    if-eqz p1, :cond_52

    .line 493
    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->showTirePressure(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    .line 494
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mCarStatusInfo:Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;

    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->showTireTemp(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    :cond_52
    return-void
.end method

.method public declared-synchronized showSeatStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 12

    monitor-enter p0

    .line 121
    :try_start_1
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLFSeated()I

    move-result v0

    .line 123
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRFSeated()I

    move-result v1

    .line 125
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLBSeated()I

    move-result v2

    .line 127
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getMBSeated()I

    move-result v3

    .line 129
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRBSeated()I

    move-result v4

    .line 131
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->seatFlicker(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    const/4 p1, 0x4

    const/4 v5, 0x0

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eq v0, v6, :cond_2a

    .line 134
    iget-object v8, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v8, v8, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->seatLf:Landroid/widget/ImageView;

    if-ne v0, v7, :cond_26

    move v9, v5

    goto :goto_27

    :cond_26
    move v9, p1

    :goto_27
    invoke-virtual {v8, v9}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_2a
    if-eq v1, v6, :cond_38

    .line 137
    iget-object v8, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v8, v8, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->seatRf:Landroid/widget/ImageView;

    if-ne v1, v7, :cond_34

    move v9, v5

    goto :goto_35

    :cond_34
    move v9, p1

    :goto_35
    invoke-virtual {v8, v9}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_38
    if-eq v2, v6, :cond_46

    .line 140
    iget-object v8, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v8, v8, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->seatLb:Landroid/widget/ImageView;

    if-ne v2, v7, :cond_42

    move v9, v5

    goto :goto_43

    :cond_42
    move v9, p1

    :goto_43
    invoke-virtual {v8, v9}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_46
    if-eq v3, v6, :cond_54

    .line 143
    iget-object v8, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v8, v8, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->seatMb:Landroid/widget/ImageView;

    if-ne v3, v7, :cond_50

    move v9, v5

    goto :goto_51

    :cond_50
    move v9, p1

    :goto_51
    invoke-virtual {v8, v9}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_54
    if-eq v4, v6, :cond_60

    .line 146
    iget-object v8, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v8, v8, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->seatRb:Landroid/widget/ImageView;

    if-ne v4, v7, :cond_5d

    move p1, v5

    :cond_5d
    invoke-virtual {v8, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_60
    if-eq v0, v7, :cond_76

    if-eq v0, v6, :cond_76

    if-eq v1, v7, :cond_76

    if-eq v1, v6, :cond_76

    if-eq v2, v7, :cond_76

    if-eq v2, v6, :cond_76

    if-eq v3, v7, :cond_76

    if-eq v3, v6, :cond_76

    if-eq v4, v7, :cond_76

    if-ne v4, v6, :cond_75

    goto :goto_76

    :cond_75
    move v7, v5

    .line 153
    :cond_76
    :goto_76
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->beltLayout:Landroidx/constraintlayout/widget/ConstraintLayout;

    const/16 v0, 0x8

    if-eqz v7, :cond_80

    move v1, v5

    goto :goto_81

    :cond_80
    move v1, v0

    :goto_81
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 154
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tireLayout:Landroidx/constraintlayout/widget/ConstraintLayout;

    if-eqz v7, :cond_8b

    move v5, v0

    :cond_8b
    invoke-virtual {p1, v5}, Landroid/view/ViewGroup;->setVisibility(I)V
    :try_end_8e
    .catchall {:try_start_1 .. :try_end_8e} :catchall_90

    .line 155
    monitor-exit p0

    return-void

    :catchall_90
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public showTirePressure(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 2

    .line 226
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->setLfTirePressureState(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    .line 227
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->setRfTirePressureState(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    .line 228
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->setLbTirePressureState(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    .line 229
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->setRbTirePressureState(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    return-void
.end method

.method public showTireTemp(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 16

    .line 159
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getlFTemp()I

    move-result v0

    .line 160
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getrFTemp()I

    move-result v1

    .line 161
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getlBTemp()I

    move-result v2

    .line 162
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getrBTemp()I

    move-result v3

    .line 164
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLfTPMSTimeOut()Z

    move-result v4

    const-string v5, "\u2103"

    const-string v6, "--"

    const/16 v7, 0x8

    const v8, 0x7f050522

    const-string v9, "--\u2103"

    const v10, 0x7f050521

    const/4 v11, 0x0

    if-eqz v4, :cond_43

    .line 165
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tiretempLf:Landroid/widget/TextView;

    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 166
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tiretempLf:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v10}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 167
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tiretempLf:Landroid/widget/TextView;

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_9f

    .line 169
    :cond_43
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTireTempAbnormal()Z

    move-result v4

    if-nez v4, :cond_67

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTempInvalid()Z

    move-result v4

    if-eqz v4, :cond_50

    goto :goto_67

    .line 173
    :cond_50
    iget-object v4, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v4, v4, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tiretempLf:Landroid/widget/TextView;

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 174
    iget-object v4, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v4, v4, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tiretempLf:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-static {v12, v10}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v12

    invoke-virtual {v4, v12}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_7d

    .line 170
    :cond_67
    :goto_67
    iget-object v4, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v4, v4, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tiretempLf:Landroid/widget/TextView;

    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 171
    iget-object v4, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v4, v4, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tiretempLf:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-static {v12, v8}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v12

    invoke-virtual {v4, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 176
    :goto_7d
    iget-object v4, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v4, v4, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tiretempLf:Landroid/widget/TextView;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTempInvalid()Z

    move-result v13

    if-eqz v13, :cond_8e

    move-object v0, v6

    goto :goto_92

    :cond_8e
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    :goto_92
    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 179
    :goto_9f
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRfTPMSTimeOut()Z

    move-result v0

    if-eqz v0, :cond_c3

    .line 180
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tiretempRf:Landroid/widget/TextView;

    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 181
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tiretempRf:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v10}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 182
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tiretempRf:Landroid/widget/TextView;

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_11f

    .line 184
    :cond_c3
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTireTempAbnormal()Z

    move-result v0

    if-nez v0, :cond_e7

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTempInvalid()Z

    move-result v0

    if-eqz v0, :cond_d0

    goto :goto_e7

    .line 188
    :cond_d0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tiretempRf:Landroid/widget/TextView;

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 189
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tiretempRf:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v10}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_fd

    .line 185
    :cond_e7
    :goto_e7
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tiretempRf:Landroid/widget/TextView;

    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 186
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tiretempRf:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v8}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 191
    :goto_fd
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tiretempRf:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTempInvalid()Z

    move-result v12

    if-eqz v12, :cond_10e

    move-object v1, v6

    goto :goto_112

    :cond_10e
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :goto_112
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 194
    :goto_11f
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLbTPMSTimeOut()Z

    move-result v0

    if-eqz v0, :cond_143

    .line 195
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tiretempLb:Landroid/widget/TextView;

    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 196
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tiretempLb:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v10}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 197
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tiretempLb:Landroid/widget/TextView;

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_19f

    .line 199
    :cond_143
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTireTempAbnormal()Z

    move-result v0

    if-nez v0, :cond_167

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTempInvalid()Z

    move-result v0

    if-eqz v0, :cond_150

    goto :goto_167

    .line 203
    :cond_150
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tiretempLb:Landroid/widget/TextView;

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 204
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tiretempLb:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v10}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_17d

    .line 200
    :cond_167
    :goto_167
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tiretempLb:Landroid/widget/TextView;

    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 201
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tiretempLb:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v8}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 206
    :goto_17d
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tiretempLb:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTempInvalid()Z

    move-result v4

    if-eqz v4, :cond_18e

    move-object v2, v6

    goto :goto_192

    :cond_18e
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    :goto_192
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 209
    :goto_19f
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRbTPMSTimeOut()Z

    move-result v0

    if-eqz v0, :cond_1c3

    .line 210
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tiretempRb:Landroid/widget/TextView;

    invoke-virtual {p1, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 211
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tiretempRb:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v10}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 212
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tiretempRb:Landroid/widget/TextView;

    invoke-virtual {p1, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_21e

    .line 214
    :cond_1c3
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTireTempAbnormal()Z

    move-result v0

    if-nez v0, :cond_1e7

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTempInvalid()Z

    move-result v0

    if-eqz v0, :cond_1d0

    goto :goto_1e7

    .line 218
    :cond_1d0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tiretempRb:Landroid/widget/TextView;

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 219
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tiretempRb:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v10}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1fd

    .line 215
    :cond_1e7
    :goto_1e7
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tiretempRb:Landroid/widget/TextView;

    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 216
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tiretempRb:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v8}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 221
    :goto_1fd
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tiretempRb:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTempInvalid()Z

    move-result p1

    if-eqz p1, :cond_20d

    goto :goto_211

    :cond_20d
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    :goto_211
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_21e
    return-void
.end method

.method public showTireWarnPic(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 8

    .line 79
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTirePressureAbnormal()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_2f

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTireTempAbnormal()Z

    move-result v0

    if-nez v0, :cond_2f

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTireLowBattery()Z

    move-result v0

    if-nez v0, :cond_2f

    .line 80
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTireLeak()Z

    move-result v0

    if-nez v0, :cond_2f

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFSensor()Z

    move-result v0

    if-nez v0, :cond_2f

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLfInvalid()Z

    move-result v0

    if-nez v0, :cond_2f

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTempInvalid()Z

    move-result v0

    if-eqz v0, :cond_2d

    goto :goto_2f

    :cond_2d
    move v0, v2

    goto :goto_30

    :cond_2f
    :goto_2f
    move v0, v1

    .line 81
    :goto_30
    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v3, v3, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tireAbnormalLf:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    const v3, 0x7f070529

    const v4, 0x7f070528

    if-eqz v0, :cond_47

    .line 83
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tireAbnormalLf:Landroid/widget/ImageView;

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_4e

    .line 85
    :cond_47
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tireAbnormalLf:Landroid/widget/ImageView;

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 88
    :goto_4e
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTirePressureAbnormal()Z

    move-result v0

    if-nez v0, :cond_7b

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTireTempAbnormal()Z

    move-result v0

    if-nez v0, :cond_7b

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTireLowBattery()Z

    move-result v0

    if-nez v0, :cond_7b

    .line 89
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTireLeak()Z

    move-result v0

    if-nez v0, :cond_7b

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFSensor()Z

    move-result v0

    if-nez v0, :cond_7b

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRfInvalid()Z

    move-result v0

    if-nez v0, :cond_7b

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTempInvalid()Z

    move-result v0

    if-eqz v0, :cond_79

    goto :goto_7b

    :cond_79
    move v0, v2

    goto :goto_7c

    :cond_7b
    :goto_7b
    move v0, v1

    .line 90
    :goto_7c
    iget-object v5, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v5, v5, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tireAbnormalRf:Landroid/widget/ImageView;

    invoke-virtual {v5, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    if-eqz v0, :cond_8d

    .line 92
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tireAbnormalRf:Landroid/widget/ImageView;

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_94

    .line 94
    :cond_8d
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tireAbnormalRf:Landroid/widget/ImageView;

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 97
    :goto_94
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTirePressureAbnormal()Z

    move-result v0

    if-nez v0, :cond_c1

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTireTempAbnormal()Z

    move-result v0

    if-nez v0, :cond_c1

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTireLowBattery()Z

    move-result v0

    if-nez v0, :cond_c1

    .line 98
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTireLeak()Z

    move-result v0

    if-nez v0, :cond_c1

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBSensor()Z

    move-result v0

    if-nez v0, :cond_c1

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLbInvalid()Z

    move-result v0

    if-nez v0, :cond_c1

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTempInvalid()Z

    move-result v0

    if-eqz v0, :cond_bf

    goto :goto_c1

    :cond_bf
    move v0, v2

    goto :goto_c2

    :cond_c1
    :goto_c1
    move v0, v1

    .line 99
    :goto_c2
    iget-object v5, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v5, v5, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tireAbnormalLb:Landroid/widget/ImageView;

    invoke-virtual {v5, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    if-eqz v0, :cond_d3

    .line 101
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tireAbnormalLb:Landroid/widget/ImageView;

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_da

    .line 103
    :cond_d3
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tireAbnormalLb:Landroid/widget/ImageView;

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 106
    :goto_da
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTirePressureAbnormal()Z

    move-result v0

    if-nez v0, :cond_106

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTireTempAbnormal()Z

    move-result v0

    if-nez v0, :cond_106

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTireLowBattery()Z

    move-result v0

    if-nez v0, :cond_106

    .line 107
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTireLeak()Z

    move-result v0

    if-nez v0, :cond_106

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBSensor()Z

    move-result v0

    if-nez v0, :cond_106

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRbInvalid()Z

    move-result v0

    if-nez v0, :cond_106

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTempInvalid()Z

    move-result p1

    if-eqz p1, :cond_105

    goto :goto_106

    :cond_105
    move v1, v2

    .line 108
    :cond_106
    :goto_106
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tireAbnormalRb:Landroid/widget/ImageView;

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    if-eqz v1, :cond_117

    .line 110
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tireAbnormalRb:Landroid/widget/ImageView;

    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_11e

    .line 112
    :cond_117
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->mBinding:Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/SmallFaultCardLayoutBinding;->tireAbnormalRb:Landroid/widget/ImageView;

    invoke-virtual {p1, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    :goto_11e
    return-void
.end method

.method public updateCarCoverStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 2

    return-void
.end method

.method public updateCarDoorStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 2

    return-void
.end method

.method public updateCarSeatStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 4

    .line 475
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateCarSeatStatus----"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SmallFaultCardView"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 476
    new-instance v0, Lcom/hozonauto/multiwindow/map/nav/fault/-$$Lambda$SmallFaultCardView$O2F8QNm9lbwYWL1hFuuflScODK4;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/-$$Lambda$SmallFaultCardView$O2F8QNm9lbwYWL1hFuuflScODK4;-><init>(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public updateCarStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 4

    .line 449
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateCarStatus---"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SmallFaultCardView"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 450
    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->updateCarTireStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    .line 451
    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;->updateCarSeatStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    return-void
.end method

.method public updateCarTireStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 4

    .line 464
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateCarTireStatus----"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SmallFaultCardView"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 465
    new-instance v0, Lcom/hozonauto/multiwindow/map/nav/fault/-$$Lambda$SmallFaultCardView$KYQN7PB-IMo1-k0yDrnS70JxAL8;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/-$$Lambda$SmallFaultCardView$KYQN7PB-IMo1-k0yDrnS70JxAL8;-><init>(Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V

    return-void
.end method
