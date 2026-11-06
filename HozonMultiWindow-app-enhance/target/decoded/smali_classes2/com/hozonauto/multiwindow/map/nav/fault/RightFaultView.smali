.class public Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;
.super Landroid/widget/FrameLayout;
.source "RightFaultView.java"

# interfaces
.implements Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$CardSizeChangeListener;
    }
.end annotation


# instance fields
.field private dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

.field private flag:I

.field private final handler:Lcom/hozonauto/commonbase/utils/WeakHandler;

.field private isBigCard:Z

.field private isTbtShow:Z

.field private leakFlag:I

.field private leakTimer:Ljava/util/Timer;

.field private listener:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$CardSizeChangeListener;

.field private final mContext:Landroid/content/Context;

.field private seatTimer:Ljava/util/Timer;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 64
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 68
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 72
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    .line 53
    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->flag:I

    .line 54
    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->leakFlag:I

    .line 58
    iput-boolean p2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    const/4 p2, 0x1

    .line 59
    iput-boolean p2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    .line 467
    new-instance p2, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p3

    invoke-direct {p2, p0, p3}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$4;-><init>(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;Landroid/os/Looper;)V

    iput-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->handler:Lcom/hozonauto/commonbase/utils/WeakHandler;

    .line 73
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->mContext:Landroid/content/Context;

    .line 74
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p2, -0x1

    invoke-direct {p1, p2, p2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 75
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->onCreateView()V

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    return-object p0
.end method

.method static synthetic access$100(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$CardSizeChangeListener;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->listener:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$CardSizeChangeListener;

    return-object p0
.end method

.method static synthetic access$200(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;ZZ)V
    .locals 0

    .line 42
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->updateEP32UI(ZZ)V

    return-void
.end method

.method static synthetic access$300(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)I
    .locals 0

    .line 42
    iget p0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->flag:I

    return p0
.end method

.method static synthetic access$302(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;I)I
    .locals 0

    .line 42
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->flag:I

    return p1
.end method

.method static synthetic access$400(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/commonbase/utils/WeakHandler;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->handler:Lcom/hozonauto/commonbase/utils/WeakHandler;

    return-object p0
.end method

.method static synthetic access$500(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)I
    .locals 0

    .line 42
    iget p0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->leakFlag:I

    return p0
.end method

.method static synthetic access$502(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;I)I
    .locals 0

    .line 42
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->leakFlag:I

    return p1
.end method

.method private getDimenSize(I)I
    .locals 1
    .param p1    # I
        .annotation build Landroidx/annotation/DimenRes;
        .end annotation
    .end param

    .line 918
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    return p1
.end method

.method private onCreateView()V
    .locals 2

    .line 80
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, p0, v1}, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    .line 81
    invoke-static {}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->getInstance()Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->setCarStatusView(Lcom/hozonauto/multiwindow/map/nav/fault/ICarStatusView;)V

    .line 82
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    if-nez v0, :cond_0

    .line 83
    invoke-static {}, Lcom/hozonauto/commonbase/utils/FontScaleManager;->getInstance()Lcom/hozonauto/commonbase/utils/FontScaleManager;

    move-result-object v0

    new-instance v1, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$1;

    invoke-direct {v1, p0}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$1;-><init>(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)V

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/utils/FontScaleManager;->addFontScaleChangedListener(Lcom/hozonauto/commonbase/utils/FontScaleManager$FontScaleChangedListener;)V

    .line 98
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->rearSeatbeltLayout:Landroid/view/View;

    new-instance v1, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$2;

    invoke-direct {v1, p0}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$2;-><init>(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private pressureLeakFlicker(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .locals 8

    .line 564
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTireLeak()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTireLeak()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTireLeak()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTireLeak()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 565
    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "pressureLeakFlicker-->isLeakFlicker:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " leakTimer:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->leakTimer:Ljava/util/Timer;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "RightFaultView"

    invoke-static {v3, v2}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_2

    .line 567
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->leakTimer:Ljava/util/Timer;

    if-nez v0, :cond_4

    .line 568
    iput v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->leakFlag:I

    .line 569
    new-instance v2, Ljava/util/Timer;

    invoke-direct {v2}, Ljava/util/Timer;-><init>()V

    iput-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->leakTimer:Ljava/util/Timer;

    .line 570
    new-instance v3, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$6;

    invoke-direct {v3, p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$6;-><init>(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0xfa

    invoke-virtual/range {v2 .. v7}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    goto :goto_2

    .line 583
    :cond_2
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->leakTimer:Ljava/util/Timer;

    if-eqz p1, :cond_3

    .line 584
    invoke-virtual {p1}, Ljava/util/Timer;->cancel()V

    .line 585
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->leakTimer:Ljava/util/Timer;

    invoke-virtual {p1}, Ljava/util/Timer;->purge()I

    const/4 p1, 0x0

    .line 586
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->leakTimer:Ljava/util/Timer;

    .line 588
    :cond_3
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->handler:Lcom/hozonauto/commonbase/utils/WeakHandler;

    const/16 v0, 0x3e6

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/utils/WeakHandler;->removeMessages(I)V

    :cond_4
    :goto_2
    return-void
.end method

.method private seatFlicker(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .locals 8

    .line 531
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLFSeated()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRFSeated()I

    move-result v0

    if-eq v0, v2, :cond_1

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLBSeated()I

    move-result v0

    if-eq v0, v2, :cond_1

    .line 532
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getMBSeated()I

    move-result v0

    if-eq v0, v2, :cond_1

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRBSeated()I

    move-result v0

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 533
    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "seatFlicker--> isFlicker:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " seatTimer:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->seatTimer:Ljava/util/Timer;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "RightFaultView"

    invoke-static {v3, v2}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_2

    .line 535
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->seatTimer:Ljava/util/Timer;

    if-nez v0, :cond_4

    .line 536
    iput v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->flag:I

    .line 537
    new-instance v2, Ljava/util/Timer;

    invoke-direct {v2}, Ljava/util/Timer;-><init>()V

    iput-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->seatTimer:Ljava/util/Timer;

    .line 538
    new-instance v3, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$5;

    invoke-direct {v3, p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$5;-><init>(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x1f4

    invoke-virtual/range {v2 .. v7}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    goto :goto_2

    .line 551
    :cond_2
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->seatTimer:Ljava/util/Timer;

    if-eqz p1, :cond_3

    .line 552
    invoke-virtual {p1}, Ljava/util/Timer;->cancel()V

    .line 553
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->seatTimer:Ljava/util/Timer;

    invoke-virtual {p1}, Ljava/util/Timer;->purge()I

    const/4 p1, 0x0

    .line 554
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->seatTimer:Ljava/util/Timer;

    .line 556
    :cond_3
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->handler:Lcom/hozonauto/commonbase/utils/WeakHandler;

    const/16 v0, 0x3e7

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/utils/WeakHandler;->removeMessages(I)V

    :cond_4
    :goto_2
    return-void
.end method

.method private setTireAbnormalState(Landroid/widget/ImageView;Z)V
    .locals 2

    const-string v0, "RightFaultView"

    const-string v1, "setTireAbnormalState"

    .line 202
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 203
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 204
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 206
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 207
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-nez v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    if-eqz v0, :cond_2

    if-eqz p2, :cond_1

    const p2, 0x7f07054f

    goto :goto_0

    :cond_1
    const p2, 0x7f07054b

    goto :goto_0

    :cond_2
    if-eqz p2, :cond_3

    const p2, 0x7f070550

    goto :goto_0

    :cond_3
    const p2, 0x7f07054c

    goto :goto_0

    .line 214
    :cond_4
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v0, :cond_6

    if-eqz p2, :cond_5

    const p2, 0x7f07054d

    goto :goto_0

    :cond_5
    const p2, 0x7f070549

    goto :goto_0

    :cond_6
    if-eqz p2, :cond_7

    const p2, 0x7f07054e

    goto :goto_0

    :cond_7
    const p2, 0x7f07054a

    .line 220
    :goto_0
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method private updateEP32UI(ZZ)V
    .locals 18

    move-object/from16 v0, p0

    move/from16 v1, p2

    .line 605
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " oldCardIsBig:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " mBigCard:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "RightFaultView"

    invoke-static {v3, v2}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 606
    iget-boolean v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-ne v2, v1, :cond_0

    if-nez p1, :cond_0

    return-void

    .line 607
    :cond_0
    iput-boolean v1, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    .line 608
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->getRoot()Landroid/widget/RelativeLayout;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iget-boolean v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v2, :cond_1

    const v2, 0x7f060f4a

    goto :goto_0

    :cond_1
    const v2, 0x7f060ed2

    :goto_0
    invoke-direct {v0, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v2

    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 610
    iget-boolean v1, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v1, :cond_2

    iget-boolean v1, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-nez v1, :cond_2

    const/4 v1, 0x1

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    .line 612
    :goto_1
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->listener:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$CardSizeChangeListener;

    if-eqz v2, :cond_3

    .line 613
    invoke-interface {v2, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$CardSizeChangeListener;->sizeChanged(Z)V

    .line 614
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->rearSeatbeltLayout:Landroid/view/View;

    xor-int/lit8 v3, v1, 0x1

    invoke-virtual {v2, v3}, Landroid/view/View;->setEnabled(Z)V

    .line 617
    :cond_3
    invoke-direct {v0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->updateEp32Res(Z)V

    .line 619
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->car1:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_4

    const v4, 0x7f0610b5

    goto :goto_2

    .line 620
    :cond_4
    iget-boolean v4, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v4, :cond_5

    iget-boolean v4, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v4, :cond_5

    const v4, 0x7f060ed2

    goto :goto_2

    :cond_5
    const v4, 0x7f060f0b

    :goto_2
    invoke-direct {v0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v4

    iput v4, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    if-eqz v1, :cond_6

    const v4, 0x7f061071

    goto :goto_3

    :cond_6
    const v4, 0x7f061000

    .line 621
    :goto_3
    invoke-direct {v0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v4

    iput v4, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    const v4, 0x7f060ed1

    if-eqz v1, :cond_7

    move v5, v4

    goto :goto_4

    :cond_7
    const v5, 0x7f06113c

    .line 622
    :goto_4
    invoke-direct {v0, v5}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v5

    iput v5, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 625
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureLf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    const v5, 0x7f060ed6

    if-eqz v1, :cond_8

    const v6, 0x7f061119

    goto :goto_5

    .line 626
    :cond_8
    iget-boolean v6, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v6, :cond_9

    iget-boolean v6, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v6, :cond_9

    move v6, v5

    goto :goto_5

    :cond_9
    const v6, 0x7f060f2c

    :goto_5
    invoke-direct {v0, v6}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v6

    iput v6, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    const v6, 0x7f061019

    const v7, 0x7f060fdf

    if-eqz v1, :cond_a

    move v8, v7

    goto :goto_6

    :cond_a
    move v8, v6

    .line 627
    :goto_6
    invoke-direct {v0, v8}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v8

    iput v8, v2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 629
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempLf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    const v8, 0x7f060ee7

    if-eqz v1, :cond_b

    const v9, 0x7f061135

    goto :goto_7

    .line 630
    :cond_b
    iget-boolean v9, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v9, :cond_c

    iget-boolean v9, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v9, :cond_c

    move v9, v8

    goto :goto_7

    :cond_c
    move v9, v7

    :goto_7
    invoke-direct {v0, v9}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v9

    iput v9, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    if-eqz v1, :cond_d

    move v9, v7

    goto :goto_8

    :cond_d
    move v9, v6

    .line 631
    :goto_8
    invoke-direct {v0, v9}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v9

    iput v9, v2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 633
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tireAbnormalLf:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    const v9, 0x7f061137

    .line 634
    invoke-direct {v0, v9}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v10

    iput v10, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    const v10, 0x7f060f21

    if-eqz v1, :cond_e

    move v11, v10

    goto :goto_9

    :cond_e
    const v11, 0x7f060f0b

    .line 635
    :goto_9
    invoke-direct {v0, v11}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v11

    iput v11, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    const v11, 0x7f060f7a

    if-eqz v1, :cond_f

    const v12, 0x7f061129

    goto :goto_a

    .line 636
    :cond_f
    iget-boolean v12, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v12, :cond_10

    iget-boolean v12, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v12, :cond_10

    const v12, 0x7f060edd

    goto :goto_a

    :cond_10
    move v12, v11

    :goto_a
    invoke-direct {v0, v12}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v12

    iput v12, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    const v12, 0x7f061133

    const v13, 0x7f06112f

    if-eqz v1, :cond_11

    move v14, v13

    goto :goto_b

    :cond_11
    move v14, v12

    .line 637
    :goto_b
    invoke-direct {v0, v14}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v14

    iput v14, v2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 640
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureRf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_12

    const v14, 0x7f061119

    goto :goto_c

    .line 641
    :cond_12
    iget-boolean v14, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v14, :cond_13

    iget-boolean v14, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v14, :cond_13

    move v14, v5

    goto :goto_c

    :cond_13
    const v14, 0x7f060f2c

    :goto_c
    invoke-direct {v0, v14}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v14

    iput v14, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    const v14, 0x7f060ee1

    if-eqz v1, :cond_14

    move v15, v8

    goto :goto_d

    :cond_14
    move v15, v14

    .line 642
    :goto_d
    invoke-direct {v0, v15}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v15

    iput v15, v2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 644
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempRf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_15

    const v15, 0x7f061135

    goto :goto_e

    .line 645
    :cond_15
    iget-boolean v15, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v15, :cond_16

    iget-boolean v15, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v15, :cond_16

    move v15, v8

    goto :goto_e

    :cond_16
    move v15, v7

    :goto_e
    invoke-direct {v0, v15}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v15

    iput v15, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    if-eqz v1, :cond_17

    move v15, v8

    goto :goto_f

    :cond_17
    move v15, v14

    .line 646
    :goto_f
    invoke-direct {v0, v15}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v15

    iput v15, v2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 648
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tireAbnormalRf:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    .line 649
    invoke-direct {v0, v9}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v15

    iput v15, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    if-eqz v1, :cond_18

    move v15, v10

    goto :goto_10

    :cond_18
    const v15, 0x7f060f0b

    .line 650
    :goto_10
    invoke-direct {v0, v15}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v15

    iput v15, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    if-eqz v1, :cond_19

    const v15, 0x7f061129

    goto :goto_11

    .line 651
    :cond_19
    iget-boolean v15, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v15, :cond_1a

    iget-boolean v15, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v15, :cond_1a

    const v15, 0x7f060edd

    goto :goto_11

    :cond_1a
    move v15, v11

    :goto_11
    invoke-direct {v0, v15}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v15

    iput v15, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    if-eqz v1, :cond_1b

    move v15, v13

    goto :goto_12

    :cond_1b
    move v15, v12

    .line 652
    :goto_12
    invoke-direct {v0, v15}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v15

    iput v15, v2, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    .line 656
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureLb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_1c

    const v15, 0x7f060ee3

    goto :goto_13

    .line 657
    :cond_1c
    iget-boolean v15, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v15, :cond_1d

    iget-boolean v15, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v15, :cond_1d

    const v15, 0x7f060f0a

    goto :goto_13

    :cond_1d
    const v15, 0x7f061128

    :goto_13
    invoke-direct {v0, v15}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v15

    iput v15, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    if-eqz v1, :cond_1e

    move v15, v7

    goto :goto_14

    :cond_1e
    move v15, v6

    .line 658
    :goto_14
    invoke-direct {v0, v15}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v15

    iput v15, v2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 660
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempLb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    const v15, 0x7f060f1c

    const v16, 0x7f060ef4

    const v17, 0x7f06113b

    if-eqz v1, :cond_1f

    move/from16 v3, v16

    goto :goto_15

    .line 661
    :cond_1f
    iget-boolean v3, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v3, :cond_20

    iget-boolean v3, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v3, :cond_20

    move v3, v15

    goto :goto_15

    :cond_20
    move/from16 v3, v17

    :goto_15
    invoke-direct {v0, v3}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    if-eqz v1, :cond_21

    goto :goto_16

    :cond_21
    move v7, v6

    .line 662
    :goto_16
    invoke-direct {v0, v7}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 664
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tireAbnormalLb:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    .line 665
    invoke-direct {v0, v9}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    if-eqz v1, :cond_22

    move v3, v10

    goto :goto_17

    :cond_22
    const v3, 0x7f060f0b

    .line 666
    :goto_17
    invoke-direct {v0, v3}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    if-eqz v1, :cond_23

    const v3, 0x7f060ee8

    goto :goto_18

    .line 667
    :cond_23
    iget-boolean v3, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v3, :cond_24

    iget-boolean v3, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v3, :cond_24

    const v3, 0x7f060f11

    goto :goto_18

    :cond_24
    move v3, v13

    :goto_18
    invoke-direct {v0, v3}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    if-eqz v1, :cond_25

    move v3, v13

    goto :goto_19

    :cond_25
    move v3, v12

    .line 668
    :goto_19
    invoke-direct {v0, v3}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 671
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureRb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_26

    const v3, 0x7f060ee3

    goto :goto_1a

    .line 672
    :cond_26
    iget-boolean v3, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v3, :cond_27

    iget-boolean v3, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v3, :cond_27

    const v3, 0x7f060f0a

    goto :goto_1a

    :cond_27
    const v3, 0x7f061128

    :goto_1a
    invoke-direct {v0, v3}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    if-eqz v1, :cond_28

    move v3, v8

    goto :goto_1b

    :cond_28
    move v3, v14

    .line 673
    :goto_1b
    invoke-direct {v0, v3}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 675
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempRb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_29

    move/from16 v3, v16

    goto :goto_1c

    .line 676
    :cond_29
    iget-boolean v3, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v3, :cond_2a

    iget-boolean v3, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v3, :cond_2a

    move v3, v15

    goto :goto_1c

    :cond_2a
    move/from16 v3, v17

    :goto_1c
    invoke-direct {v0, v3}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    if-eqz v1, :cond_2b

    goto :goto_1d

    :cond_2b
    move v8, v14

    .line 677
    :goto_1d
    invoke-direct {v0, v8}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 679
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tireAbnormalRb:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    .line 680
    invoke-direct {v0, v9}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    if-eqz v1, :cond_2c

    move v3, v10

    goto :goto_1e

    :cond_2c
    const v3, 0x7f060f0b

    .line 681
    :goto_1e
    invoke-direct {v0, v3}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    if-eqz v1, :cond_2d

    const v3, 0x7f060ee8

    goto :goto_1f

    .line 682
    :cond_2d
    iget-boolean v3, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v3, :cond_2e

    iget-boolean v3, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v3, :cond_2e

    const v3, 0x7f060f11

    goto :goto_1f

    :cond_2e
    move v3, v13

    :goto_1f
    invoke-direct {v0, v3}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    if-eqz v1, :cond_2f

    goto :goto_20

    :cond_2f
    move v13, v12

    .line 683
    :goto_20
    invoke-direct {v0, v13}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    .line 686
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->frontCover:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_30

    goto :goto_21

    :cond_30
    const v6, 0x7f060fbe

    .line 687
    :goto_21
    invoke-direct {v0, v6}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    const v3, 0x7f060f4e

    if-eqz v1, :cond_31

    const v6, 0x7f060f85

    goto :goto_22

    :cond_31
    move v6, v3

    .line 688
    :goto_22
    invoke-direct {v0, v6}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v6

    iput v6, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    const v6, 0x7f0610cb

    const v7, 0x7f060f16

    if-eqz v1, :cond_32

    move v8, v6

    goto :goto_23

    .line 689
    :cond_32
    iget-boolean v8, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v8, :cond_33

    iget-boolean v8, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v8, :cond_33

    const v8, 0x7f060ed3

    goto :goto_23

    :cond_33
    move v8, v7

    :goto_23
    invoke-direct {v0, v8}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v8

    iput v8, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 691
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->backCover:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_34

    const v11, 0x7f060fea

    .line 692
    :cond_34
    invoke-direct {v0, v11}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v8

    iput v8, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    const v8, 0x7f060f43

    if-eqz v1, :cond_35

    move v9, v8

    goto :goto_24

    :cond_35
    move v9, v7

    .line 693
    :goto_24
    invoke-direct {v0, v9}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v9

    iput v9, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    if-eqz v1, :cond_36

    move/from16 v15, v16

    goto :goto_25

    .line 694
    :cond_36
    iget-boolean v9, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v9, :cond_37

    iget-boolean v9, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v9, :cond_37

    goto :goto_25

    :cond_37
    move/from16 v15, v17

    :goto_25
    invoke-direct {v0, v15}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v9

    iput v9, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 697
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->doorOpenLf:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_38

    move v9, v3

    goto :goto_26

    :cond_38
    move v9, v7

    .line 698
    :goto_26
    invoke-direct {v0, v9}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v9

    iput v9, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    if-eqz v1, :cond_39

    const v9, 0x7f060f59

    goto :goto_27

    :cond_39
    move v9, v10

    .line 699
    :goto_27
    invoke-direct {v0, v9}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v9

    iput v9, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    const v9, 0x7f061126

    if-eqz v1, :cond_3a

    move v11, v6

    goto :goto_28

    :cond_3a
    move v11, v9

    .line 700
    :goto_28
    invoke-direct {v0, v11}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v11

    iput v11, v2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    if-eqz v1, :cond_3b

    const v11, 0x7f06113e

    goto :goto_29

    .line 701
    :cond_3b
    iget-boolean v11, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v11, :cond_3c

    iget-boolean v11, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v11, :cond_3c

    const v11, 0x7f060eee

    goto :goto_29

    :cond_3c
    const v11, 0x7f061024

    :goto_29
    invoke-direct {v0, v11}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v11

    iput v11, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 703
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->doorOpenLb:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_3d

    move v11, v3

    goto :goto_2a

    :cond_3d
    move v11, v7

    .line 704
    :goto_2a
    invoke-direct {v0, v11}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v11

    iput v11, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    if-eqz v1, :cond_3e

    move v11, v8

    goto :goto_2b

    :cond_3e
    move v11, v7

    .line 705
    :goto_2b
    invoke-direct {v0, v11}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v11

    iput v11, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    if-eqz v1, :cond_3f

    move v11, v6

    goto :goto_2c

    :cond_3f
    move v11, v9

    .line 706
    :goto_2c
    invoke-direct {v0, v11}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v11

    iput v11, v2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    if-eqz v1, :cond_40

    move v11, v4

    goto :goto_2d

    .line 707
    :cond_40
    iget-boolean v11, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v11, :cond_41

    iget-boolean v11, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v11, :cond_41

    const v11, 0x7f060eff

    goto :goto_2d

    :cond_41
    const v11, 0x7f0610d6

    :goto_2d
    invoke-direct {v0, v11}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v11

    iput v11, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 709
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->doorOpenRf:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_42

    move v11, v3

    goto :goto_2e

    :cond_42
    move v11, v7

    .line 710
    :goto_2e
    invoke-direct {v0, v11}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v11

    iput v11, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    if-eqz v1, :cond_43

    const v11, 0x7f060f59

    goto :goto_2f

    :cond_43
    move v11, v10

    .line 711
    :goto_2f
    invoke-direct {v0, v11}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v11

    iput v11, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    if-eqz v1, :cond_44

    move v11, v6

    goto :goto_30

    :cond_44
    move v11, v9

    .line 712
    :goto_30
    invoke-direct {v0, v11}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v11

    iput v11, v2, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    if-eqz v1, :cond_45

    const v11, 0x7f06113e

    goto :goto_31

    .line 713
    :cond_45
    iget-boolean v11, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v11, :cond_46

    iget-boolean v11, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v11, :cond_46

    const v11, 0x7f060eee

    goto :goto_31

    :cond_46
    const v11, 0x7f061024

    :goto_31
    invoke-direct {v0, v11}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v11

    iput v11, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 715
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->doorOpenRb:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_47

    goto :goto_32

    :cond_47
    move v3, v7

    .line 716
    :goto_32
    invoke-direct {v0, v3}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    if-eqz v1, :cond_48

    move v7, v8

    .line 717
    :cond_48
    invoke-direct {v0, v7}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    if-eqz v1, :cond_49

    goto :goto_33

    :cond_49
    move v6, v9

    .line 718
    :goto_33
    invoke-direct {v0, v6}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    if-eqz v1, :cond_4a

    goto :goto_34

    .line 719
    :cond_4a
    iget-boolean v3, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v3, :cond_4b

    iget-boolean v3, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v3, :cond_4b

    const v4, 0x7f060eff

    goto :goto_34

    :cond_4b
    const v4, 0x7f0610d6

    :goto_34
    invoke-direct {v0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 722
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatLf:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    const v3, 0x7f060f38

    if-eqz v1, :cond_4c

    move v4, v3

    goto :goto_35

    :cond_4c
    const v4, 0x7f060f0b

    .line 723
    :goto_35
    invoke-direct {v0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v4

    iput v4, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    if-eqz v1, :cond_4d

    const v4, 0x7f060f6f

    goto :goto_36

    :cond_4d
    move v4, v3

    .line 724
    :goto_36
    invoke-direct {v0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v4

    iput v4, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    if-eqz v1, :cond_4e

    goto :goto_37

    :cond_4e
    const v12, 0x7f061139

    .line 725
    :goto_37
    invoke-direct {v0, v12}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v4

    iput v4, v2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    if-eqz v1, :cond_4f

    move/from16 v4, v17

    goto :goto_38

    .line 726
    :cond_4f
    iget-boolean v4, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v4, :cond_50

    iget-boolean v4, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v4, :cond_50

    const v4, 0x7f060eec

    goto :goto_38

    :cond_50
    const v4, 0x7f06100b

    :goto_38
    invoke-direct {v0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v4

    iput v4, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 728
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatRf:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_51

    move v4, v3

    goto :goto_39

    :cond_51
    const v4, 0x7f060f0b

    .line 729
    :goto_39
    invoke-direct {v0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v4

    iput v4, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    if-eqz v1, :cond_52

    const v3, 0x7f060f6f

    .line 730
    :cond_52
    invoke-direct {v0, v3}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    if-eqz v1, :cond_53

    :goto_3a
    move/from16 v3, v17

    goto :goto_3b

    .line 731
    :cond_53
    iget-boolean v3, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v3, :cond_54

    iget-boolean v3, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v3, :cond_54

    const v17, 0x7f060eec

    goto :goto_3a

    :cond_54
    const v17, 0x7f06100b

    goto :goto_3a

    :goto_3b
    invoke-direct {v0, v3}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 733
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatLb:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    const v3, 0x7f060ef5

    if-eqz v1, :cond_55

    move v4, v3

    goto :goto_3c

    :cond_55
    const v4, 0x7f060ed4

    .line 734
    :goto_3c
    invoke-direct {v0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v4

    iput v4, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    if-eqz v1, :cond_56

    move v4, v10

    goto :goto_3d

    :cond_56
    move v4, v3

    .line 735
    :goto_3d
    invoke-direct {v0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v4

    iput v4, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    if-eqz v1, :cond_57

    const v4, 0x7f061132

    goto :goto_3e

    :cond_57
    const v4, 0x7f061139

    .line 736
    :goto_3e
    invoke-direct {v0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v4

    iput v4, v2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    if-eqz v1, :cond_58

    move v4, v5

    goto :goto_3f

    .line 737
    :cond_58
    iget-boolean v4, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v4, :cond_59

    iget-boolean v4, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v4, :cond_59

    const v4, 0x7f060f04

    goto :goto_3f

    :cond_59
    const v4, 0x7f061103

    :goto_3f
    invoke-direct {v0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v4

    iput v4, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 739
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatMb:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_5a

    move v4, v3

    goto :goto_40

    :cond_5a
    const v4, 0x7f060ed4

    .line 740
    :goto_40
    invoke-direct {v0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v4

    iput v4, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    if-eqz v1, :cond_5b

    move v4, v10

    goto :goto_41

    :cond_5b
    move v4, v3

    .line 741
    :goto_41
    invoke-direct {v0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v4

    iput v4, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    if-eqz v1, :cond_5c

    const v4, 0x7f061143

    goto :goto_42

    :cond_5c
    const v4, 0x7f061145

    .line 742
    :goto_42
    invoke-direct {v0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v4

    iput v4, v2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    if-eqz v1, :cond_5d

    move v4, v5

    goto :goto_43

    .line 743
    :cond_5d
    iget-boolean v4, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v4, :cond_5e

    iget-boolean v4, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v4, :cond_5e

    const v4, 0x7f060f04

    goto :goto_43

    :cond_5e
    const v4, 0x7f061103

    :goto_43
    invoke-direct {v0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v4

    iput v4, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 745
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatRb:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_5f

    move v4, v3

    goto :goto_44

    :cond_5f
    const v4, 0x7f060ed4

    .line 746
    :goto_44
    invoke-direct {v0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v4

    iput v4, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    if-eqz v1, :cond_60

    goto :goto_45

    :cond_60
    move v10, v3

    .line 747
    :goto_45
    invoke-direct {v0, v10}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    if-eqz v1, :cond_61

    const v3, 0x7f060ece

    goto :goto_46

    :cond_61
    const v3, 0x7f060ecd

    .line 748
    :goto_46
    invoke-direct {v0, v3}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    if-eqz v1, :cond_62

    goto :goto_47

    .line 749
    :cond_62
    iget-boolean v1, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_63

    iget-boolean v1, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v1, :cond_63

    const v5, 0x7f060f04

    goto :goto_47

    :cond_63
    const v5, 0x7f061103

    :goto_47
    invoke-direct {v0, v5}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 750
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->getRoot()Landroid/widget/RelativeLayout;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/RelativeLayout;->requestLayout()V

    return-void
.end method

.method private updateEP40UI()V
    .locals 15

    .line 754
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->car1:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 755
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    const v2, 0x7f061124

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    const v1, 0x7f061019

    :goto_0
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 756
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_1

    const v1, 0x7f061000

    goto :goto_1

    :cond_1
    const v1, 0x7f061071

    :goto_1
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 757
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_2

    const v1, 0x7f06113c

    goto :goto_2

    :cond_2
    const v1, 0x7f060ed1

    :goto_2
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 760
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureLf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 761
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_3

    const v1, 0x7f061128

    goto :goto_3

    :cond_3
    const v1, 0x7f06107c

    :goto_3
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 762
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    const v3, 0x7f0610ec

    if-eqz v1, :cond_4

    move v1, v2

    goto :goto_4

    :cond_4
    move v1, v3

    :goto_4
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 764
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempLf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 765
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    const v4, 0x7f061126

    if-eqz v1, :cond_5

    const v1, 0x7f06113b

    goto :goto_5

    :cond_5
    move v1, v4

    :goto_5
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 766
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_6

    move v1, v2

    goto :goto_6

    :cond_6
    move v1, v3

    :goto_6
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 768
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tireAbnormalLf:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 769
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_7

    const v1, 0x7f061130

    goto :goto_7

    :cond_7
    const v1, 0x7f0610b5

    :goto_7
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 770
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    const v5, 0x7f060ecb

    const v6, 0x7f06114a

    if-eqz v1, :cond_8

    move v1, v5

    goto :goto_8

    :cond_8
    move v1, v6

    :goto_8
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    const v1, 0x7f061137

    .line 771
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v7

    iput v7, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 772
    iget-boolean v7, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    const v8, 0x7f060f0b

    const v9, 0x7f060f21

    if-eqz v7, :cond_9

    move v7, v8

    goto :goto_9

    :cond_9
    move v7, v9

    :goto_9
    invoke-direct {p0, v7}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v7

    iput v7, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 775
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureRf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 776
    iget-boolean v7, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v7, :cond_a

    move v7, v4

    goto :goto_a

    :cond_a
    const v7, 0x7f06107c

    :goto_a
    invoke-direct {p0, v7}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v7

    iput v7, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 777
    iget-boolean v7, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    const v10, 0x7f060efb

    const v11, 0x7f060f02

    if-eqz v7, :cond_b

    move v7, v10

    goto :goto_b

    :cond_b
    move v7, v11

    :goto_b
    invoke-direct {p0, v7}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v7

    iput v7, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 779
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempRf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 780
    iget-boolean v7, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v7, :cond_c

    const v7, 0x7f06113b

    goto :goto_c

    :cond_c
    move v7, v4

    :goto_c
    invoke-direct {p0, v7}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v7

    iput v7, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 781
    iget-boolean v7, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v7, :cond_d

    move v7, v10

    goto :goto_d

    :cond_d
    move v7, v11

    :goto_d
    invoke-direct {p0, v7}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v7

    iput v7, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 783
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tireAbnormalRf:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 784
    iget-boolean v7, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v7, :cond_e

    const v7, 0x7f061130

    goto :goto_e

    :cond_e
    const v7, 0x7f0610b5

    :goto_e
    invoke-direct {p0, v7}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v7

    iput v7, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 785
    iget-boolean v7, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v7, :cond_f

    move v7, v5

    goto :goto_f

    :cond_f
    move v7, v6

    :goto_f
    invoke-direct {p0, v7}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v7

    iput v7, v0, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    .line 786
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v7

    iput v7, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 787
    iget-boolean v7, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v7, :cond_10

    move v7, v8

    goto :goto_10

    :cond_10
    move v7, v9

    :goto_10
    invoke-direct {p0, v7}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v7

    iput v7, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 790
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureLb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 791
    iget-boolean v7, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v7, :cond_11

    move v7, v2

    goto :goto_11

    :cond_11
    move v7, v3

    :goto_11
    invoke-direct {p0, v7}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v7

    iput v7, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 792
    iget-boolean v7, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    const v12, 0x7f060ed3

    if-eqz v7, :cond_12

    const v7, 0x7f060eda

    goto :goto_12

    :cond_12
    move v7, v12

    :goto_12
    invoke-direct {p0, v7}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v7

    iput v7, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 794
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempLb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 795
    iget-boolean v7, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v7, :cond_13

    goto :goto_13

    :cond_13
    move v2, v3

    :goto_13
    invoke-direct {p0, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v2

    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 796
    iget-boolean v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    const v3, 0x7f060eec

    const v7, 0x7f060ee5

    if-eqz v2, :cond_14

    move v2, v3

    goto :goto_14

    :cond_14
    move v2, v7

    :goto_14
    invoke-direct {p0, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v2

    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 798
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tireAbnormalLb:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 799
    iget-boolean v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    const v13, 0x7f060ee1

    const v14, 0x7f060ed9

    if-eqz v2, :cond_15

    move v2, v13

    goto :goto_15

    :cond_15
    move v2, v14

    :goto_15
    invoke-direct {p0, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v2

    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 800
    iget-boolean v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v2, :cond_16

    move v2, v5

    goto :goto_16

    :cond_16
    move v2, v6

    :goto_16
    invoke-direct {p0, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v2

    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 801
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v2

    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 802
    iget-boolean v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v2, :cond_17

    move v2, v8

    goto :goto_17

    :cond_17
    move v2, v9

    :goto_17
    invoke-direct {p0, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v2

    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 806
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureRb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 807
    iget-boolean v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v2, :cond_18

    const v2, 0x7f060eda

    goto :goto_18

    :cond_18
    move v2, v12

    :goto_18
    invoke-direct {p0, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v2

    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 808
    iget-boolean v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v2, :cond_19

    move v2, v10

    goto :goto_19

    :cond_19
    move v2, v11

    :goto_19
    invoke-direct {p0, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v2

    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 810
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempRb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 811
    iget-boolean v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v2, :cond_1a

    move v2, v3

    goto :goto_1a

    :cond_1a
    move v2, v7

    :goto_1a
    invoke-direct {p0, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v2

    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 812
    iget-boolean v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v2, :cond_1b

    goto :goto_1b

    :cond_1b
    move v10, v11

    :goto_1b
    invoke-direct {p0, v10}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v2

    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 814
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tireAbnormalRb:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 815
    iget-boolean v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v2, :cond_1c

    move v2, v13

    goto :goto_1c

    :cond_1c
    move v2, v14

    :goto_1c
    invoke-direct {p0, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v2

    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 816
    iget-boolean v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v2, :cond_1d

    move v2, v5

    goto :goto_1d

    :cond_1d
    move v2, v6

    :goto_1d
    invoke-direct {p0, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v2

    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    .line 817
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 818
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_1e

    move v1, v8

    goto :goto_1e

    :cond_1e
    move v1, v9

    :goto_1e
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 822
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->frontCover:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 823
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_1f

    const v1, 0x7f060fbe

    goto :goto_1f

    :cond_1f
    const v1, 0x7f061019

    :goto_1f
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 824
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    const v2, 0x7f060f4e

    if-eqz v1, :cond_20

    move v1, v2

    goto :goto_20

    :cond_20
    const v1, 0x7f060f85

    :goto_20
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 825
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_21

    goto :goto_21

    :cond_21
    const v4, 0x7f06102f

    :goto_21
    invoke-direct {p0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 827
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->backCover:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 828
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_22

    const v1, 0x7f060f90

    goto :goto_22

    :cond_22
    const v1, 0x7f060fea

    :goto_22
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 829
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_23

    move v1, v8

    goto :goto_23

    :cond_23
    const v1, 0x7f060f43

    :goto_23
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 830
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_24

    goto :goto_24

    :cond_24
    move v3, v7

    :goto_24
    invoke-direct {p0, v3}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 833
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->doorOpenLf:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 834
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    const v3, 0x7f060f16

    if-eqz v1, :cond_25

    move v1, v3

    goto :goto_25

    :cond_25
    move v1, v2

    :goto_25
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 835
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_26

    move v1, v9

    goto :goto_26

    :cond_26
    const v1, 0x7f060f59

    :goto_26
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 836
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    const v4, 0x7f061138

    const v7, 0x7f061141

    if-eqz v1, :cond_27

    move v1, v7

    goto :goto_27

    :cond_27
    move v1, v4

    :goto_27
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 837
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_28

    move v1, v7

    goto :goto_28

    :cond_28
    const v1, 0x7f06112e

    :goto_28
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 839
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->doorOpenLb:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 840
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_29

    move v1, v3

    goto :goto_29

    :cond_29
    move v1, v2

    :goto_29
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 841
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_2a

    move v1, v3

    goto :goto_2a

    :cond_2a
    const v1, 0x7f060f43

    :goto_2a
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 842
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_2b

    move v1, v7

    goto :goto_2b

    :cond_2b
    move v1, v4

    :goto_2b
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 843
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    const v10, 0x7f060ecf

    if-eqz v1, :cond_2c

    move v1, v10

    goto :goto_2c

    :cond_2c
    const v1, 0x7f061146

    :goto_2c
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 845
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->doorOpenRf:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 846
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_2d

    move v1, v3

    goto :goto_2d

    :cond_2d
    move v1, v2

    :goto_2d
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 847
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_2e

    move v1, v9

    goto :goto_2e

    :cond_2e
    const v1, 0x7f060f59

    :goto_2e
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 848
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_2f

    move v1, v7

    goto :goto_2f

    :cond_2f
    move v1, v4

    :goto_2f
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    .line 849
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_30

    move v1, v7

    goto :goto_30

    :cond_30
    const v1, 0x7f06112e

    :goto_30
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 851
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->doorOpenRb:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 852
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_31

    move v2, v3

    :cond_31
    invoke-direct {p0, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 853
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_32

    goto :goto_31

    :cond_32
    const v3, 0x7f060f59

    :goto_31
    invoke-direct {p0, v3}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 854
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_33

    move v4, v7

    :cond_33
    invoke-direct {p0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    .line 855
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_34

    move v1, v10

    goto :goto_32

    :cond_34
    const v1, 0x7f061146

    :goto_32
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 858
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatLf:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 859
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    const v2, 0x7f060f38

    if-eqz v1, :cond_35

    move v1, v8

    goto :goto_33

    :cond_35
    move v1, v2

    :goto_33
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 860
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_36

    move v1, v2

    goto :goto_34

    :cond_36
    const v1, 0x7f060f6f

    :goto_34
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 861
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_37

    move v5, v10

    :cond_37
    invoke-direct {p0, v5}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 862
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_38

    const v1, 0x7f06113f

    goto :goto_35

    :cond_38
    const v1, 0x7f06112a

    :goto_35
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 864
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatRf:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 865
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_39

    goto :goto_36

    :cond_39
    move v8, v2

    :goto_36
    invoke-direct {p0, v8}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 866
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_3a

    goto :goto_37

    :cond_3a
    const v2, 0x7f060f6f

    :goto_37
    invoke-direct {p0, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 867
    invoke-direct {p0, v13}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 868
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_3b

    const v1, 0x7f06113f

    goto :goto_38

    :cond_3b
    const v1, 0x7f06112a

    :goto_38
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 870
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatLb:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 871
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    const v2, 0x7f060ef5

    if-eqz v1, :cond_3c

    const v1, 0x7f060ed4

    goto :goto_39

    :cond_3c
    move v1, v2

    :goto_39
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 872
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_3d

    move v1, v2

    goto :goto_3a

    :cond_3d
    move v1, v9

    :goto_3a
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 873
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_3e

    goto :goto_3b

    :cond_3e
    const v10, 0x7f060eca

    :goto_3b
    invoke-direct {p0, v10}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 874
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_3f

    move v1, v12

    goto :goto_3c

    :cond_3f
    move v1, v6

    :goto_3c
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 876
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatMb:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 877
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_40

    const v1, 0x7f060ed4

    goto :goto_3d

    :cond_40
    move v1, v2

    :goto_3d
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 878
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_41

    move v1, v2

    goto :goto_3e

    :cond_41
    move v1, v9

    :goto_3e
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 879
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_42

    const v14, 0x7f060edb

    :cond_42
    invoke-direct {p0, v14}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 880
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_43

    move v1, v12

    goto :goto_3f

    :cond_43
    move v1, v6

    :goto_3f
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 882
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatRb:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 883
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_44

    const v1, 0x7f060ed4

    goto :goto_40

    :cond_44
    move v1, v2

    :goto_40
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 884
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_45

    move v9, v2

    :cond_45
    invoke-direct {p0, v9}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 885
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_46

    const v1, 0x7f060ee7

    goto :goto_41

    :cond_46
    const v1, 0x7f060ee8

    :goto_41
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 886
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_47

    move v6, v12

    :cond_47
    invoke-direct {p0, v6}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    return-void
.end method

.method private updateEp32Res(Z)V
    .locals 2

    .line 903
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateEp32Res showBigSize = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RightFaultView"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 904
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->car1:Landroid/widget/ImageView;

    if-eqz p1, :cond_0

    const v1, 0x7f070426

    goto :goto_0

    :cond_0
    const v1, 0x7f070427

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 905
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tireAbnormalLf:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->setTireAbnormalState(Landroid/widget/ImageView;Z)V

    .line 906
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tireAbnormalRf:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->setTireAbnormalState(Landroid/widget/ImageView;Z)V

    .line 907
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tireAbnormalLb:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->setTireAbnormalState(Landroid/widget/ImageView;Z)V

    .line 908
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tireAbnormalRb:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->setTireAbnormalState(Landroid/widget/ImageView;Z)V

    .line 909
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->frontCover:Landroid/widget/ImageView;

    if-eqz p1, :cond_1

    const v1, 0x7f07042c

    goto :goto_1

    :cond_1
    const v1, 0x7f07042d

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 910
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->backCover:Landroid/widget/ImageView;

    if-eqz p1, :cond_2

    const v1, 0x7f070422

    goto :goto_2

    :cond_2
    const v1, 0x7f070423

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 911
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->doorOpenLf:Landroid/widget/ImageView;

    if-eqz p1, :cond_3

    const v1, 0x7f070434

    goto :goto_3

    :cond_3
    const v1, 0x7f070435

    :goto_3
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 912
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->doorOpenRf:Landroid/widget/ImageView;

    if-eqz p1, :cond_4

    const v1, 0x7f07043c

    goto :goto_4

    :cond_4
    const v1, 0x7f07043d

    :goto_4
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 913
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->doorOpenLb:Landroid/widget/ImageView;

    if-eqz p1, :cond_5

    const v1, 0x7f070430

    goto :goto_5

    :cond_5
    const v1, 0x7f070431

    :goto_5
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 914
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->doorOpenRb:Landroid/widget/ImageView;

    if-eqz p1, :cond_6

    const p1, 0x7f070438

    goto :goto_6

    :cond_6
    const p1, 0x7f070439

    :goto_6
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method private updateEp40Res()V
    .locals 2

    .line 890
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->car1:Landroid/widget/ImageView;

    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_0

    const v1, 0x7f070424

    goto :goto_0

    :cond_0
    const v1, 0x7f070425

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 891
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->frontCover:Landroid/widget/ImageView;

    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_1

    const v1, 0x7f07042a

    goto :goto_1

    :cond_1
    const v1, 0x7f07042b

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 892
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->doorOpenLf:Landroid/widget/ImageView;

    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_2

    const v1, 0x7f070432

    goto :goto_2

    :cond_2
    const v1, 0x7f070433

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 893
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->doorOpenLb:Landroid/widget/ImageView;

    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_3

    const v1, 0x7f07042e

    goto :goto_3

    :cond_3
    const v1, 0x7f07042f

    :goto_3
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 894
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->doorOpenRf:Landroid/widget/ImageView;

    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_4

    const v1, 0x7f07043a

    goto :goto_4

    :cond_4
    const v1, 0x7f07043b

    :goto_4
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 895
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->doorOpenRb:Landroid/widget/ImageView;

    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_5

    const v1, 0x7f070436

    goto :goto_5

    :cond_5
    const v1, 0x7f070437

    :goto_5
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 896
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tireAbnormalRf:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->setTireAbnormalState(Landroid/widget/ImageView;Z)V

    .line 897
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tireAbnormalLb:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->setTireAbnormalState(Landroid/widget/ImageView;Z)V

    .line 898
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tireAbnormalRb:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->setTireAbnormalState(Landroid/widget/ImageView;Z)V

    .line 899
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tireAbnormalLf:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->setTireAbnormalState(Landroid/widget/ImageView;Z)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .locals 1

    .line 42
    invoke-super {p0}, Landroid/widget/FrameLayout;->generateDefaultLayoutParams()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .locals 0

    .line 42
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
    .locals 1

    .line 42
    invoke-super {p0}, Landroid/widget/FrameLayout;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    return-object v0
.end method

.method public synthetic lambda$updateCarCoverStatus$1$RightFaultView(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .locals 0

    .line 155
    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->showCover(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    return-void
.end method

.method public synthetic lambda$updateCarDoorStatus$0$RightFaultView(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .locals 0

    .line 149
    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->showDoorStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    return-void
.end method

.method public synthetic lambda$updateCarSeatStatus$3$RightFaultView(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .locals 0

    .line 226
    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->showSeatStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    return-void
.end method

.method public synthetic lambda$updateCarTireStatus$2$RightFaultView(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .locals 0

    .line 162
    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->showTirePressure(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    .line 163
    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->showTireTemp(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    .line 164
    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->showTireWarnPic(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .line 929
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 930
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 931
    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz p1, :cond_0

    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->updateEp32Res(Z)V

    goto :goto_1

    .line 933
    :cond_1
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->updateEp40Res()V

    :goto_1
    return-void
.end method

.method protected onFinishInflate()V
    .locals 5

    .line 114
    invoke-super {p0}, Landroid/widget/FrameLayout;->onFinishInflate()V

    .line 115
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 116
    :cond_0
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "muitiWindowSrSize"

    .line 117
    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    new-instance v3, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$3;

    new-instance v4, Landroid/os/Handler;

    invoke-direct {v4}, Landroid/os/Handler;-><init>()V

    invoke-direct {v3, p0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$3;-><init>(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;Landroid/os/Handler;)V

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v4, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 130
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {v0, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 131
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "init multiWindowSrSize="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", tName="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "RightFaultView"

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 132
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_1

    const-string v1, "0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    move v4, v2

    :cond_2
    iput-boolean v4, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    .line 134
    invoke-direct {p0, v2, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->updateEP32UI(ZZ)V

    return-void
.end method

.method public setListener(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$CardSizeChangeListener;)V
    .locals 0

    .line 109
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->listener:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$CardSizeChangeListener;

    return-void
.end method

.method public showCover(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .locals 4

    .line 251
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->frontCover:Landroid/widget/ImageView;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isFrontCoverOpen()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x4

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 252
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->backCover:Landroid/widget/ImageView;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isBackCoverOpen()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method public showDoorStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .locals 5

    .line 233
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "showDoorStatus---"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RightFaultView"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 235
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->doorOpenLf:Landroid/widget/ImageView;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFDoorOpen()Z

    move-result v2

    const/4 v3, 0x4

    const/4 v4, 0x0

    if-eqz v2, :cond_0

    move v2, v4

    goto :goto_0

    :cond_0
    move v2, v3

    :goto_0
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 236
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->doorOpenRf:Landroid/widget/ImageView;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFDoorOpen()Z

    move-result v2

    if-eqz v2, :cond_1

    move v2, v4

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 237
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->doorOpenLb:Landroid/widget/ImageView;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBDoorOpen()Z

    move-result v2

    if-eqz v2, :cond_2

    move v2, v4

    goto :goto_2

    :cond_2
    move v2, v3

    :goto_2
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 238
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->doorOpenRb:Landroid/widget/ImageView;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBDoorOpen()Z

    move-result p1

    if-eqz p1, :cond_3

    move v3, v4

    :cond_3
    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 239
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 240
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "showDoorStatus isBigCard = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " ,isTbtShow = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 241
    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz p1, :cond_4

    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-nez p1, :cond_4

    const/4 v4, 0x1

    :cond_4
    invoke-direct {p0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->updateEp32Res(Z)V

    goto :goto_3

    .line 243
    :cond_5
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->updateEp40Res()V

    :goto_3
    return-void
.end method

.method public declared-synchronized showSeatStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .locals 10

    monitor-enter p0

    .line 261
    :try_start_0
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLFSeated()I

    move-result v0

    .line 263
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRFSeated()I

    move-result v1

    .line 265
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLBSeated()I

    move-result v2

    .line 267
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getMBSeated()I

    move-result v3

    .line 269
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRBSeated()I

    move-result v4

    const-string v5, "RightFaultView"

    .line 270
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "showSeatStatus-lfSeated:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " rfSeated:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " lbSeated:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " mbSeated:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " rbSeated:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 272
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->seatFlicker(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    const/4 v5, 0x0

    const/4 v6, 0x4

    const/4 v7, 0x1

    const/4 v8, 0x2

    if-eq v0, v8, :cond_1

    .line 275
    iget-object v9, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v9, v9, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatLf:Landroid/widget/ImageView;

    if-ne v0, v7, :cond_0

    move v0, v5

    goto :goto_0

    :cond_0
    move v0, v6

    :goto_0
    invoke-virtual {v9, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_1
    if-eq v1, v8, :cond_3

    .line 278
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatRf:Landroid/widget/ImageView;

    if-ne v1, v7, :cond_2

    move v1, v5

    goto :goto_1

    :cond_2
    move v1, v6

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_3
    if-eq v2, v8, :cond_5

    .line 281
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatLb:Landroid/widget/ImageView;

    if-ne v2, v7, :cond_4

    move v1, v5

    goto :goto_2

    :cond_4
    move v1, v6

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_5
    if-eq v3, v8, :cond_7

    .line 284
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatMb:Landroid/widget/ImageView;

    if-ne v3, v7, :cond_6

    move v1, v5

    goto :goto_3

    :cond_6
    move v1, v6

    :goto_3
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_7
    if-eq v4, v8, :cond_9

    .line 287
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatRb:Landroid/widget/ImageView;

    if-ne v4, v7, :cond_8

    goto :goto_4

    :cond_8
    move v5, v6

    :goto_4
    invoke-virtual {v0, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 290
    :cond_9
    invoke-static {}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->getInstance()Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->updateSeatBeltInfo(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 291
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public showTirePressure(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .locals 16

    move-object/from16 v0, p0

    .line 352
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getlFPressure()F

    move-result v1

    .line 353
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getrFPressure()F

    move-result v2

    .line 354
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getlBPressure()F

    move-result v3

    .line 355
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getrBPressure()F

    move-result v4

    .line 358
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTirePressureAbnormal()Z

    move-result v5

    const/4 v7, 0x0

    if-nez v5, :cond_1

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTireLowBattery()Z

    move-result v5

    if-nez v5, :cond_1

    .line 359
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTireLeak()Z

    move-result v5

    if-nez v5, :cond_1

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFSensor()Z

    move-result v5

    if-nez v5, :cond_1

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLfInvalid()Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_0

    :cond_0
    move v5, v7

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v5, 0x1

    .line 361
    :goto_1
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v8

    if-eqz v8, :cond_4

    if-nez v5, :cond_3

    .line 362
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLfNotLearn()Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_2

    :cond_2
    move v5, v7

    goto :goto_3

    :cond_3
    :goto_2
    const/4 v5, 0x1

    .line 366
    :cond_4
    :goto_3
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLfTPMSTimeOut()Z

    move-result v8

    .line 367
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "isLfTPMSTimeOut:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v10, "RightFaultView"

    invoke-static {v10, v9}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/high16 v9, 0x42c80000    # 100.0f

    const-string v11, "-.-"

    const/high16 v12, 0x41200000    # 10.0f

    if-eqz v8, :cond_5

    .line 370
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureLf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setVisibility(I)V

    move-object v1, v11

    goto :goto_5

    :cond_5
    div-float v13, v1, v9

    mul-float/2addr v13, v12

    .line 373
    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    int-to-float v13, v13

    div-float/2addr v13, v12

    .line 374
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLfInvalid()Z

    move-result v14

    .line 375
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTireLeak()Z

    move-result v15

    .line 376
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "lFPressure:"

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, "  lfValue:"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " isLfInvalid:"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " isLfLeak:"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v14, :cond_6

    move-object v1, v11

    goto :goto_4

    .line 377
    :cond_6
    invoke-static {v13}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    .line 379
    :goto_4
    invoke-direct/range {p0 .. p1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->pressureLeakFlicker(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    if-nez v15, :cond_7

    .line 381
    iget-object v6, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v6, v6, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureLf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 384
    :cond_7
    :goto_5
    iget-object v6, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v6, v6, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureLf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    sget-object v12, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;->TOP_LEFT:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;

    invoke-virtual {v6, v12, v1, v5, v8}, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;->setTirePressValue(Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;Ljava/lang/String;ZZ)V

    .line 386
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTirePressureAbnormal()Z

    move-result v1

    if-nez v1, :cond_9

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTireLowBattery()Z

    move-result v1

    if-nez v1, :cond_9

    .line 387
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTireLeak()Z

    move-result v1

    if-nez v1, :cond_9

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFSensor()Z

    move-result v1

    if-nez v1, :cond_9

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRfInvalid()Z

    move-result v1

    if-eqz v1, :cond_8

    goto :goto_6

    :cond_8
    move v1, v7

    goto :goto_7

    :cond_9
    :goto_6
    const/4 v1, 0x1

    .line 388
    :goto_7
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v5

    if-eqz v5, :cond_c

    if-nez v1, :cond_b

    .line 389
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRfNotLearn()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_8

    :cond_a
    move v1, v7

    goto :goto_9

    :cond_b
    :goto_8
    const/4 v1, 0x1

    .line 393
    :cond_c
    :goto_9
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRfTPMSTimeOut()Z

    move-result v5

    .line 394
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "isRfTPMSTimeOut:"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v10, v6}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v5, :cond_d

    .line 397
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureRf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setVisibility(I)V

    move-object v2, v11

    goto :goto_b

    :cond_d
    div-float v6, v2, v9

    const/high16 v8, 0x41200000    # 10.0f

    mul-float/2addr v6, v8

    .line 400
    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v6, v8

    .line 401
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRfInvalid()Z

    move-result v8

    .line 402
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTireLeak()Z

    move-result v12

    .line 403
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "rFPressure:"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, "  rfValue:"

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " isRfInvalid:"

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " isRfLeak:"

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v10, v2}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v8, :cond_e

    move-object v2, v11

    goto :goto_a

    .line 404
    :cond_e
    invoke-static {v6}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v2

    .line 406
    :goto_a
    invoke-direct/range {p0 .. p1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->pressureLeakFlicker(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    if-nez v12, :cond_f

    .line 408
    iget-object v6, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v6, v6, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureRf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 411
    :cond_f
    :goto_b
    iget-object v6, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v6, v6, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureRf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    sget-object v8, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;->TOP_RIGHT:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;

    invoke-virtual {v6, v8, v2, v1, v5}, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;->setTirePressValue(Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;Ljava/lang/String;ZZ)V

    .line 413
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTirePressureAbnormal()Z

    move-result v1

    if-nez v1, :cond_11

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTireLowBattery()Z

    move-result v1

    if-nez v1, :cond_11

    .line 414
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTireLeak()Z

    move-result v1

    if-nez v1, :cond_11

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBSensor()Z

    move-result v1

    if-nez v1, :cond_11

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLbInvalid()Z

    move-result v1

    if-eqz v1, :cond_10

    goto :goto_c

    :cond_10
    move v1, v7

    goto :goto_d

    :cond_11
    :goto_c
    const/4 v1, 0x1

    .line 415
    :goto_d
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v2

    if-eqz v2, :cond_14

    if-nez v1, :cond_13

    .line 416
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLbNotLearn()Z

    move-result v1

    if-eqz v1, :cond_12

    goto :goto_e

    :cond_12
    move v1, v7

    goto :goto_f

    :cond_13
    :goto_e
    const/4 v1, 0x1

    .line 419
    :cond_14
    :goto_f
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRfTPMSTimeOut()Z

    move-result v2

    .line 420
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "isLbTPMSTimeOut:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v10, v5}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v2, :cond_15

    .line 423
    iget-object v3, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v3, v3, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureLb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setVisibility(I)V

    move-object v3, v11

    goto :goto_11

    :cond_15
    div-float v5, v3, v9

    const/high16 v6, 0x41200000    # 10.0f

    mul-float/2addr v5, v6

    .line 426
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v6

    .line 427
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLbInvalid()Z

    move-result v6

    .line 428
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTireLeak()Z

    move-result v8

    .line 429
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "lBPressure:"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v3, "  lbValue:"

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v3, "  isLbInvalid:"

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " isLbLeak:"

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v10, v3}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v6, :cond_16

    move-object v3, v11

    goto :goto_10

    .line 430
    :cond_16
    invoke-static {v5}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v3

    .line 432
    :goto_10
    invoke-direct/range {p0 .. p1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->pressureLeakFlicker(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    if-nez v8, :cond_17

    .line 434
    iget-object v5, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v5, v5, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureLb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 437
    :cond_17
    :goto_11
    iget-object v5, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v5, v5, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureLb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    sget-object v6, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;->BOTTOM_LEFT:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;

    invoke-virtual {v5, v6, v3, v1, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;->setTirePressValue(Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;Ljava/lang/String;ZZ)V

    .line 439
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTirePressureAbnormal()Z

    move-result v1

    if-nez v1, :cond_19

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTireLowBattery()Z

    move-result v1

    if-nez v1, :cond_19

    .line 440
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTireLeak()Z

    move-result v1

    if-nez v1, :cond_19

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBSensor()Z

    move-result v1

    if-nez v1, :cond_19

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRbInvalid()Z

    move-result v1

    if-eqz v1, :cond_18

    goto :goto_12

    :cond_18
    move v1, v7

    goto :goto_13

    :cond_19
    :goto_12
    const/4 v1, 0x1

    .line 441
    :goto_13
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v2

    if-eqz v2, :cond_1c

    if-nez v1, :cond_1b

    .line 442
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRbNotLearn()Z

    move-result v1

    if-eqz v1, :cond_1a

    goto :goto_14

    :cond_1a
    move v6, v7

    goto :goto_15

    :cond_1b
    :goto_14
    const/4 v6, 0x1

    :goto_15
    move v1, v6

    .line 445
    :cond_1c
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRfTPMSTimeOut()Z

    move-result v2

    .line 446
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isRbTPMSTimeOut:"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRbTPMSTimeOut()Z

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v10, v3}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 448
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRbTPMSTimeOut()Z

    move-result v3

    if-eqz v3, :cond_1d

    .line 449
    iget-object v3, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v3, v3, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureRb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_17

    :cond_1d
    div-float v3, v4, v9

    const/high16 v5, 0x41200000    # 10.0f

    mul-float/2addr v3, v5

    .line 452
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v5

    .line 453
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRbInvalid()Z

    move-result v5

    .line 454
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTireLeak()Z

    move-result v6

    .line 455
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "rBPressure:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v4, "  rbValue:"

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v4, " isRbInvalid:"

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " isRbLeak:"

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v10, v4}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v5, :cond_1e

    goto :goto_16

    .line 456
    :cond_1e
    invoke-static {v3}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v3

    move-object v11, v3

    .line 458
    :goto_16
    invoke-direct/range {p0 .. p1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->pressureLeakFlicker(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    if-nez v6, :cond_1f

    .line 460
    iget-object v3, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v3, v3, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureRb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 463
    :cond_1f
    :goto_17
    iget-object v3, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v3, v3, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureRb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    sget-object v4, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;->BOTTOM_RIGHT:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;

    invoke-virtual {v3, v4, v11, v1, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;->setTirePressValue(Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;Ljava/lang/String;ZZ)V

    return-void
.end method

.method public showTireTemp(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .locals 12

    .line 295
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getlFTemp()I

    move-result v0

    .line 296
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getrFTemp()I

    move-result v1

    .line 297
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getlBTemp()I

    move-result v2

    .line 298
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getrBTemp()I

    move-result v3

    .line 301
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLfTPMSTimeOut()Z

    move-result v4

    const/16 v5, 0x8

    const/4 v6, 0x1

    const-string v7, "--"

    const/4 v8, 0x0

    if-eqz v4, :cond_0

    .line 304
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempLf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setVisibility(I)V

    move-object v0, v7

    move v9, v8

    goto :goto_3

    .line 307
    :cond_0
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTireTempAbnormal()Z

    move-result v9

    if-nez v9, :cond_2

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTempInvalid()Z

    move-result v9

    if-eqz v9, :cond_1

    goto :goto_0

    :cond_1
    move v9, v8

    goto :goto_1

    :cond_2
    :goto_0
    move v9, v6

    .line 308
    :goto_1
    iget-object v10, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v10, v10, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempLf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    if-eqz v9, :cond_3

    move v11, v8

    goto :goto_2

    :cond_3
    move v11, v5

    :goto_2
    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 309
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 311
    :goto_3
    iget-object v10, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v10, v10, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempLf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    sget-object v11, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;->TOP_LEFT:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;

    invoke-virtual {v10, v11, v0, v9, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;->setTireTempValue(Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;Ljava/lang/String;ZZ)V

    .line 315
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRfTPMSTimeOut()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 317
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempRf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setVisibility(I)V

    move-object v1, v7

    move v4, v8

    goto :goto_7

    .line 320
    :cond_4
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTireTempAbnormal()Z

    move-result v4

    if-nez v4, :cond_6

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTempInvalid()Z

    move-result v4

    if-eqz v4, :cond_5

    goto :goto_4

    :cond_5
    move v4, v8

    goto :goto_5

    :cond_6
    :goto_4
    move v4, v6

    .line 321
    :goto_5
    iget-object v9, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v9, v9, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempRf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    if-eqz v4, :cond_7

    move v10, v8

    goto :goto_6

    :cond_7
    move v10, v5

    :goto_6
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 322
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    .line 324
    :goto_7
    iget-object v9, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v9, v9, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempRf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    sget-object v10, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;->TOP_RIGHT:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;

    invoke-virtual {v9, v10, v1, v4, v0}, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;->setTireTempValue(Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;Ljava/lang/String;ZZ)V

    .line 327
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLbTPMSTimeOut()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 329
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempLb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setVisibility(I)V

    move-object v2, v7

    move v1, v8

    goto :goto_b

    .line 332
    :cond_8
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTireTempAbnormal()Z

    move-result v1

    if-nez v1, :cond_a

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTempInvalid()Z

    move-result v1

    if-eqz v1, :cond_9

    goto :goto_8

    :cond_9
    move v1, v8

    goto :goto_9

    :cond_a
    :goto_8
    move v1, v6

    .line 333
    :goto_9
    iget-object v4, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v4, v4, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempLb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    if-eqz v1, :cond_b

    move v9, v8

    goto :goto_a

    :cond_b
    move v9, v5

    :goto_a
    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 334
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    .line 336
    :goto_b
    iget-object v4, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v4, v4, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempLb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    sget-object v9, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;->BOTTOM_LEFT:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;

    invoke-virtual {v4, v9, v2, v1, v0}, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;->setTireTempValue(Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;Ljava/lang/String;ZZ)V

    .line 339
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRbTPMSTimeOut()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 341
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempRb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {p1, v8}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_d

    .line 344
    :cond_c
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTireTempAbnormal()Z

    move-result v1

    if-nez v1, :cond_e

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTempInvalid()Z

    move-result p1

    if-eqz p1, :cond_d

    goto :goto_c

    :cond_d
    move v6, v8

    .line 345
    :cond_e
    :goto_c
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempRb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    if-eqz v6, :cond_f

    move v5, v8

    :cond_f
    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 346
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    move v8, v6

    .line 348
    :goto_d
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempRb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    sget-object v1, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;->BOTTOM_RIGHT:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;

    invoke-virtual {p1, v1, v7, v8, v0}, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;->setTireTempValue(Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;Ljava/lang/String;ZZ)V

    return-void
.end method

.method public showTireWarnPic(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .locals 4

    .line 172
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTirePressureAbnormal()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTireTempAbnormal()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTireLowBattery()Z

    move-result v0

    if-nez v0, :cond_1

    .line 173
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTireLeak()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFSensor()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLfInvalid()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTempInvalid()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v2

    .line 174
    :goto_1
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v3

    if-eqz v3, :cond_4

    if-nez v0, :cond_3

    .line 175
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLfNotLearn()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_2

    :cond_2
    move v0, v1

    goto :goto_3

    :cond_3
    :goto_2
    move v0, v2

    .line 177
    :cond_4
    :goto_3
    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v3, v3, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tireAbnormalLf:Landroid/widget/ImageView;

    invoke-direct {p0, v3, v0}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->setTireAbnormalState(Landroid/widget/ImageView;Z)V

    .line 179
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTirePressureAbnormal()Z

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTireTempAbnormal()Z

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTireLowBattery()Z

    move-result v0

    if-nez v0, :cond_6

    .line 180
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTireLeak()Z

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFSensor()Z

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRfInvalid()Z

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTempInvalid()Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_4

    :cond_5
    move v0, v1

    goto :goto_5

    :cond_6
    :goto_4
    move v0, v2

    .line 181
    :goto_5
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v3

    if-eqz v3, :cond_9

    if-nez v0, :cond_8

    .line 182
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRfNotLearn()Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_6

    :cond_7
    move v0, v1

    goto :goto_7

    :cond_8
    :goto_6
    move v0, v2

    .line 184
    :cond_9
    :goto_7
    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v3, v3, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tireAbnormalRf:Landroid/widget/ImageView;

    invoke-direct {p0, v3, v0}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->setTireAbnormalState(Landroid/widget/ImageView;Z)V

    .line 186
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTirePressureAbnormal()Z

    move-result v0

    if-nez v0, :cond_b

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTireTempAbnormal()Z

    move-result v0

    if-nez v0, :cond_b

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTireLowBattery()Z

    move-result v0

    if-nez v0, :cond_b

    .line 187
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTireLeak()Z

    move-result v0

    if-nez v0, :cond_b

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBSensor()Z

    move-result v0

    if-nez v0, :cond_b

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLbInvalid()Z

    move-result v0

    if-nez v0, :cond_b

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTempInvalid()Z

    move-result v0

    if-eqz v0, :cond_a

    goto :goto_8

    :cond_a
    move v0, v1

    goto :goto_9

    :cond_b
    :goto_8
    move v0, v2

    .line 188
    :goto_9
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v3

    if-eqz v3, :cond_e

    if-nez v0, :cond_d

    .line 189
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLbNotLearn()Z

    move-result v0

    if-eqz v0, :cond_c

    goto :goto_a

    :cond_c
    move v0, v1

    goto :goto_b

    :cond_d
    :goto_a
    move v0, v2

    .line 191
    :cond_e
    :goto_b
    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v3, v3, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tireAbnormalLb:Landroid/widget/ImageView;

    invoke-direct {p0, v3, v0}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->setTireAbnormalState(Landroid/widget/ImageView;Z)V

    .line 193
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTirePressureAbnormal()Z

    move-result v0

    if-nez v0, :cond_10

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTireTempAbnormal()Z

    move-result v0

    if-nez v0, :cond_10

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTireLowBattery()Z

    move-result v0

    if-nez v0, :cond_10

    .line 194
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTireLeak()Z

    move-result v0

    if-nez v0, :cond_10

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBSensor()Z

    move-result v0

    if-nez v0, :cond_10

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRbInvalid()Z

    move-result v0

    if-nez v0, :cond_10

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTempInvalid()Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_c

    :cond_f
    move v0, v1

    goto :goto_d

    :cond_10
    :goto_c
    move v0, v2

    .line 195
    :goto_d
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v3

    if-eqz v3, :cond_13

    if-nez v0, :cond_11

    .line 196
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRbNotLearn()Z

    move-result p1

    if-eqz p1, :cond_12

    :cond_11
    move v1, v2

    :cond_12
    move v0, v1

    .line 198
    :cond_13
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tireAbnormalRb:Landroid/widget/ImageView;

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->setTireAbnormalState(Landroid/widget/ImageView;Z)V

    return-void
.end method

.method public updateCarCoverStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .locals 2

    .line 154
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateCarCoverStatus----"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RightFaultView"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 155
    new-instance v0, Lcom/hozonauto/multiwindow/map/nav/fault/-$$Lambda$RightFaultView$fmwsVwOt4n-XhIUAeNC3pB6Y-1E;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/-$$Lambda$RightFaultView$fmwsVwOt4n-XhIUAeNC3pB6Y-1E;-><init>(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public updateCarDoorStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .locals 2

    .line 148
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateCarDoorStatus----"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RightFaultView"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 149
    new-instance v0, Lcom/hozonauto/multiwindow/map/nav/fault/-$$Lambda$RightFaultView$ROduQiHcfHR7bIMZSUsjFBV7FCs;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/-$$Lambda$RightFaultView$ROduQiHcfHR7bIMZSUsjFBV7FCs;-><init>(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public updateCarSeatStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .locals 2

    .line 225
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateCarSeatStatus----"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RightFaultView"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 226
    new-instance v0, Lcom/hozonauto/multiwindow/map/nav/fault/-$$Lambda$RightFaultView$5GOISS04Tfkyjcx2UMnMWMTJpIM;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/-$$Lambda$RightFaultView$5GOISS04Tfkyjcx2UMnMWMTJpIM;-><init>(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public updateCarStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .locals 2

    .line 139
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateCarStatus---"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RightFaultView"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 140
    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->updateCarTireStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    .line 141
    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->updateCarCoverStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    .line 142
    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->updateCarDoorStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    .line 143
    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->updateCarSeatStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    return-void
.end method

.method public updateCarTireStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .locals 2

    .line 160
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateCarTireStatus----"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RightFaultView"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    new-instance v0, Lcom/hozonauto/multiwindow/map/nav/fault/-$$Lambda$RightFaultView$BklbhNrpUEgey6xbfUAmpltmHlM;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/-$$Lambda$RightFaultView$BklbhNrpUEgey6xbfUAmpltmHlM;-><init>(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public updateUI(Z)V
    .locals 2

    .line 593
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateUI-mTbtShow:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " isTbtShow:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " isBigCard:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RightFaultView"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 594
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp36()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 595
    :cond_0
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    .line 596
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp41()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 597
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->updateEP40UI()V

    goto :goto_0

    .line 598
    :cond_1
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x1

    .line 599
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->updateEP32UI(ZZ)V

    :cond_2
    :goto_0
    return-void
.end method
