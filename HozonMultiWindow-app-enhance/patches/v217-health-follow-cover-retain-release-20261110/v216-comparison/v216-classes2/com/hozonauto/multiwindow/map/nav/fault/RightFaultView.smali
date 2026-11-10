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
    .registers 3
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
    .registers 4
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
    .registers 4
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
    .registers 1

    .line 42
    iget-object p0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    return-object p0
.end method

.method static synthetic access$100(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$CardSizeChangeListener;
    .registers 1

    .line 42
    iget-object p0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->listener:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$CardSizeChangeListener;

    return-object p0
.end method

.method static synthetic access$200(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;ZZ)V
    .registers 3

    .line 42
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->updateEP32UI(ZZ)V

    return-void
.end method

.method static synthetic access$300(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)I
    .registers 1

    .line 42
    iget p0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->flag:I

    return p0
.end method

.method static synthetic access$302(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;I)I
    .registers 2

    .line 42
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->flag:I

    return p1
.end method

.method static synthetic access$400(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)Lcom/hozonauto/commonbase/utils/WeakHandler;
    .registers 1

    .line 42
    iget-object p0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->handler:Lcom/hozonauto/commonbase/utils/WeakHandler;

    return-object p0
.end method

.method static synthetic access$500(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)I
    .registers 1

    .line 42
    iget p0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->leakFlag:I

    return p0
.end method

.method static synthetic access$502(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;I)I
    .registers 2

    .line 42
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->leakFlag:I

    return p1
.end method

.method private getDimenSize(I)I
    .registers 3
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
    .registers 3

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

    if-nez v0, :cond_26

    .line 83
    invoke-static {}, Lcom/hozonauto/commonbase/utils/FontScaleManager;->getInstance()Lcom/hozonauto/commonbase/utils/FontScaleManager;

    move-result-object v0

    new-instance v1, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$1;

    invoke-direct {v1, p0}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$1;-><init>(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)V

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/utils/FontScaleManager;->addFontScaleChangedListener(Lcom/hozonauto/commonbase/utils/FontScaleManager$FontScaleChangedListener;)V

    .line 98
    :cond_26
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->rearSeatbeltLayout:Landroid/view/View;

    new-instance v1, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$2;

    invoke-direct {v1, p0}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$2;-><init>(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private pressureLeakFlicker(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 10

    .line 564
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

    .line 565
    :goto_1d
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

    if-eqz v0, :cond_59

    .line 567
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->leakTimer:Ljava/util/Timer;

    if-nez v0, :cond_6f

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

    goto :goto_6f

    .line 583
    :cond_59
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->leakTimer:Ljava/util/Timer;

    if-eqz p1, :cond_68

    .line 584
    invoke-virtual {p1}, Ljava/util/Timer;->cancel()V

    .line 585
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->leakTimer:Ljava/util/Timer;

    invoke-virtual {p1}, Ljava/util/Timer;->purge()I

    const/4 p1, 0x0

    .line 586
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->leakTimer:Ljava/util/Timer;

    .line 588
    :cond_68
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->handler:Lcom/hozonauto/commonbase/utils/WeakHandler;

    const/16 v0, 0x3e6

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/utils/WeakHandler;->removeMessages(I)V

    :cond_6f
    :goto_6f
    return-void
.end method

.method private seatFlicker(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 10

    .line 531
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

    .line 532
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

    .line 533
    :goto_24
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

    if-eqz v0, :cond_60

    .line 535
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->seatTimer:Ljava/util/Timer;

    if-nez v0, :cond_76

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

    goto :goto_76

    .line 551
    :cond_60
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->seatTimer:Ljava/util/Timer;

    if-eqz p1, :cond_6f

    .line 552
    invoke-virtual {p1}, Ljava/util/Timer;->cancel()V

    .line 553
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->seatTimer:Ljava/util/Timer;

    invoke-virtual {p1}, Ljava/util/Timer;->purge()I

    const/4 p1, 0x0

    .line 554
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->seatTimer:Ljava/util/Timer;

    .line 556
    :cond_6f
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->handler:Lcom/hozonauto/commonbase/utils/WeakHandler;

    const/16 v0, 0x3e7

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/utils/WeakHandler;->removeMessages(I)V

    :cond_76
    :goto_76
    return-void
.end method

.method private setTireAbnormalState(Landroid/widget/ImageView;Z)V
    .registers 5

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

    if-eqz v1, :cond_37

    .line 207
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v1, :cond_21

    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-nez v1, :cond_21

    const/4 v0, 0x1

    :cond_21
    if-eqz v0, :cond_2d

    if-eqz p2, :cond_29

    const p2, 0x7f07054f

    goto :goto_4e

    :cond_29
    const p2, 0x7f07054b

    goto :goto_4e

    :cond_2d
    if-eqz p2, :cond_33

    const p2, 0x7f070550

    goto :goto_4e

    :cond_33
    const p2, 0x7f07054c

    goto :goto_4e

    .line 214
    :cond_37
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v0, :cond_45

    if-eqz p2, :cond_41

    const p2, 0x7f07054d

    goto :goto_4e

    :cond_41
    const p2, 0x7f070549

    goto :goto_4e

    :cond_45
    if-eqz p2, :cond_4b

    const p2, 0x7f07054e

    goto :goto_4e

    :cond_4b
    const p2, 0x7f07054a

    .line 220
    :goto_4e
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method private updateEP32UI(ZZ)V
    .registers 21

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

    if-ne v2, v1, :cond_2b

    if-nez p1, :cond_2b

    return-void

    .line 607
    :cond_2b
    iput-boolean v1, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    .line 608
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->getRoot()Landroid/widget/RelativeLayout;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iget-boolean v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v2, :cond_3f

    const v2, 0x7f060f4a

    goto :goto_42

    :cond_3f
    const v2, 0x7f060ed2

    :goto_42
    invoke-direct {v0, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v2

    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 610
    iget-boolean v1, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v1, :cond_52

    iget-boolean v1, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-nez v1, :cond_52

    const/4 v1, 0x1

    goto :goto_53

    :cond_52
    const/4 v1, 0x0

    .line 612
    :goto_53
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->listener:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$CardSizeChangeListener;

    if-eqz v2, :cond_63

    .line 613
    invoke-interface {v2, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$CardSizeChangeListener;->sizeChanged(Z)V

    .line 614
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->rearSeatbeltLayout:Landroid/view/View;

    xor-int/lit8 v3, v1, 0x1

    invoke-virtual {v2, v3}, Landroid/view/View;->setEnabled(Z)V

    .line 617
    :cond_63
    invoke-direct {v0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->updateEp32Res(Z)V

    .line 619
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->car1:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_76

    const v4, 0x7f0610b5

    goto :goto_85

    .line 620
    :cond_76
    iget-boolean v4, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v4, :cond_82

    iget-boolean v4, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v4, :cond_82

    const v4, 0x7f060ed2

    goto :goto_85

    :cond_82
    const v4, 0x7f060f0b

    :goto_85
    invoke-direct {v0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v4

    iput v4, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    if-eqz v1, :cond_91

    const v4, 0x7f061071

    goto :goto_94

    :cond_91
    const v4, 0x7f061000

    .line 621
    :goto_94
    invoke-direct {v0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v4

    iput v4, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    const v4, 0x7f060ed1

    if-eqz v1, :cond_a1

    move v5, v4

    goto :goto_a4

    :cond_a1
    const v5, 0x7f06113c

    .line 622
    :goto_a4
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

    if-eqz v1, :cond_bd

    const v6, 0x7f061119

    goto :goto_ca

    .line 626
    :cond_bd
    iget-boolean v6, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v6, :cond_c7

    iget-boolean v6, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v6, :cond_c7

    move v6, v5

    goto :goto_ca

    :cond_c7
    const v6, 0x7f060f2c

    :goto_ca
    invoke-direct {v0, v6}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v6

    iput v6, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    const v6, 0x7f061019

    const v7, 0x7f060fdf

    if-eqz v1, :cond_da

    move v8, v7

    goto :goto_db

    :cond_da
    move v8, v6

    .line 627
    :goto_db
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

    if-eqz v1, :cond_f4

    const v9, 0x7f061135

    goto :goto_ff

    .line 630
    :cond_f4
    iget-boolean v9, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v9, :cond_fe

    iget-boolean v9, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v9, :cond_fe

    move v9, v8

    goto :goto_ff

    :cond_fe
    move v9, v7

    :goto_ff
    invoke-direct {v0, v9}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v9

    iput v9, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    if-eqz v1, :cond_109

    move v9, v7

    goto :goto_10a

    :cond_109
    move v9, v6

    .line 631
    :goto_10a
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

    if-eqz v1, :cond_12a

    move v11, v10

    goto :goto_12d

    :cond_12a
    const v11, 0x7f060f0b

    .line 635
    :goto_12d
    invoke-direct {v0, v11}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v11

    iput v11, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    const v11, 0x7f060f7a

    if-eqz v1, :cond_13c

    const v12, 0x7f061129

    goto :goto_149

    .line 636
    :cond_13c
    iget-boolean v12, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v12, :cond_148

    iget-boolean v12, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v12, :cond_148

    const v12, 0x7f060edd

    goto :goto_149

    :cond_148
    move v12, v11

    :goto_149
    invoke-direct {v0, v12}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v12

    iput v12, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    const v12, 0x7f061133

    const v13, 0x7f06112f

    if-eqz v1, :cond_159

    move v14, v13

    goto :goto_15a

    :cond_159
    move v14, v12

    .line 637
    :goto_15a
    invoke-direct {v0, v14}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v14

    iput v14, v2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 640
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureRf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_170

    const v14, 0x7f061119

    goto :goto_17d

    .line 641
    :cond_170
    iget-boolean v14, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v14, :cond_17a

    iget-boolean v14, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v14, :cond_17a

    move v14, v5

    goto :goto_17d

    :cond_17a
    const v14, 0x7f060f2c

    :goto_17d
    invoke-direct {v0, v14}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v14

    iput v14, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    const v14, 0x7f060ee1

    if-eqz v1, :cond_18a

    move v15, v8

    goto :goto_18b

    :cond_18a
    move v15, v14

    .line 642
    :goto_18b
    invoke-direct {v0, v15}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v15

    iput v15, v2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 644
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempRf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_1a1

    const v15, 0x7f061135

    goto :goto_1ac

    .line 645
    :cond_1a1
    iget-boolean v15, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v15, :cond_1ab

    iget-boolean v15, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v15, :cond_1ab

    move v15, v8

    goto :goto_1ac

    :cond_1ab
    move v15, v7

    :goto_1ac
    invoke-direct {v0, v15}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v15

    iput v15, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    if-eqz v1, :cond_1b6

    move v15, v8

    goto :goto_1b7

    :cond_1b6
    move v15, v14

    .line 646
    :goto_1b7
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

    if-eqz v1, :cond_1d1

    move v15, v10

    goto :goto_1d4

    :cond_1d1
    const v15, 0x7f060f0b

    .line 650
    :goto_1d4
    invoke-direct {v0, v15}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v15

    iput v15, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    if-eqz v1, :cond_1e0

    const v15, 0x7f061129

    goto :goto_1ed

    .line 651
    :cond_1e0
    iget-boolean v15, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v15, :cond_1ec

    iget-boolean v15, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v15, :cond_1ec

    const v15, 0x7f060edd

    goto :goto_1ed

    :cond_1ec
    move v15, v11

    :goto_1ed
    invoke-direct {v0, v15}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v15

    iput v15, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    if-eqz v1, :cond_1f7

    move v15, v13

    goto :goto_1f8

    :cond_1f7
    move v15, v12

    .line 652
    :goto_1f8
    invoke-direct {v0, v15}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v15

    iput v15, v2, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    .line 656
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureLb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_20e

    const v15, 0x7f060ee3

    goto :goto_21d

    .line 657
    :cond_20e
    iget-boolean v15, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v15, :cond_21a

    iget-boolean v15, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v15, :cond_21a

    const v15, 0x7f060f0a

    goto :goto_21d

    :cond_21a
    const v15, 0x7f061128

    :goto_21d
    invoke-direct {v0, v15}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v15

    iput v15, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    if-eqz v1, :cond_227

    move v15, v7

    goto :goto_228

    :cond_227
    move v15, v6

    .line 658
    :goto_228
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

    if-eqz v1, :cond_246

    move/from16 v3, v16

    goto :goto_252

    .line 661
    :cond_246
    iget-boolean v3, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v3, :cond_250

    iget-boolean v3, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v3, :cond_250

    move v3, v15

    goto :goto_252

    :cond_250
    move/from16 v3, v17

    :goto_252
    invoke-direct {v0, v3}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    if-eqz v1, :cond_25b

    goto :goto_25c

    :cond_25b
    move v7, v6

    .line 662
    :goto_25c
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

    if-eqz v1, :cond_276

    move v3, v10

    goto :goto_279

    :cond_276
    const v3, 0x7f060f0b

    .line 666
    :goto_279
    invoke-direct {v0, v3}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    if-eqz v1, :cond_285

    const v3, 0x7f060ee8

    goto :goto_292

    .line 667
    :cond_285
    iget-boolean v3, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v3, :cond_291

    iget-boolean v3, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v3, :cond_291

    const v3, 0x7f060f11

    goto :goto_292

    :cond_291
    move v3, v13

    :goto_292
    invoke-direct {v0, v3}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    if-eqz v1, :cond_29c

    move v3, v13

    goto :goto_29d

    :cond_29c
    move v3, v12

    .line 668
    :goto_29d
    invoke-direct {v0, v3}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 671
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureRb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_2b3

    const v3, 0x7f060ee3

    goto :goto_2c2

    .line 672
    :cond_2b3
    iget-boolean v3, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v3, :cond_2bf

    iget-boolean v3, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v3, :cond_2bf

    const v3, 0x7f060f0a

    goto :goto_2c2

    :cond_2bf
    const v3, 0x7f061128

    :goto_2c2
    invoke-direct {v0, v3}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    if-eqz v1, :cond_2cc

    move v3, v8

    goto :goto_2cd

    :cond_2cc
    move v3, v14

    .line 673
    :goto_2cd
    invoke-direct {v0, v3}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 675
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempRb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_2e2

    move/from16 v3, v16

    goto :goto_2ee

    .line 676
    :cond_2e2
    iget-boolean v3, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v3, :cond_2ec

    iget-boolean v3, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v3, :cond_2ec

    move v3, v15

    goto :goto_2ee

    :cond_2ec
    move/from16 v3, v17

    :goto_2ee
    invoke-direct {v0, v3}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    if-eqz v1, :cond_2f7

    goto :goto_2f8

    :cond_2f7
    move v8, v14

    .line 677
    :goto_2f8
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

    if-eqz v1, :cond_312

    move v3, v10

    goto :goto_315

    :cond_312
    const v3, 0x7f060f0b

    .line 681
    :goto_315
    invoke-direct {v0, v3}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    if-eqz v1, :cond_321

    const v3, 0x7f060ee8

    goto :goto_32e

    .line 682
    :cond_321
    iget-boolean v3, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v3, :cond_32d

    iget-boolean v3, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v3, :cond_32d

    const v3, 0x7f060f11

    goto :goto_32e

    :cond_32d
    move v3, v13

    :goto_32e
    invoke-direct {v0, v3}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    if-eqz v1, :cond_337

    goto :goto_338

    :cond_337
    move v13, v12

    .line 683
    :goto_338
    invoke-direct {v0, v13}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    .line 686
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->frontCover:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_34b

    goto :goto_34e

    :cond_34b
    const v6, 0x7f060fbe

    .line 687
    :goto_34e
    invoke-direct {v0, v6}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    const v3, 0x7f060f4e

    if-eqz v1, :cond_35d

    const v6, 0x7f060f85

    goto :goto_35e

    :cond_35d
    move v6, v3

    .line 688
    :goto_35e
    invoke-direct {v0, v6}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v6

    iput v6, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    const v6, 0x7f0610cb

    const v7, 0x7f060f16

    if-eqz v1, :cond_36e

    move v8, v6

    goto :goto_37b

    .line 689
    :cond_36e
    iget-boolean v8, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v8, :cond_37a

    iget-boolean v8, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v8, :cond_37a

    const v8, 0x7f060ed3

    goto :goto_37b

    :cond_37a
    move v8, v7

    :goto_37b
    invoke-direct {v0, v8}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v8

    iput v8, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 691
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->backCover:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_390

    const v11, 0x7f060fea

    .line 692
    :cond_390
    invoke-direct {v0, v11}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v8

    iput v8, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    const v8, 0x7f060f43

    if-eqz v1, :cond_39d

    move v9, v8

    goto :goto_39e

    :cond_39d
    move v9, v7

    .line 693
    :goto_39e
    invoke-direct {v0, v9}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v9

    iput v9, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    if-eqz v1, :cond_3a9

    move/from16 v15, v16

    goto :goto_3b4

    .line 694
    :cond_3a9
    iget-boolean v9, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v9, :cond_3b2

    iget-boolean v9, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v9, :cond_3b2

    goto :goto_3b4

    :cond_3b2
    move/from16 v15, v17

    :goto_3b4
    invoke-direct {v0, v15}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v9

    iput v9, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 697
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->doorOpenLf:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_3c8

    move v9, v3

    goto :goto_3c9

    :cond_3c8
    move v9, v7

    .line 698
    :goto_3c9
    invoke-direct {v0, v9}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v9

    iput v9, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    if-eqz v1, :cond_3d5

    const v9, 0x7f060f59

    goto :goto_3d6

    :cond_3d5
    move v9, v10

    .line 699
    :goto_3d6
    invoke-direct {v0, v9}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v9

    iput v9, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    const v9, 0x7f061126

    if-eqz v1, :cond_3e3

    move v11, v6

    goto :goto_3e4

    :cond_3e3
    move v11, v9

    .line 700
    :goto_3e4
    invoke-direct {v0, v11}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v11

    iput v11, v2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    if-eqz v1, :cond_3f0

    const v11, 0x7f06113e

    goto :goto_3ff

    .line 701
    :cond_3f0
    iget-boolean v11, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v11, :cond_3fc

    iget-boolean v11, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v11, :cond_3fc

    const v11, 0x7f060eee

    goto :goto_3ff

    :cond_3fc
    const v11, 0x7f061024

    :goto_3ff
    invoke-direct {v0, v11}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v11

    iput v11, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 703
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->doorOpenLb:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_413

    move v11, v3

    goto :goto_414

    :cond_413
    move v11, v7

    .line 704
    :goto_414
    invoke-direct {v0, v11}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v11

    iput v11, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    if-eqz v1, :cond_41e

    move v11, v8

    goto :goto_41f

    :cond_41e
    move v11, v7

    .line 705
    :goto_41f
    invoke-direct {v0, v11}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v11

    iput v11, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    if-eqz v1, :cond_429

    move v11, v6

    goto :goto_42a

    :cond_429
    move v11, v9

    .line 706
    :goto_42a
    invoke-direct {v0, v11}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v11

    iput v11, v2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    if-eqz v1, :cond_434

    move v11, v4

    goto :goto_443

    .line 707
    :cond_434
    iget-boolean v11, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v11, :cond_440

    iget-boolean v11, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v11, :cond_440

    const v11, 0x7f060eff

    goto :goto_443

    :cond_440
    const v11, 0x7f0610d6

    :goto_443
    invoke-direct {v0, v11}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v11

    iput v11, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 709
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->doorOpenRf:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_457

    move v11, v3

    goto :goto_458

    :cond_457
    move v11, v7

    .line 710
    :goto_458
    invoke-direct {v0, v11}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v11

    iput v11, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    if-eqz v1, :cond_464

    const v11, 0x7f060f59

    goto :goto_465

    :cond_464
    move v11, v10

    .line 711
    :goto_465
    invoke-direct {v0, v11}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v11

    iput v11, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    if-eqz v1, :cond_46f

    move v11, v6

    goto :goto_470

    :cond_46f
    move v11, v9

    .line 712
    :goto_470
    invoke-direct {v0, v11}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v11

    iput v11, v2, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    if-eqz v1, :cond_47c

    const v11, 0x7f06113e

    goto :goto_48b

    .line 713
    :cond_47c
    iget-boolean v11, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v11, :cond_488

    iget-boolean v11, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v11, :cond_488

    const v11, 0x7f060eee

    goto :goto_48b

    :cond_488
    const v11, 0x7f061024

    :goto_48b
    invoke-direct {v0, v11}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v11

    iput v11, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 715
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->doorOpenRb:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_49e

    goto :goto_49f

    :cond_49e
    move v3, v7

    .line 716
    :goto_49f
    invoke-direct {v0, v3}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    if-eqz v1, :cond_4a8

    move v7, v8

    .line 717
    :cond_4a8
    invoke-direct {v0, v7}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    if-eqz v1, :cond_4b1

    goto :goto_4b2

    :cond_4b1
    move v6, v9

    .line 718
    :goto_4b2
    invoke-direct {v0, v6}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    if-eqz v1, :cond_4bb

    goto :goto_4ca

    .line 719
    :cond_4bb
    iget-boolean v3, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v3, :cond_4c7

    iget-boolean v3, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v3, :cond_4c7

    const v4, 0x7f060eff

    goto :goto_4ca

    :cond_4c7
    const v4, 0x7f0610d6

    :goto_4ca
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

    if-eqz v1, :cond_4e1

    move v4, v3

    goto :goto_4e4

    :cond_4e1
    const v4, 0x7f060f0b

    .line 723
    :goto_4e4
    invoke-direct {v0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v4

    iput v4, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    if-eqz v1, :cond_4f0

    const v4, 0x7f060f6f

    goto :goto_4f1

    :cond_4f0
    move v4, v3

    .line 724
    :goto_4f1
    invoke-direct {v0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v4

    iput v4, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    if-eqz v1, :cond_4fa

    goto :goto_4fd

    :cond_4fa
    const v12, 0x7f061139

    .line 725
    :goto_4fd
    invoke-direct {v0, v12}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v4

    iput v4, v2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    if-eqz v1, :cond_508

    move/from16 v4, v17

    goto :goto_517

    .line 726
    :cond_508
    iget-boolean v4, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v4, :cond_514

    iget-boolean v4, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v4, :cond_514

    const v4, 0x7f060eec

    goto :goto_517

    :cond_514
    const v4, 0x7f06100b

    :goto_517
    invoke-direct {v0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v4

    iput v4, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 728
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatRf:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_52b

    move v4, v3

    goto :goto_52e

    :cond_52b
    const v4, 0x7f060f0b

    .line 729
    :goto_52e
    invoke-direct {v0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v4

    iput v4, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    if-eqz v1, :cond_539

    const v3, 0x7f060f6f

    .line 730
    :cond_539
    invoke-direct {v0, v3}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    if-eqz v1, :cond_544

    :goto_541
    move/from16 v3, v17

    goto :goto_554

    .line 731
    :cond_544
    iget-boolean v3, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v3, :cond_550

    iget-boolean v3, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v3, :cond_550

    const v17, 0x7f060eec

    goto :goto_541

    :cond_550
    const v17, 0x7f06100b

    goto :goto_541

    :goto_554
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

    if-eqz v1, :cond_56b

    move v4, v3

    goto :goto_56e

    :cond_56b
    const v4, 0x7f060ed4

    .line 734
    :goto_56e
    invoke-direct {v0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v4

    iput v4, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    if-eqz v1, :cond_578

    move v4, v10

    goto :goto_579

    :cond_578
    move v4, v3

    .line 735
    :goto_579
    invoke-direct {v0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v4

    iput v4, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    if-eqz v1, :cond_585

    const v4, 0x7f061132

    goto :goto_588

    :cond_585
    const v4, 0x7f061139

    .line 736
    :goto_588
    invoke-direct {v0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v4

    iput v4, v2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    if-eqz v1, :cond_592

    move v4, v5

    goto :goto_5a1

    .line 737
    :cond_592
    iget-boolean v4, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v4, :cond_59e

    iget-boolean v4, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v4, :cond_59e

    const v4, 0x7f060f04

    goto :goto_5a1

    :cond_59e
    const v4, 0x7f061103

    :goto_5a1
    invoke-direct {v0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v4

    iput v4, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 739
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatMb:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_5b5

    move v4, v3

    goto :goto_5b8

    :cond_5b5
    const v4, 0x7f060ed4

    .line 740
    :goto_5b8
    invoke-direct {v0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v4

    iput v4, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    if-eqz v1, :cond_5c2

    move v4, v10

    goto :goto_5c3

    :cond_5c2
    move v4, v3

    .line 741
    :goto_5c3
    invoke-direct {v0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v4

    iput v4, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    if-eqz v1, :cond_5cf

    const v4, 0x7f061143

    goto :goto_5d2

    :cond_5cf
    const v4, 0x7f061145

    .line 742
    :goto_5d2
    invoke-direct {v0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v4

    iput v4, v2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    if-eqz v1, :cond_5dc

    move v4, v5

    goto :goto_5eb

    .line 743
    :cond_5dc
    iget-boolean v4, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v4, :cond_5e8

    iget-boolean v4, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v4, :cond_5e8

    const v4, 0x7f060f04

    goto :goto_5eb

    :cond_5e8
    const v4, 0x7f061103

    :goto_5eb
    invoke-direct {v0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v4

    iput v4, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 745
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatRb:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_5ff

    move v4, v3

    goto :goto_602

    :cond_5ff
    const v4, 0x7f060ed4

    .line 746
    :goto_602
    invoke-direct {v0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v4

    iput v4, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    if-eqz v1, :cond_60b

    goto :goto_60c

    :cond_60b
    move v10, v3

    .line 747
    :goto_60c
    invoke-direct {v0, v10}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    if-eqz v1, :cond_618

    const v3, 0x7f060ece

    goto :goto_61b

    :cond_618
    const v3, 0x7f060ecd

    .line 748
    :goto_61b
    invoke-direct {v0, v3}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    if-eqz v1, :cond_624

    goto :goto_633

    .line 749
    :cond_624
    iget-boolean v1, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_630

    iget-boolean v1, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz v1, :cond_630

    const v5, 0x7f060f04

    goto :goto_633

    :cond_630
    const v5, 0x7f061103

    :goto_633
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
    .registers 16

    .line 754
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->car1:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 755
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    const v2, 0x7f061124

    if-eqz v1, :cond_13

    move v1, v2

    goto :goto_16

    :cond_13
    const v1, 0x7f061019

    :goto_16
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 756
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_24

    const v1, 0x7f061000

    goto :goto_27

    :cond_24
    const v1, 0x7f061071

    :goto_27
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 757
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_35

    const v1, 0x7f06113c

    goto :goto_38

    :cond_35
    const v1, 0x7f060ed1

    :goto_38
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

    if-eqz v1, :cond_50

    const v1, 0x7f061128

    goto :goto_53

    :cond_50
    const v1, 0x7f06107c

    :goto_53
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 762
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    const v3, 0x7f0610ec

    if-eqz v1, :cond_62

    move v1, v2

    goto :goto_63

    :cond_62
    move v1, v3

    :goto_63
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

    if-eqz v1, :cond_7e

    const v1, 0x7f06113b

    goto :goto_7f

    :cond_7e
    move v1, v4

    :goto_7f
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 766
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_8b

    move v1, v2

    goto :goto_8c

    :cond_8b
    move v1, v3

    :goto_8c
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

    if-eqz v1, :cond_a4

    const v1, 0x7f061130

    goto :goto_a7

    :cond_a4
    const v1, 0x7f0610b5

    :goto_a7
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 770
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    const v5, 0x7f060ecb

    const v6, 0x7f06114a

    if-eqz v1, :cond_b9

    move v1, v5

    goto :goto_ba

    :cond_b9
    move v1, v6

    :goto_ba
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

    if-eqz v7, :cond_d5

    move v7, v8

    goto :goto_d6

    :cond_d5
    move v7, v9

    :goto_d6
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

    if-eqz v7, :cond_ec

    move v7, v4

    goto :goto_ef

    :cond_ec
    const v7, 0x7f06107c

    :goto_ef
    invoke-direct {p0, v7}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v7

    iput v7, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 777
    iget-boolean v7, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    const v10, 0x7f060efb

    const v11, 0x7f060f02

    if-eqz v7, :cond_101

    move v7, v10

    goto :goto_102

    :cond_101
    move v7, v11

    :goto_102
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

    if-eqz v7, :cond_11a

    const v7, 0x7f06113b

    goto :goto_11b

    :cond_11a
    move v7, v4

    :goto_11b
    invoke-direct {p0, v7}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v7

    iput v7, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 781
    iget-boolean v7, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v7, :cond_127

    move v7, v10

    goto :goto_128

    :cond_127
    move v7, v11

    :goto_128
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

    if-eqz v7, :cond_140

    const v7, 0x7f061130

    goto :goto_143

    :cond_140
    const v7, 0x7f0610b5

    :goto_143
    invoke-direct {p0, v7}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v7

    iput v7, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 785
    iget-boolean v7, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v7, :cond_14f

    move v7, v5

    goto :goto_150

    :cond_14f
    move v7, v6

    :goto_150
    invoke-direct {p0, v7}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v7

    iput v7, v0, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    .line 786
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v7

    iput v7, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 787
    iget-boolean v7, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v7, :cond_162

    move v7, v8

    goto :goto_163

    :cond_162
    move v7, v9

    :goto_163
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

    if-eqz v7, :cond_179

    move v7, v2

    goto :goto_17a

    :cond_179
    move v7, v3

    :goto_17a
    invoke-direct {p0, v7}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v7

    iput v7, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 792
    iget-boolean v7, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    const v12, 0x7f060ed3

    if-eqz v7, :cond_18b

    const v7, 0x7f060eda

    goto :goto_18c

    :cond_18b
    move v7, v12

    :goto_18c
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

    if-eqz v7, :cond_1a1

    goto :goto_1a2

    :cond_1a1
    move v2, v3

    :goto_1a2
    invoke-direct {p0, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v2

    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 796
    iget-boolean v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    const v3, 0x7f060eec

    const v7, 0x7f060ee5

    if-eqz v2, :cond_1b4

    move v2, v3

    goto :goto_1b5

    :cond_1b4
    move v2, v7

    :goto_1b5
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

    if-eqz v2, :cond_1d1

    move v2, v13

    goto :goto_1d2

    :cond_1d1
    move v2, v14

    :goto_1d2
    invoke-direct {p0, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v2

    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 800
    iget-boolean v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v2, :cond_1de

    move v2, v5

    goto :goto_1df

    :cond_1de
    move v2, v6

    :goto_1df
    invoke-direct {p0, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v2

    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 801
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v2

    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 802
    iget-boolean v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v2, :cond_1f1

    move v2, v8

    goto :goto_1f2

    :cond_1f1
    move v2, v9

    :goto_1f2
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

    if-eqz v2, :cond_20a

    const v2, 0x7f060eda

    goto :goto_20b

    :cond_20a
    move v2, v12

    :goto_20b
    invoke-direct {p0, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v2

    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 808
    iget-boolean v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v2, :cond_217

    move v2, v10

    goto :goto_218

    :cond_217
    move v2, v11

    :goto_218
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

    if-eqz v2, :cond_22e

    move v2, v3

    goto :goto_22f

    :cond_22e
    move v2, v7

    :goto_22f
    invoke-direct {p0, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v2

    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 812
    iget-boolean v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v2, :cond_23a

    goto :goto_23b

    :cond_23a
    move v10, v11

    :goto_23b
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

    if-eqz v2, :cond_251

    move v2, v13

    goto :goto_252

    :cond_251
    move v2, v14

    :goto_252
    invoke-direct {p0, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v2

    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 816
    iget-boolean v2, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v2, :cond_25e

    move v2, v5

    goto :goto_25f

    :cond_25e
    move v2, v6

    :goto_25f
    invoke-direct {p0, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v2

    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    .line 817
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 818
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_271

    move v1, v8

    goto :goto_272

    :cond_271
    move v1, v9

    :goto_272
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

    if-eqz v1, :cond_28a

    const v1, 0x7f060fbe

    goto :goto_28d

    :cond_28a
    const v1, 0x7f061019

    :goto_28d
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 824
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    const v2, 0x7f060f4e

    if-eqz v1, :cond_29c

    move v1, v2

    goto :goto_29f

    :cond_29c
    const v1, 0x7f060f85

    :goto_29f
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 825
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_2aa

    goto :goto_2ad

    :cond_2aa
    const v4, 0x7f06102f

    :goto_2ad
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

    if-eqz v1, :cond_2c5

    const v1, 0x7f060f90

    goto :goto_2c8

    :cond_2c5
    const v1, 0x7f060fea

    :goto_2c8
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 829
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_2d4

    move v1, v8

    goto :goto_2d7

    :cond_2d4
    const v1, 0x7f060f43

    :goto_2d7
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 830
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_2e2

    goto :goto_2e3

    :cond_2e2
    move v3, v7

    :goto_2e3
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

    if-eqz v1, :cond_2fc

    move v1, v3

    goto :goto_2fd

    :cond_2fc
    move v1, v2

    :goto_2fd
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 835
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_309

    move v1, v9

    goto :goto_30c

    :cond_309
    const v1, 0x7f060f59

    :goto_30c
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 836
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    const v4, 0x7f061138

    const v7, 0x7f061141

    if-eqz v1, :cond_31e

    move v1, v7

    goto :goto_31f

    :cond_31e
    move v1, v4

    :goto_31f
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 837
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_32b

    move v1, v7

    goto :goto_32e

    :cond_32b
    const v1, 0x7f06112e

    :goto_32e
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

    if-eqz v1, :cond_344

    move v1, v3

    goto :goto_345

    :cond_344
    move v1, v2

    :goto_345
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 841
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_351

    move v1, v3

    goto :goto_354

    :cond_351
    const v1, 0x7f060f43

    :goto_354
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 842
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_360

    move v1, v7

    goto :goto_361

    :cond_360
    move v1, v4

    :goto_361
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 843
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    const v10, 0x7f060ecf

    if-eqz v1, :cond_370

    move v1, v10

    goto :goto_373

    :cond_370
    const v1, 0x7f061146

    :goto_373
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

    if-eqz v1, :cond_389

    move v1, v3

    goto :goto_38a

    :cond_389
    move v1, v2

    :goto_38a
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 847
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_396

    move v1, v9

    goto :goto_399

    :cond_396
    const v1, 0x7f060f59

    :goto_399
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 848
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_3a5

    move v1, v7

    goto :goto_3a6

    :cond_3a5
    move v1, v4

    :goto_3a6
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    .line 849
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_3b2

    move v1, v7

    goto :goto_3b5

    :cond_3b2
    const v1, 0x7f06112e

    :goto_3b5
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

    if-eqz v1, :cond_3ca

    move v2, v3

    :cond_3ca
    invoke-direct {p0, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 853
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_3d5

    goto :goto_3d8

    :cond_3d5
    const v3, 0x7f060f59

    :goto_3d8
    invoke-direct {p0, v3}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 854
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_3e3

    move v4, v7

    :cond_3e3
    invoke-direct {p0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    .line 855
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_3ef

    move v1, v10

    goto :goto_3f2

    :cond_3ef
    const v1, 0x7f061146

    :goto_3f2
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

    if-eqz v1, :cond_40b

    move v1, v8

    goto :goto_40c

    :cond_40b
    move v1, v2

    :goto_40c
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 860
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_418

    move v1, v2

    goto :goto_41b

    :cond_418
    const v1, 0x7f060f6f

    :goto_41b
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 861
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_426

    move v5, v10

    :cond_426
    invoke-direct {p0, v5}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 862
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_434

    const v1, 0x7f06113f

    goto :goto_437

    :cond_434
    const v1, 0x7f06112a

    :goto_437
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

    if-eqz v1, :cond_44c

    goto :goto_44d

    :cond_44c
    move v8, v2

    :goto_44d
    invoke-direct {p0, v8}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 866
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_458

    goto :goto_45b

    :cond_458
    const v2, 0x7f060f6f

    :goto_45b
    invoke-direct {p0, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 867
    invoke-direct {p0, v13}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 868
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_46f

    const v1, 0x7f06113f

    goto :goto_472

    :cond_46f
    const v1, 0x7f06112a

    :goto_472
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

    if-eqz v1, :cond_48d

    const v1, 0x7f060ed4

    goto :goto_48e

    :cond_48d
    move v1, v2

    :goto_48e
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 872
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_49a

    move v1, v2

    goto :goto_49b

    :cond_49a
    move v1, v9

    :goto_49b
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 873
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_4a6

    goto :goto_4a9

    :cond_4a6
    const v10, 0x7f060eca

    :goto_4a9
    invoke-direct {p0, v10}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 874
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_4b5

    move v1, v12

    goto :goto_4b6

    :cond_4b5
    move v1, v6

    :goto_4b6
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

    if-eqz v1, :cond_4ce

    const v1, 0x7f060ed4

    goto :goto_4cf

    :cond_4ce
    move v1, v2

    :goto_4cf
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 878
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_4db

    move v1, v2

    goto :goto_4dc

    :cond_4db
    move v1, v9

    :goto_4dc
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 879
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_4e9

    const v14, 0x7f060edb

    :cond_4e9
    invoke-direct {p0, v14}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 880
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_4f5

    move v1, v12

    goto :goto_4f6

    :cond_4f5
    move v1, v6

    :goto_4f6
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

    if-eqz v1, :cond_50e

    const v1, 0x7f060ed4

    goto :goto_50f

    :cond_50e
    move v1, v2

    :goto_50f
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 884
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_51a

    move v9, v2

    :cond_51a
    invoke-direct {p0, v9}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 885
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_528

    const v1, 0x7f060ee7

    goto :goto_52b

    :cond_528
    const v1, 0x7f060ee8

    :goto_52b
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 886
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_536

    move v6, v12

    :cond_536
    invoke-direct {p0, v6}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->getDimenSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    return-void
.end method

.method private updateEp32Res(Z)V
    .registers 4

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

    if-eqz p1, :cond_20

    const v1, 0x7f070426

    goto :goto_23

    :cond_20
    const v1, 0x7f070427

    :goto_23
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

    if-eqz p1, :cond_7c

    const v1, 0x7f07042c

    goto :goto_7f

    :cond_7c
    const v1, 0x7f07042d

    :goto_7f
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 910
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->backCover:Landroid/widget/ImageView;

    if-eqz p1, :cond_8c

    const v1, 0x7f070422

    goto :goto_8f

    :cond_8c
    const v1, 0x7f070423

    :goto_8f
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 911
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->doorOpenLf:Landroid/widget/ImageView;

    if-eqz p1, :cond_9c

    const v1, 0x7f070434

    goto :goto_9f

    :cond_9c
    const v1, 0x7f070435

    :goto_9f
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 912
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->doorOpenRf:Landroid/widget/ImageView;

    if-eqz p1, :cond_ac

    const v1, 0x7f07043c

    goto :goto_af

    :cond_ac
    const v1, 0x7f07043d

    :goto_af
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 913
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->doorOpenLb:Landroid/widget/ImageView;

    if-eqz p1, :cond_bc

    const v1, 0x7f070430

    goto :goto_bf

    :cond_bc
    const v1, 0x7f070431

    :goto_bf
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 914
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->doorOpenRb:Landroid/widget/ImageView;

    if-eqz p1, :cond_cc

    const p1, 0x7f070438

    goto :goto_cf

    :cond_cc
    const p1, 0x7f070439

    :goto_cf
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method private updateEp40Res()V
    .registers 3

    .line 890
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->car1:Landroid/widget/ImageView;

    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_c

    const v1, 0x7f070424

    goto :goto_f

    :cond_c
    const v1, 0x7f070425

    :goto_f
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 891
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->frontCover:Landroid/widget/ImageView;

    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_1e

    const v1, 0x7f07042a

    goto :goto_21

    :cond_1e
    const v1, 0x7f07042b

    :goto_21
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 892
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->doorOpenLf:Landroid/widget/ImageView;

    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_30

    const v1, 0x7f070432

    goto :goto_33

    :cond_30
    const v1, 0x7f070433

    :goto_33
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 893
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->doorOpenLb:Landroid/widget/ImageView;

    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_42

    const v1, 0x7f07042e

    goto :goto_45

    :cond_42
    const v1, 0x7f07042f

    :goto_45
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 894
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->doorOpenRf:Landroid/widget/ImageView;

    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_54

    const v1, 0x7f07043a

    goto :goto_57

    :cond_54
    const v1, 0x7f07043b

    :goto_57
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 895
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->doorOpenRb:Landroid/widget/ImageView;

    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-eqz v1, :cond_66

    const v1, 0x7f070436

    goto :goto_69

    :cond_66
    const v1, 0x7f070437

    :goto_69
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
    .registers 2

    .line 42
    invoke-super {p0}, Landroid/widget/FrameLayout;->generateDefaultLayoutParams()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 42
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
    .registers 2

    .line 42
    invoke-super {p0}, Landroid/widget/FrameLayout;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    return-object v0
.end method

.method public synthetic lambda$updateCarCoverStatus$1$RightFaultView(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 2

    .line 155
    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->showCover(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    return-void
.end method

.method public synthetic lambda$updateCarDoorStatus$0$RightFaultView(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 2

    .line 149
    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->showDoorStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    return-void
.end method

.method public synthetic lambda$updateCarSeatStatus$3$RightFaultView(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 2

    .line 226
    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->showSeatStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    return-void
.end method

.method public synthetic lambda$updateCarTireStatus$2$RightFaultView(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 2

    .line 162
    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->showTirePressure(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    .line 163
    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->showTireTemp(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    .line 164
    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->showTireWarnPic(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 2

    .line 929
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 930
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result p1

    if-eqz p1, :cond_18

    .line 931
    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    if-eqz p1, :cond_13

    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-nez p1, :cond_13

    const/4 p1, 0x1

    goto :goto_14

    :cond_13
    const/4 p1, 0x0

    :goto_14
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->updateEp32Res(Z)V

    goto :goto_1b

    .line 933
    :cond_18
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->updateEp40Res()V

    :goto_1b
    return-void
.end method

.method protected onFinishInflate()V
    .registers 6

    .line 114
    invoke-super {p0}, Landroid/widget/FrameLayout;->onFinishInflate()V

    .line 115
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    if-nez v0, :cond_a

    return-void

    .line 116
    :cond_a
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

    if-nez v1, :cond_67

    const-string v1, "0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_68

    :cond_67
    move v4, v2

    :cond_68
    iput-boolean v4, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    .line 134
    invoke-direct {p0, v2, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->updateEP32UI(ZZ)V

    return-void
.end method

.method public setListener(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$CardSizeChangeListener;)V
    .registers 2

    .line 109
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->listener:Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$CardSizeChangeListener;

    return-void
.end method

.method public showCover(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 6

    .line 251
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->frontCover:Landroid/widget/ImageView;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isFrontCoverOpen()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x4

    if-eqz v1, :cond_e

    move v1, v2

    goto :goto_f

    :cond_e
    move v1, v3

    :goto_f
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 252
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->backCover:Landroid/widget/ImageView;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isBackCoverOpen()Z

    move-result p1

    if-eqz p1, :cond_1d

    goto :goto_1e

    :cond_1d
    move v2, v3

    :goto_1e
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method public showDoorStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 7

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

    if-eqz v2, :cond_28

    move v2, v4

    goto :goto_29

    :cond_28
    move v2, v3

    :goto_29
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 236
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->doorOpenRf:Landroid/widget/ImageView;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFDoorOpen()Z

    move-result v2

    if-eqz v2, :cond_38

    move v2, v4

    goto :goto_39

    :cond_38
    move v2, v3

    :goto_39
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 237
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->doorOpenLb:Landroid/widget/ImageView;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBDoorOpen()Z

    move-result v2

    if-eqz v2, :cond_48

    move v2, v4

    goto :goto_49

    :cond_48
    move v2, v3

    :goto_49
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 238
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->doorOpenRb:Landroid/widget/ImageView;

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBDoorOpen()Z

    move-result p1

    if-eqz p1, :cond_57

    move v3, v4

    :cond_57
    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 239
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result p1

    if-eqz p1, :cond_8d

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

    if-eqz p1, :cond_89

    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    if-nez p1, :cond_89

    const/4 v4, 0x1

    :cond_89
    invoke-direct {p0, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->updateEp32Res(Z)V

    goto :goto_90

    .line 243
    :cond_8d
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->updateEp40Res()V

    :goto_90
    return-void
.end method

.method public declared-synchronized showSeatStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 12

    monitor-enter p0

    .line 261
    :try_start_1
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

    if-eq v0, v8, :cond_60

    .line 275
    iget-object v9, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v9, v9, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatLf:Landroid/widget/ImageView;

    if-ne v0, v7, :cond_5c

    move v0, v5

    goto :goto_5d

    :cond_5c
    move v0, v6

    :goto_5d
    invoke-virtual {v9, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_60
    if-eq v1, v8, :cond_6e

    .line 278
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatRf:Landroid/widget/ImageView;

    if-ne v1, v7, :cond_6a

    move v1, v5

    goto :goto_6b

    :cond_6a
    move v1, v6

    :goto_6b
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_6e
    if-eq v2, v8, :cond_7c

    .line 281
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatLb:Landroid/widget/ImageView;

    if-ne v2, v7, :cond_78

    move v1, v5

    goto :goto_79

    :cond_78
    move v1, v6

    :goto_79
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_7c
    if-eq v3, v8, :cond_8a

    .line 284
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatMb:Landroid/widget/ImageView;

    if-ne v3, v7, :cond_86

    move v1, v5

    goto :goto_87

    :cond_86
    move v1, v6

    :goto_87
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_8a
    if-eq v4, v8, :cond_97

    .line 287
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->seatRb:Landroid/widget/ImageView;

    if-ne v4, v7, :cond_93

    goto :goto_94

    :cond_93
    move v5, v6

    :goto_94
    invoke-virtual {v0, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 290
    :cond_97
    invoke-static {}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->getInstance()Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->updateSeatBeltInfo(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    :try_end_9e
    .catchall {:try_start_1 .. :try_end_9e} :catchall_a0

    .line 291
    monitor-exit p0

    return-void

    :catchall_a0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public showTirePressure(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 18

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

    if-nez v5, :cond_34

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTireLowBattery()Z

    move-result v5

    if-nez v5, :cond_34

    .line 359
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTireLeak()Z

    move-result v5

    if-nez v5, :cond_34

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFSensor()Z

    move-result v5

    if-nez v5, :cond_34

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLfInvalid()Z

    move-result v5

    if-eqz v5, :cond_32

    goto :goto_34

    :cond_32
    move v5, v7

    goto :goto_35

    :cond_34
    :goto_34
    const/4 v5, 0x1

    .line 361
    :goto_35
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v8

    if-eqz v8, :cond_47

    if-nez v5, :cond_46

    .line 362
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLfNotLearn()Z

    move-result v5

    if-eqz v5, :cond_44

    goto :goto_46

    :cond_44
    move v5, v7

    goto :goto_47

    :cond_46
    :goto_46
    const/4 v5, 0x1

    .line 366
    :cond_47
    :goto_47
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

    if-eqz v8, :cond_72

    .line 370
    iget-object v1, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureLf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setVisibility(I)V

    move-object v1, v11

    goto :goto_c3

    :cond_72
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

    if-eqz v14, :cond_b3

    move-object v1, v11

    goto :goto_b7

    .line 377
    :cond_b3
    invoke-static {v13}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    .line 379
    :goto_b7
    invoke-direct/range {p0 .. p1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->pressureLeakFlicker(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    if-nez v15, :cond_c3

    .line 381
    iget-object v6, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v6, v6, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureLf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 384
    :cond_c3
    :goto_c3
    iget-object v6, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v6, v6, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureLf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    sget-object v12, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;->TOP_LEFT:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;

    invoke-virtual {v6, v12, v1, v5, v8}, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;->setTirePressValue(Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;Ljava/lang/String;ZZ)V

    .line 386
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTirePressureAbnormal()Z

    move-result v1

    if-nez v1, :cond_ed

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTireLowBattery()Z

    move-result v1

    if-nez v1, :cond_ed

    .line 387
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTireLeak()Z

    move-result v1

    if-nez v1, :cond_ed

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFSensor()Z

    move-result v1

    if-nez v1, :cond_ed

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRfInvalid()Z

    move-result v1

    if-eqz v1, :cond_eb

    goto :goto_ed

    :cond_eb
    move v1, v7

    goto :goto_ee

    :cond_ed
    :goto_ed
    const/4 v1, 0x1

    .line 388
    :goto_ee
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v5

    if-eqz v5, :cond_100

    if-nez v1, :cond_ff

    .line 389
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRfNotLearn()Z

    move-result v1

    if-eqz v1, :cond_fd

    goto :goto_ff

    :cond_fd
    move v1, v7

    goto :goto_100

    :cond_ff
    :goto_ff
    const/4 v1, 0x1

    .line 393
    :cond_100
    :goto_100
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

    if-eqz v5, :cond_123

    .line 397
    iget-object v2, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureRf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setVisibility(I)V

    move-object v2, v11

    goto :goto_176

    :cond_123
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

    if-eqz v8, :cond_166

    move-object v2, v11

    goto :goto_16a

    .line 404
    :cond_166
    invoke-static {v6}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v2

    .line 406
    :goto_16a
    invoke-direct/range {p0 .. p1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->pressureLeakFlicker(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    if-nez v12, :cond_176

    .line 408
    iget-object v6, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v6, v6, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureRf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 411
    :cond_176
    :goto_176
    iget-object v6, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v6, v6, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureRf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    sget-object v8, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;->TOP_RIGHT:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;

    invoke-virtual {v6, v8, v2, v1, v5}, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;->setTirePressValue(Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;Ljava/lang/String;ZZ)V

    .line 413
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTirePressureAbnormal()Z

    move-result v1

    if-nez v1, :cond_1a0

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTireLowBattery()Z

    move-result v1

    if-nez v1, :cond_1a0

    .line 414
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTireLeak()Z

    move-result v1

    if-nez v1, :cond_1a0

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBSensor()Z

    move-result v1

    if-nez v1, :cond_1a0

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLbInvalid()Z

    move-result v1

    if-eqz v1, :cond_19e

    goto :goto_1a0

    :cond_19e
    move v1, v7

    goto :goto_1a1

    :cond_1a0
    :goto_1a0
    const/4 v1, 0x1

    .line 415
    :goto_1a1
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v2

    if-eqz v2, :cond_1b3

    if-nez v1, :cond_1b2

    .line 416
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLbNotLearn()Z

    move-result v1

    if-eqz v1, :cond_1b0

    goto :goto_1b2

    :cond_1b0
    move v1, v7

    goto :goto_1b3

    :cond_1b2
    :goto_1b2
    const/4 v1, 0x1

    .line 419
    :cond_1b3
    :goto_1b3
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

    if-eqz v2, :cond_1d6

    .line 423
    iget-object v3, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v3, v3, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureLb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setVisibility(I)V

    move-object v3, v11

    goto :goto_229

    :cond_1d6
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

    if-eqz v6, :cond_219

    move-object v3, v11

    goto :goto_21d

    .line 430
    :cond_219
    invoke-static {v5}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v3

    .line 432
    :goto_21d
    invoke-direct/range {p0 .. p1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->pressureLeakFlicker(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    if-nez v8, :cond_229

    .line 434
    iget-object v5, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v5, v5, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureLb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 437
    :cond_229
    :goto_229
    iget-object v5, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v5, v5, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureLb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    sget-object v6, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;->BOTTOM_LEFT:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;

    invoke-virtual {v5, v6, v3, v1, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;->setTirePressValue(Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;Ljava/lang/String;ZZ)V

    .line 439
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTirePressureAbnormal()Z

    move-result v1

    if-nez v1, :cond_253

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTireLowBattery()Z

    move-result v1

    if-nez v1, :cond_253

    .line 440
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTireLeak()Z

    move-result v1

    if-nez v1, :cond_253

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBSensor()Z

    move-result v1

    if-nez v1, :cond_253

    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRbInvalid()Z

    move-result v1

    if-eqz v1, :cond_251

    goto :goto_253

    :cond_251
    move v1, v7

    goto :goto_254

    :cond_253
    :goto_253
    const/4 v1, 0x1

    .line 441
    :goto_254
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v2

    if-eqz v2, :cond_267

    if-nez v1, :cond_265

    .line 442
    invoke-virtual/range {p1 .. p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRbNotLearn()Z

    move-result v1

    if-eqz v1, :cond_263

    goto :goto_265

    :cond_263
    move v6, v7

    goto :goto_266

    :cond_265
    :goto_265
    const/4 v6, 0x1

    :goto_266
    move v1, v6

    .line 445
    :cond_267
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

    if-eqz v3, :cond_291

    .line 449
    iget-object v3, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v3, v3, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureRb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_2e4

    :cond_291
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

    if-eqz v5, :cond_2d3

    goto :goto_2d8

    .line 456
    :cond_2d3
    invoke-static {v3}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v3

    move-object v11, v3

    .line 458
    :goto_2d8
    invoke-direct/range {p0 .. p1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->pressureLeakFlicker(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    if-nez v6, :cond_2e4

    .line 460
    iget-object v3, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v3, v3, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureRb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 463
    :cond_2e4
    :goto_2e4
    iget-object v3, v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v3, v3, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tirepressureRb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    sget-object v4, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;->BOTTOM_RIGHT:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;

    invoke-virtual {v3, v4, v11, v1, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;->setTirePressValue(Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;Ljava/lang/String;ZZ)V

    return-void
.end method

.method public showTireTemp(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 14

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

    if-eqz v4, :cond_26

    .line 304
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempLf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setVisibility(I)V

    move-object v0, v7

    move v9, v8

    goto :goto_46

    .line 307
    :cond_26
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTireTempAbnormal()Z

    move-result v9

    if-nez v9, :cond_35

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTempInvalid()Z

    move-result v9

    if-eqz v9, :cond_33

    goto :goto_35

    :cond_33
    move v9, v8

    goto :goto_36

    :cond_35
    :goto_35
    move v9, v6

    .line 308
    :goto_36
    iget-object v10, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v10, v10, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempLf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    if-eqz v9, :cond_3e

    move v11, v8

    goto :goto_3f

    :cond_3e
    move v11, v5

    :goto_3f
    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 309
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 311
    :goto_46
    iget-object v10, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v10, v10, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempLf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    sget-object v11, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;->TOP_LEFT:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;

    invoke-virtual {v10, v11, v0, v9, v4}, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;->setTireTempValue(Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;Ljava/lang/String;ZZ)V

    .line 315
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRfTPMSTimeOut()Z

    move-result v0

    if-eqz v0, :cond_5f

    .line 317
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempRf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setVisibility(I)V

    move-object v1, v7

    move v4, v8

    goto :goto_7f

    .line 320
    :cond_5f
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTireTempAbnormal()Z

    move-result v4

    if-nez v4, :cond_6e

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTempInvalid()Z

    move-result v4

    if-eqz v4, :cond_6c

    goto :goto_6e

    :cond_6c
    move v4, v8

    goto :goto_6f

    :cond_6e
    :goto_6e
    move v4, v6

    .line 321
    :goto_6f
    iget-object v9, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v9, v9, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempRf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    if-eqz v4, :cond_77

    move v10, v8

    goto :goto_78

    :cond_77
    move v10, v5

    :goto_78
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 322
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    .line 324
    :goto_7f
    iget-object v9, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v9, v9, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempRf:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    sget-object v10, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;->TOP_RIGHT:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;

    invoke-virtual {v9, v10, v1, v4, v0}, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;->setTireTempValue(Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;Ljava/lang/String;ZZ)V

    .line 327
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLbTPMSTimeOut()Z

    move-result v0

    if-eqz v0, :cond_98

    .line 329
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempLb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setVisibility(I)V

    move-object v2, v7

    move v1, v8

    goto :goto_b8

    .line 332
    :cond_98
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTireTempAbnormal()Z

    move-result v1

    if-nez v1, :cond_a7

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTempInvalid()Z

    move-result v1

    if-eqz v1, :cond_a5

    goto :goto_a7

    :cond_a5
    move v1, v8

    goto :goto_a8

    :cond_a7
    :goto_a7
    move v1, v6

    .line 333
    :goto_a8
    iget-object v4, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v4, v4, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempLb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    if-eqz v1, :cond_b0

    move v9, v8

    goto :goto_b1

    :cond_b0
    move v9, v5

    :goto_b1
    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 334
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    .line 336
    :goto_b8
    iget-object v4, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v4, v4, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempLb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    sget-object v9, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;->BOTTOM_LEFT:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;

    invoke-virtual {v4, v9, v2, v1, v0}, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;->setTireTempValue(Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;Ljava/lang/String;ZZ)V

    .line 339
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRbTPMSTimeOut()Z

    move-result v0

    if-eqz v0, :cond_cf

    .line 341
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempRb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    invoke-virtual {p1, v8}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_ec

    .line 344
    :cond_cf
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTireTempAbnormal()Z

    move-result v1

    if-nez v1, :cond_dd

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTempInvalid()Z

    move-result p1

    if-eqz p1, :cond_dc

    goto :goto_dd

    :cond_dc
    move v6, v8

    .line 345
    :cond_dd
    :goto_dd
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempRb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    if-eqz v6, :cond_e4

    move v5, v8

    :cond_e4
    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 346
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    move v8, v6

    .line 348
    :goto_ec
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tiretempRb:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;

    sget-object v1, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;->BOTTOM_RIGHT:Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;

    invoke-virtual {p1, v1, v7, v8, v0}, Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView;->setTireTempValue(Lcom/hozonauto/multiwindow/map/nav/fault/TirePressureAndTempTextView$AREA;Ljava/lang/String;ZZ)V

    return-void
.end method

.method public showTireWarnPic(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 6

    .line 172
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTirePressureAbnormal()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_2f

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTireTempAbnormal()Z

    move-result v0

    if-nez v0, :cond_2f

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLFTireLowBattery()Z

    move-result v0

    if-nez v0, :cond_2f

    .line 173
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
    move v0, v1

    goto :goto_30

    :cond_2f
    :goto_2f
    move v0, v2

    .line 174
    :goto_30
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v3

    if-eqz v3, :cond_42

    if-nez v0, :cond_41

    .line 175
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLfNotLearn()Z

    move-result v0

    if-eqz v0, :cond_3f

    goto :goto_41

    :cond_3f
    move v0, v1

    goto :goto_42

    :cond_41
    :goto_41
    move v0, v2

    .line 177
    :cond_42
    :goto_42
    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v3, v3, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tireAbnormalLf:Landroid/widget/ImageView;

    invoke-direct {p0, v3, v0}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->setTireAbnormalState(Landroid/widget/ImageView;Z)V

    .line 179
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTirePressureAbnormal()Z

    move-result v0

    if-nez v0, :cond_76

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTireTempAbnormal()Z

    move-result v0

    if-nez v0, :cond_76

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTireLowBattery()Z

    move-result v0

    if-nez v0, :cond_76

    .line 180
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTireLeak()Z

    move-result v0

    if-nez v0, :cond_76

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFSensor()Z

    move-result v0

    if-nez v0, :cond_76

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRfInvalid()Z

    move-result v0

    if-nez v0, :cond_76

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRFTempInvalid()Z

    move-result v0

    if-eqz v0, :cond_74

    goto :goto_76

    :cond_74
    move v0, v1

    goto :goto_77

    :cond_76
    :goto_76
    move v0, v2

    .line 181
    :goto_77
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v3

    if-eqz v3, :cond_89

    if-nez v0, :cond_88

    .line 182
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRfNotLearn()Z

    move-result v0

    if-eqz v0, :cond_86

    goto :goto_88

    :cond_86
    move v0, v1

    goto :goto_89

    :cond_88
    :goto_88
    move v0, v2

    .line 184
    :cond_89
    :goto_89
    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v3, v3, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tireAbnormalRf:Landroid/widget/ImageView;

    invoke-direct {p0, v3, v0}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->setTireAbnormalState(Landroid/widget/ImageView;Z)V

    .line 186
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTirePressureAbnormal()Z

    move-result v0

    if-nez v0, :cond_bd

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTireTempAbnormal()Z

    move-result v0

    if-nez v0, :cond_bd

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTireLowBattery()Z

    move-result v0

    if-nez v0, :cond_bd

    .line 187
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTireLeak()Z

    move-result v0

    if-nez v0, :cond_bd

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBSensor()Z

    move-result v0

    if-nez v0, :cond_bd

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLbInvalid()Z

    move-result v0

    if-nez v0, :cond_bd

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLBTempInvalid()Z

    move-result v0

    if-eqz v0, :cond_bb

    goto :goto_bd

    :cond_bb
    move v0, v1

    goto :goto_be

    :cond_bd
    :goto_bd
    move v0, v2

    .line 188
    :goto_be
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v3

    if-eqz v3, :cond_d0

    if-nez v0, :cond_cf

    .line 189
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isLbNotLearn()Z

    move-result v0

    if-eqz v0, :cond_cd

    goto :goto_cf

    :cond_cd
    move v0, v1

    goto :goto_d0

    :cond_cf
    :goto_cf
    move v0, v2

    .line 191
    :cond_d0
    :goto_d0
    iget-object v3, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object v3, v3, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tireAbnormalLb:Landroid/widget/ImageView;

    invoke-direct {p0, v3, v0}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->setTireAbnormalState(Landroid/widget/ImageView;Z)V

    .line 193
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTirePressureAbnormal()Z

    move-result v0

    if-nez v0, :cond_104

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTireTempAbnormal()Z

    move-result v0

    if-nez v0, :cond_104

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTireLowBattery()Z

    move-result v0

    if-nez v0, :cond_104

    .line 194
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTireLeak()Z

    move-result v0

    if-nez v0, :cond_104

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBSensor()Z

    move-result v0

    if-nez v0, :cond_104

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRbInvalid()Z

    move-result v0

    if-nez v0, :cond_104

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRBTempInvalid()Z

    move-result v0

    if-eqz v0, :cond_102

    goto :goto_104

    :cond_102
    move v0, v1

    goto :goto_105

    :cond_104
    :goto_104
    move v0, v2

    .line 195
    :goto_105
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v3

    if-eqz v3, :cond_115

    if-nez v0, :cond_113

    .line 196
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->isRbNotLearn()Z

    move-result p1

    if-eqz p1, :cond_114

    :cond_113
    move v1, v2

    :cond_114
    move v0, v1

    .line 198
    :cond_115
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->dockCardCarstatusRightBinding:Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/DockCardCarstatusRightBinding;->tireAbnormalRb:Landroid/widget/ImageView;

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->setTireAbnormalState(Landroid/widget/ImageView;Z)V

    return-void
.end method

.method public updateCarCoverStatus(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 4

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
    .registers 4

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
    .registers 4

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
    .registers 4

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
    .registers 4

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
    .registers 4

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

    if-eqz v0, :cond_31

    return-void

    .line 595
    :cond_31
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isTbtShow:Z

    .line 596
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp41()Z

    move-result p1

    if-eqz p1, :cond_3d

    .line 597
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->updateEP40UI()V

    goto :goto_49

    .line 598
    :cond_3d
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result p1

    if-eqz p1, :cond_49

    const/4 p1, 0x1

    .line 599
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->isBigCard:Z

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->updateEP32UI(ZZ)V

    :cond_49
    :goto_49
    return-void
.end method
