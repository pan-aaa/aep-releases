.class public Lcom/hozonauto/multiwindow/MainActivity;
.super Landroidx/fragment/app/FragmentActivity;
.source "MainActivity.java"

# interfaces
.implements Lcom/unity3d/player/IUnityPlayerLifecycleEvents;
.implements Lcom/android/car/unity/callback/UnityMsgChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/MainActivity$AddWidgetBroadcastReceiver;
    }
.end annotation


# instance fields
.field CompasswidgetContainerLayout:Landroid/widget/FrameLayout;

.field RacewidgetContainerLayout:Landroid/widget/FrameLayout;

.field private activeStateChangedReceiver:Lcom/hozonauto/multiwindow/ActiveStateChangedReceiver;

.field private addWidgetReceiver:Lcom/hozonauto/multiwindow/MainActivity$AddWidgetBroadcastReceiver;

.field private apa_entry_image:Landroid/widget/ImageView;

.field private apa_entry_root_layout:Landroid/widget/RelativeLayout;

.field private bigCardInActiveView:Landroid/view/View;

.field cardLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

.field clWidgetButtonLayout:Landroidx/constraintlayout/widget/ConstraintLayout;

.field compassCardSrollLayout:Landroid/widget/FrameLayout;

.field private configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

.field private copilotPrimaryShowingContentObserver:Landroid/database/ContentObserver;

.field dockCardPageWhenBecomeBig:I

.field dockCardScrollLayout:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

.field faultBigCardLayout:Landroid/widget/FrameLayout;

.field public fault_root_layout:Landroid/widget/FrameLayout;

.field private handlerCenterView:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

.field hideMultiWindowReceiver:Landroid/content/BroadcastReceiver;

.field private ignore_btn:Lcom/hozonauto/widget/btn/ContainerButton;

.field private isBigCardSize:Z

.field private isFromEvent:Z

.field private mAdasView:Landroid/widget/FrameLayout;

.field private mDockCardViewpager:Landroidx/viewpager2/widget/ViewPager2;

.field private mIndicatorView:Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;

.field private mIvDriveMode:Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView;

.field private mMultiSysTimeView:Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;

.field private mRegisterReceiver:Z

.field private mSplitStateReceiver:Lcom/hozonauto/commonbase/split/SplitReceiver;

.field private mSrUnityDataCall:Lcom/hozonauto/bridge/MultiWindowCallback;

.field private mTbtSmallCardLayout:Landroid/widget/FrameLayout;

.field public mUnityContainer:Landroid/widget/FrameLayout;

.field private mUnityFrameBg:Landroid/widget/FrameLayout;

.field private mWidgetButtonManager:Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;

.field mediaCardSrollLayout:Landroid/widget/FrameLayout;

.field mediaContainerLayout:Landroid/widget/LinearLayout;

.field private mediaHolder:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

.field mediaView:Landroid/view/View;

.field raceCardSrollLayout:Landroid/widget/FrameLayout;

.field serviceConnection:Landroid/content/ServiceConnection;

.field private showFaultCard:Z

.field private showIgnore:Z

.field private showSmallCard:Z

.field private smallCardInActiveView:Landroid/view/View;

.field smallFaultCardView:Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;

.field splitAction:Ljava/lang/String;

.field private splitFloatView:Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;

.field splitReceiver:Landroid/content/BroadcastReceiver;

.field public splitScreen:Lcom/hozonauto/splitscreenservice/ISplitScreenService;

.field srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

.field tbtBigCardLayout:Landroid/widget/FrameLayout;

.field private themeConstraintLayout:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

.field private valet_park_text:Landroid/widget/TextView;

.field vcWidgetButtonLayout:Landroid/widget/FrameLayout;

.field widgetContainerLayout:Landroid/widget/LinearLayout;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 110
    invoke-direct {p0}, Landroidx/fragment/app/FragmentActivity;-><init>()V

    const/4 v0, 0x0

    .line 122
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->showFaultCard:Z

    .line 123
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->showIgnore:Z

    .line 124
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->showSmallCard:Z

    const/4 v1, 0x1

    .line 125
    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/MainActivity;->isBigCardSize:Z

    .line 129
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->mRegisterReceiver:Z

    .line 149
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->isFromEvent:Z

    .line 496
    new-instance v0, Lcom/hozonauto/multiwindow/MainActivity$3;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/MainActivity$3;-><init>(Lcom/hozonauto/multiwindow/MainActivity;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->hideMultiWindowReceiver:Landroid/content/BroadcastReceiver;

    .line 534
    new-instance v0, Lcom/hozonauto/multiwindow/MainActivity$4;

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v0, p0, v1}, Lcom/hozonauto/multiwindow/MainActivity$4;-><init>(Lcom/hozonauto/multiwindow/MainActivity;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->copilotPrimaryShowingContentObserver:Landroid/database/ContentObserver;

    .line 820
    new-instance v0, Lcom/hozonauto/multiwindow/MainActivity$7;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/MainActivity$7;-><init>(Lcom/hozonauto/multiwindow/MainActivity;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->serviceConnection:Landroid/content/ServiceConnection;

    .line 840
    new-instance v0, Lcom/hozonauto/multiwindow/MainActivity$8;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/MainActivity$8;-><init>(Lcom/hozonauto/multiwindow/MainActivity;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->mSrUnityDataCall:Lcom/hozonauto/bridge/MultiWindowCallback;

    const-string v0, "com.hozon.splitAction"

    .line 874
    iput-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->splitAction:Ljava/lang/String;

    .line 876
    new-instance v0, Lcom/hozonauto/multiwindow/MainActivity$9;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/MainActivity$9;-><init>(Lcom/hozonauto/multiwindow/MainActivity;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->splitReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic access$002(Lcom/hozonauto/multiwindow/MainActivity;Z)Z
    .locals 0

    .line 110
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->mRegisterReceiver:Z

    return p1
.end method

.method static synthetic access$100(Lcom/hozonauto/multiwindow/MainActivity;)V
    .locals 0

    .line 110
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/MainActivity;->addWidget()V

    return-void
.end method

.method static synthetic access$1000(Lcom/hozonauto/multiwindow/MainActivity;)Z
    .locals 0

    .line 110
    iget-boolean p0, p0, Lcom/hozonauto/multiwindow/MainActivity;->showIgnore:Z

    return p0
.end method

.method static synthetic access$1002(Lcom/hozonauto/multiwindow/MainActivity;Z)Z
    .locals 0

    .line 110
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->showIgnore:Z

    return p1
.end method

.method static synthetic access$1102(Lcom/hozonauto/multiwindow/MainActivity;Z)Z
    .locals 0

    .line 110
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->showSmallCard:Z

    return p1
.end method

.method static synthetic access$1200(Lcom/hozonauto/multiwindow/MainActivity;)Z
    .locals 0

    .line 110
    iget-boolean p0, p0, Lcom/hozonauto/multiwindow/MainActivity;->showFaultCard:Z

    return p0
.end method

.method static synthetic access$1300(Lcom/hozonauto/multiwindow/MainActivity;ZZ)V
    .locals 0

    .line 110
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/multiwindow/MainActivity;->updateFaultState(ZZ)V

    return-void
.end method

.method static synthetic access$200(Lcom/hozonauto/multiwindow/MainActivity;)Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;
    .locals 0

    .line 110
    iget-object p0, p0, Lcom/hozonauto/multiwindow/MainActivity;->mIndicatorView:Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;

    return-object p0
.end method

.method static synthetic access$400(Lcom/hozonauto/multiwindow/MainActivity;Z)V
    .locals 0

    .line 110
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/MainActivity;->updateSplitFloatView(Z)V

    return-void
.end method

.method static synthetic access$500(Lcom/hozonauto/multiwindow/MainActivity;)Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;
    .locals 0

    .line 110
    iget-object p0, p0, Lcom/hozonauto/multiwindow/MainActivity;->mMultiSysTimeView:Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;

    return-object p0
.end method

.method static synthetic access$502(Lcom/hozonauto/multiwindow/MainActivity;Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;)Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;
    .locals 0

    .line 110
    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->mMultiSysTimeView:Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;

    return-object p1
.end method

.method static synthetic access$600(Lcom/hozonauto/multiwindow/MainActivity;)V
    .locals 0

    .line 110
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/MainActivity;->bindSplitService()V

    return-void
.end method

.method static synthetic access$700(Lcom/hozonauto/multiwindow/MainActivity;Ljava/lang/String;)V
    .locals 0

    .line 110
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/MainActivity;->checkActive(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$802(Lcom/hozonauto/multiwindow/MainActivity;Z)Z
    .locals 0

    .line 110
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->isBigCardSize:Z

    return p1
.end method

.method static synthetic access$900(Lcom/hozonauto/multiwindow/MainActivity;)Lcom/hozonauto/widget/btn/ContainerButton;
    .locals 0

    .line 110
    iget-object p0, p0, Lcom/hozonauto/multiwindow/MainActivity;->ignore_btn:Lcom/hozonauto/widget/btn/ContainerButton;

    return-object p0
.end method

.method private activeStateListener()V
    .locals 5

    const/4 v0, 0x0

    const-string v1, "persist.hozon.car.activation"

    .line 1305
    invoke-static {p0, v1, v0}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->getBoolean(Landroid/content/Context;Ljava/lang/String;Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    .line 1306
    iget-object v2, p0, Lcom/hozonauto/multiwindow/MainActivity;->mIndicatorView:Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;

    const/16 v3, 0x8

    if-eqz v2, :cond_1

    if-eqz v1, :cond_0

    move v4, v0

    goto :goto_0

    :cond_0
    move v4, v3

    .line 1307
    :goto_0
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 1309
    :cond_1
    iget-object v2, p0, Lcom/hozonauto/multiwindow/MainActivity;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    if-eqz v2, :cond_2

    .line 1310
    invoke-virtual {v2}, Landroid/widget/RelativeLayout;->requestLayout()V

    .line 1313
    :cond_2
    iget-object v2, p0, Lcom/hozonauto/multiwindow/MainActivity;->handlerCenterView:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    if-eqz v2, :cond_4

    if-eqz v1, :cond_3

    goto :goto_1

    :cond_3
    move v0, v3

    .line 1314
    :goto_1
    invoke-virtual {v2, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 1316
    :cond_4
    invoke-direct {p0, v1}, Lcom/hozonauto/multiwindow/MainActivity;->setIsActivity(Z)V

    return-void
.end method

.method private addApaEntryClickAction()V
    .locals 2

    .line 432
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->valet_park_text:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 433
    new-instance v1, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$8Z6w81Jw8TpgpGRF3er7jXTmj_0;

    invoke-direct {v1, p0}, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$8Z6w81Jw8TpgpGRF3er7jXTmj_0;-><init>(Lcom/hozonauto/multiwindow/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 439
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->apa_entry_image:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    .line 440
    new-instance v1, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$0I_lz8dd-TnCl-bWcf9FUyKtR-s;

    invoke-direct {v1, p0}, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$0I_lz8dd-TnCl-bWcf9FUyKtR-s;-><init>(Lcom/hozonauto/multiwindow/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1
    return-void
.end method

.method private addWidget()V
    .locals 7

    .line 177
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->getInstance()Lcom/hozonauto/netahome/dockcard/DockCardHelper;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity;->mDockCardViewpager:Landroidx/viewpager2/widget/ViewPager2;

    invoke-virtual {v0, v1, p0}, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->init(Landroidx/viewpager2/widget/ViewPager2;Landroid/content/Context;)V

    .line 178
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isParallelOutlet()Z

    move-result v0

    if-nez v0, :cond_0

    .line 179
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->getInstance()Lcom/hozonauto/netahome/dockcard/DockCardHelper;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/multiwindow/MainActivity;->CompasswidgetContainerLayout:Landroid/widget/FrameLayout;

    iget-object v3, p0, Lcom/hozonauto/multiwindow/MainActivity;->RacewidgetContainerLayout:Landroid/widget/FrameLayout;

    iget-object v4, p0, Lcom/hozonauto/multiwindow/MainActivity;->vcWidgetButtonLayout:Landroid/widget/FrameLayout;

    iget-object v5, p0, Lcom/hozonauto/multiwindow/MainActivity;->raceCardSrollLayout:Landroid/widget/FrameLayout;

    iget-object v6, p0, Lcom/hozonauto/multiwindow/MainActivity;->compassCardSrollLayout:Landroid/widget/FrameLayout;

    invoke-virtual/range {v1 .. v6}, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->addWidget(Landroid/view/ViewGroup;Landroid/view/ViewGroup;Landroid/view/ViewGroup;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V

    :cond_0
    return-void
.end method

.method private bindSplitService()V
    .locals 4

    .line 777
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 778
    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.hozonauto.splitscreenmanager"

    const-string v3, "com.hozonauto.splitscreenmanager.SplitScreenManagerService"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 780
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 781
    iget-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity;->serviceConnection:Landroid/content/ServiceConnection;

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Landroid/app/Activity;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v0

    .line 782
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bind splitscreenservice ret="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "zzy"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private checkActive(Ljava/lang/String;)V
    .locals 5

    .line 740
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/MainActivity;->isActive()Z

    move-result v0

    .line 741
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "checkActive activated="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", reason="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "MultiMainActivity"

    invoke-static {v1, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    const/16 v1, 0x8

    if-eqz v0, :cond_0

    .line 743
    iget-object v2, p0, Lcom/hozonauto/multiwindow/MainActivity;->smallCardInActiveView:Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 744
    iget-object v2, p0, Lcom/hozonauto/multiwindow/MainActivity;->smallCardInActiveView:Landroid/view/View;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 745
    iget-object v2, p0, Lcom/hozonauto/multiwindow/MainActivity;->bigCardInActiveView:Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 746
    iget-object v2, p0, Lcom/hozonauto/multiwindow/MainActivity;->bigCardInActiveView:Landroid/view/View;

    invoke-virtual {v2, v3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 748
    iget-object v2, p0, Lcom/hozonauto/multiwindow/MainActivity;->mediaView:Landroid/view/View;

    if-eqz v2, :cond_3

    .line 749
    invoke-virtual {v2, p1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 752
    :cond_0
    iget-object v2, p0, Lcom/hozonauto/multiwindow/MainActivity;->mediaView:Landroid/view/View;

    if-eqz v2, :cond_1

    .line 753
    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 756
    :cond_1
    iget-object v2, p0, Lcom/hozonauto/multiwindow/MainActivity;->smallCardInActiveView:Landroid/view/View;

    invoke-virtual {v2, p1}, Landroid/view/View;->setVisibility(I)V

    .line 757
    iget-object v2, p0, Lcom/hozonauto/multiwindow/MainActivity;->smallCardInActiveView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x1

    if-nez v2, :cond_2

    .line 758
    iget-object v2, p0, Lcom/hozonauto/multiwindow/MainActivity;->smallCardInActiveView:Landroid/view/View;

    new-instance v4, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$8vXcXp7MKEGT9MImWndMYBV35rw;

    invoke-direct {v4, p0}, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$8vXcXp7MKEGT9MImWndMYBV35rw;-><init>(Lcom/hozonauto/multiwindow/MainActivity;)V

    invoke-virtual {v2, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 759
    iget-object v2, p0, Lcom/hozonauto/multiwindow/MainActivity;->smallCardInActiveView:Landroid/view/View;

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 761
    :cond_2
    iget-object v2, p0, Lcom/hozonauto/multiwindow/MainActivity;->bigCardInActiveView:Landroid/view/View;

    invoke-virtual {v2, p1}, Landroid/view/View;->setVisibility(I)V

    .line 762
    iget-object v2, p0, Lcom/hozonauto/multiwindow/MainActivity;->bigCardInActiveView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_3

    .line 763
    iget-object v2, p0, Lcom/hozonauto/multiwindow/MainActivity;->bigCardInActiveView:Landroid/view/View;

    new-instance v4, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$xcbjuVGsuxZyYCp2nTKpxtfenJA;

    invoke-direct {v4, p0}, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$xcbjuVGsuxZyYCp2nTKpxtfenJA;-><init>(Lcom/hozonauto/multiwindow/MainActivity;)V

    invoke-virtual {v2, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 764
    iget-object v2, p0, Lcom/hozonauto/multiwindow/MainActivity;->bigCardInActiveView:Landroid/view/View;

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 767
    :cond_3
    :goto_0
    iget-object v2, p0, Lcom/hozonauto/multiwindow/MainActivity;->mIndicatorView:Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;

    if-eqz v2, :cond_5

    if-eqz v0, :cond_4

    move v3, p1

    goto :goto_1

    :cond_4
    move v3, v1

    .line 768
    :goto_1
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 770
    :cond_5
    iget-object v2, p0, Lcom/hozonauto/multiwindow/MainActivity;->handlerCenterView:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    if-eqz v2, :cond_7

    if-eqz v0, :cond_6

    goto :goto_2

    :cond_6
    move p1, v1

    .line 771
    :goto_2
    invoke-virtual {v2, p1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 773
    :cond_7
    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/MainActivity;->setIsActivity(Z)V

    return-void
.end method

.method private checkAndRequestPermission()V
    .locals 18

    move-object/from16 v0, p0

    const-string v1, "user"

    .line 1077
    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/UserManager;

    .line 1078
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x17

    if-le v2, v3, :cond_2

    if-nez v1, :cond_0

    goto :goto_0

    .line 1081
    :cond_0
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->getInstance()Lcom/hozonauto/commonbase/utils/XNMmkvUtils;

    move-result-object v1

    const/4 v2, 0x0

    const-string v3, "key_app_permission_status"

    invoke-virtual {v1, v3, v2}, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    :cond_1
    const-string v2, "android.permission.RECORD_AUDIO"

    const-string v3, "android.permission.READ_EXTERNAL_STORAGE"

    const-string v4, "android.permission.WRITE_EXTERNAL_STORAGE"

    const-string v5, "android.permission.CAMERA"

    const-string v6, "android.permission.READ_PHONE_STATE"

    const-string v7, "android.permission.CALL_PHONE"

    const-string v8, "android.permission.READ_CALL_LOG"

    const-string v9, "android.permission.WRITE_CALL_LOG"

    const-string v10, "android.permission.PROCESS_OUTGOING_CALLS"

    const-string v11, "android.permission.USE_SIP"

    const-string v12, "android.permission.READ_CONTACTS"

    const-string v13, "android.permission.WRITE_CONTACTS"

    const-string v14, "android.permission.GET_ACCOUNTS"

    const-string v15, "android.permission.SEND_SMS"

    const-string v16, "android.permission.RECEIVE_SMS"

    const-string v17, "android.permission.READ_SMS"

    .line 1084
    filled-new-array/range {v2 .. v17}, [Ljava/lang/String;

    move-result-object v1

    .line 1109
    new-instance v2, Lcom/hozonauto/multiwindow/MainActivity$13;

    invoke-direct {v2, v0}, Lcom/hozonauto/multiwindow/MainActivity$13;-><init>(Lcom/hozonauto/multiwindow/MainActivity;)V

    new-instance v3, Lcom/tbruyelle/rxpermissions2/RxPermissions;

    invoke-direct {v3, v0}, Lcom/tbruyelle/rxpermissions2/RxPermissions;-><init>(Landroidx/fragment/app/FragmentActivity;)V

    .line 1128
    invoke-static {}, Lme/jessyan/rxerrorhandler/core/RxErrorHandler;->builder()Lme/jessyan/rxerrorhandler/core/RxErrorHandler$Builder;

    move-result-object v4

    .line 1129
    invoke-virtual {v4, v0}, Lme/jessyan/rxerrorhandler/core/RxErrorHandler$Builder;->with(Landroid/content/Context;)Lme/jessyan/rxerrorhandler/core/RxErrorHandler$Builder;

    move-result-object v4

    sget-object v5, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$RNsK75ZG8niyJfHJTEblg5A35QI;->INSTANCE:Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$RNsK75ZG8niyJfHJTEblg5A35QI;

    .line 1130
    invoke-virtual {v4, v5}, Lme/jessyan/rxerrorhandler/core/RxErrorHandler$Builder;->responseErrorListener(Lme/jessyan/rxerrorhandler/handler/listener/ResponseErrorListener;)Lme/jessyan/rxerrorhandler/core/RxErrorHandler$Builder;

    move-result-object v4

    .line 1131
    invoke-virtual {v4}, Lme/jessyan/rxerrorhandler/core/RxErrorHandler$Builder;->build()Lme/jessyan/rxerrorhandler/core/RxErrorHandler;

    move-result-object v4

    .line 1109
    invoke-static {v2, v3, v4, v1}, Lcom/hozonauto/commonbase/utils/PermissionUtil;->requestPermission(Lcom/hozonauto/commonbase/utils/PermissionUtil$RequestPermission;Lcom/tbruyelle/rxpermissions2/RxPermissions;Lme/jessyan/rxerrorhandler/core/RxErrorHandler;[Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private dealApaEntryUI(II)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p2, v1, :cond_1

    .line 405
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->apa_entry_root_layout:Landroid/widget/RelativeLayout;

    if-eqz p1, :cond_0

    .line 406
    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 408
    :cond_0
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->valet_park_text:Landroid/widget/TextView;

    if-eqz p1, :cond_4

    .line 409
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    :cond_1
    const/4 p2, 0x4

    if-nez p1, :cond_3

    .line 413
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->apa_entry_root_layout:Landroid/widget/RelativeLayout;

    if-eqz p1, :cond_2

    .line 414
    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 416
    :cond_2
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->valet_park_text:Landroid/widget/TextView;

    if-eqz p1, :cond_4

    .line 417
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 420
    :cond_3
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->apa_entry_root_layout:Landroid/widget/RelativeLayout;

    if-eqz p1, :cond_4

    .line 421
    invoke-virtual {p1, p2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    :cond_4
    :goto_0
    return-void
.end method

.method private executeClickApaEntry(I)V
    .locals 6

    .line 455
    :try_start_0
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    .line 456
    invoke-static {}, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;->getInstance()Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;->checkIsBind()Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const-string v2, "MultiMainActivity"

    if-eqz v1, :cond_2

    .line 458
    :try_start_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "executeClickApaEntry is Bind>>>>type="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 459
    invoke-static {}, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;->getInstance()Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;->getiAidlInterface()Lcom/hozonauto/panoramic/IAidlInterface;

    move-result-object v1

    const/4 v3, 0x6

    const/4 v4, 0x1

    if-ne p1, v4, :cond_0

    const/4 v5, 0x7

    goto :goto_0

    :cond_0
    move v5, v4

    :goto_0
    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    :goto_1
    invoke-interface {v1, v0, v3, v5, v4}, Lcom/hozonauto/panoramic/IAidlInterface;->openAppExtra(IIIZ)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_0
    move-exception p1

    :try_start_2
    const-string v0, "executeClickApaEntry()>>>>>>\u8c03\u7528\u6cca\u8f66aidl\u51fa\u9519"

    .line 461
    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 462
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    goto :goto_2

    :cond_2
    const-string v1, "executeClickApaEntry is unBind>>>>start to bind"

    .line 465
    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 466
    invoke-static {}, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;->getInstance()Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;

    move-result-object v1

    new-instance v2, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$gbsXifsIHMKI-NnFxHJ3qDGCWGg;

    invoke-direct {v2, p1, v0}, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$gbsXifsIHMKI-NnFxHJ3qDGCWGg;-><init>(II)V

    invoke-virtual {v1, v2}, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;->bindAccountService(Lcom/hozonauto/multiwindow/service/PanoramicServiceManager$PanoramicCallback;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_2

    :catch_1
    move-exception p1

    .line 477
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_2
    return-void
.end method

.method private initRightFaultView()V
    .locals 4

    const v0, 0x7f090138

    .line 951
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->fault_root_layout:Landroid/widget/FrameLayout;

    new-instance v0, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x32

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x5a

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    const/16 v2, 0x230

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    sget-boolean v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sAdasAlwaysOn:Z

    if-eqz v1, :ss_adas_initial_off

    const v1, 0x7f070564

    goto :ss_adas_initial_apply

    :ss_adas_initial_off
    const v1, 0x7f070565

    :ss_adas_initial_apply
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/hozonauto/multiwindow/ui/ShortcutButtonIcons;->bind(Landroid/app/Activity;Landroid/widget/ImageView;I)V

    new-instance v1, Lcom/hozonauto/multiwindow/roadtest/AdasToggleClickListener;

    invoke-direct {v1, v0}, Lcom/hozonauto/multiwindow/roadtest/AdasToggleClickListener;-><init>(Landroid/widget/ImageView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity;->fault_root_layout:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x32

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0xd2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    const/16 v2, 0x230

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    sget-boolean v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNnpIconOn:Z

    invoke-static {v1}, Lcom/hozonauto/multiwindow/roadtest/SwapClickListener;->iconOf(Z)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lcom/hozonauto/multiwindow/ui/ShortcutButtonIcons;->bind(Landroid/app/Activity;Landroid/widget/ImageView;I)V

    new-instance v1, Lcom/hozonauto/multiwindow/roadtest/SwapClickListener;

    invoke-direct {v1}, Lcom/hozonauto/multiwindow/roadtest/SwapClickListener;-><init>()V

    invoke-virtual {v1, v0}, Lcom/hozonauto/multiwindow/roadtest/SwapClickListener;->attachBtn(Landroid/widget/ImageView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity;->fault_root_layout:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x32

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x14a

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    const/16 v2, 0x230

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    sget v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNamingMode:I

    invoke-static {v1}, Lcom/hozonauto/multiwindow/roadtest/NamingModeClickListener;->iconOfMode(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v1, 0x2

    invoke-static {p0, v0, v1}, Lcom/hozonauto/multiwindow/ui/ShortcutButtonIcons;->bind(Landroid/app/Activity;Landroid/widget/ImageView;I)V

    new-instance v1, Lcom/hozonauto/multiwindow/roadtest/NamingModeClickListener;

    invoke-direct {v1, v0}, Lcom/hozonauto/multiwindow/roadtest/NamingModeClickListener;-><init>(Landroid/widget/ImageView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity;->fault_root_layout:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x32

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x1c2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    const/16 v2, 0x230

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    sget-boolean v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sLccBandOn:Z

    invoke-static {v1}, Lcom/hozonauto/multiwindow/roadtest/LccBandClickListener;->iconOf(Z)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v1, 0x3

    invoke-static {p0, v0, v1}, Lcom/hozonauto/multiwindow/ui/ShortcutButtonIcons;->bind(Landroid/app/Activity;Landroid/widget/ImageView;I)V

    new-instance v1, Lcom/hozonauto/multiwindow/roadtest/LccBandClickListener;

    invoke-direct {v1, v0}, Lcom/hozonauto/multiwindow/roadtest/LccBandClickListener;-><init>(Landroid/widget/ImageView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity;->fault_root_layout:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    const v0, 0x7f090137

    .line 952
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;

    .line 953
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isFaultEnable()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 954
    new-instance v1, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;

    invoke-direct {v1, p0}, Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity;->smallFaultCardView:Lcom/hozonauto/multiwindow/map/nav/fault/SmallFaultCardView;

    .line 955
    iget-object v3, p0, Lcom/hozonauto/multiwindow/MainActivity;->faultBigCardLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 957
    iget-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity;->fault_root_layout:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    const v1, 0x7f090184

    .line 958
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/widget/btn/ContainerButton;

    iput-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity;->ignore_btn:Lcom/hozonauto/widget/btn/ContainerButton;

    .line 959
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isParallelOutlet()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 960
    iget-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity;->ignore_btn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x2

    .line 961
    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 962
    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 964
    :cond_0
    iget-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity;->ignore_btn:Lcom/hozonauto/widget/btn/ContainerButton;

    new-instance v3, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$-tOCegkRiqA7tCvoGRRv27Uvi_g;

    invoke-direct {v3, p0}, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$-tOCegkRiqA7tCvoGRRv27Uvi_g;-><init>(Lcom/hozonauto/multiwindow/MainActivity;)V

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 969
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp41()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 970
    iget-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {v1, v2}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->faultViewHide(Z)V

    .line 972
    :cond_1
    new-instance v1, Lcom/hozonauto/multiwindow/MainActivity$11;

    invoke-direct {v1, p0}, Lcom/hozonauto/multiwindow/MainActivity$11;-><init>(Lcom/hozonauto/multiwindow/MainActivity;)V

    invoke-virtual {v0, v1}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->setListener(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView$CardSizeChangeListener;)V

    .line 992
    invoke-static {}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->getInstance()Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;

    move-result-object v1

    new-instance v2, Lcom/hozonauto/multiwindow/MainActivity$12;

    invoke-direct {v2, p0}, Lcom/hozonauto/multiwindow/MainActivity$12;-><init>(Lcom/hozonauto/multiwindow/MainActivity;)V

    invoke-virtual {v1, v2}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->setFaultStateCallBack(Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoUtil$FaultStateCallBack;)V

    .line 1015
    iget-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity;->splitFloatView:Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;

    new-instance v2, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$5B28btp0Mgxyu6v5hcCEeXFDda4;

    invoke-direct {v2, p0, v0}, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$5B28btp0Mgxyu6v5hcCEeXFDda4;-><init>(Lcom/hozonauto/multiwindow/MainActivity;Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;)V

    invoke-virtual {v1, v2}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->addChangeListener(Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView$ViewVisibilityChangeListener;)V

    .line 1021
    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->getInstance()Lcom/hozonauto/maplibs/navi/manager/CardShowManager;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->updateFaultCardShow(Z)V

    goto :goto_0

    .line 1023
    :cond_2
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->fault_root_layout:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 1024
    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->getInstance()Lcom/hozonauto/maplibs/navi/manager/CardShowManager;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->updateFaultCardShow(Z)V

    :goto_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->fault_root_layout:Landroid/widget/FrameLayout;

    invoke-static {p0, v0}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->bind(Landroid/app/Activity;Landroid/widget/FrameLayout;)V

    return-void
.end method

.method private initSrEnvDebugUtil()V
    .locals 2

    .line 671
    invoke-static {}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->getInstance()Lcom/hozonauto/sr/util/SrEnvDebugUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->isEnvLogEnable()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 672
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->mMultiSysTimeView:Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;

    if-nez v0, :cond_0

    const v0, 0x7f0903ae

    .line 673
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewStub;

    invoke-virtual {v0}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->mMultiSysTimeView:Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;

    .line 675
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->mMultiSysTimeView:Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, v1}, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;->onTimeAction(ZZ)V

    .line 677
    :cond_1
    invoke-static {}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->getInstance()Lcom/hozonauto/sr/util/SrEnvDebugUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->registerReceiver()V

    .line 678
    invoke-static {}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->getInstance()Lcom/hozonauto/sr/util/SrEnvDebugUtil;

    move-result-object v0

    new-instance v1, Lcom/hozonauto/multiwindow/MainActivity$5;

    invoke-direct {v1, p0}, Lcom/hozonauto/multiwindow/MainActivity$5;-><init>(Lcom/hozonauto/multiwindow/MainActivity;)V

    invoke-virtual {v0, v1}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->setOnReceiveListener(Lcom/hozonauto/sr/util/SrEnvDebugUtil$OnReceiveListener;)V

    return-void
.end method

.method private initUnity()V
    .locals 7

    .line 909
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity;->mSrUnityDataCall:Lcom/hozonauto/bridge/MultiWindowCallback;

    const-string v2, "SR"

    invoke-virtual {v0, v2, v1}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->addClientCallback(Ljava/lang/String;Lcom/hozonauto/bridge/MultiWindowCallback;)V

    .line 910
    invoke-static {}, Lcom/android/car/unity/unity/UnityHelper;->getInstance()Lcom/android/car/unity/unity/UnityHelper;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/car/unity/unity/UnityHelper;->setUnityMsgChangeListener(Lcom/android/car/unity/callback/UnityMsgChangeListener;)V

    .line 911
    invoke-static {}, Lcom/hozonauto/sr/view/UnityViewHelper;->getInstance()Lcom/hozonauto/sr/view/UnityViewHelper;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/multiwindow/MainActivity;->mUnityContainer:Landroid/widget/FrameLayout;

    iget-object v3, p0, Lcom/hozonauto/multiwindow/MainActivity;->mUnityFrameBg:Landroid/widget/FrameLayout;

    new-instance v5, Lcom/hozonauto/multiwindow/MainActivity$10;

    invoke-direct {v5, p0}, Lcom/hozonauto/multiwindow/MainActivity$10;-><init>(Lcom/hozonauto/multiwindow/MainActivity;)V

    new-instance v6, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$LBp6wQGahoYTD4Xt5qMTgn8QI_o;

    invoke-direct {v6, p0}, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$LBp6wQGahoYTD4Xt5qMTgn8QI_o;-><init>(Lcom/hozonauto/multiwindow/MainActivity;)V

    move-object v4, p0

    invoke-virtual/range {v1 .. v6}, Lcom/hozonauto/sr/view/UnityViewHelper;->init(Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;Landroid/app/Activity;Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$SendCanSignalListener;Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$ApaCanSignalListener;)V

    return-void
.end method

.method private isActive()Z
    .locals 2

    const-string v0, "persist.hozon.car.activation"

    const/4 v1, 0x0

    .line 736
    invoke-static {p0, v0, v1}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->getBoolean(Landroid/content/Context;Ljava/lang/String;Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public static synthetic lambda$LBp6wQGahoYTD4Xt5qMTgn8QI_o(Lcom/hozonauto/multiwindow/MainActivity;Landroid/car/hardware/CarPropertyValue;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/MainActivity;->onApaCanSignalHandler(Landroid/car/hardware/CarPropertyValue;)V

    return-void
.end method

.method static synthetic lambda$checkAndRequestPermission$9(Landroid/content/Context;Ljava/lang/Throwable;)V
    .locals 0

    const-string p0, "MultiMainActivity"

    .line 1130
    invoke-static {p0, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->t(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic lambda$executeClickApaEntry$3(II)V
    .locals 5

    const-string v0, "MultiMainActivity"

    .line 468
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "executeClickApaEntry is bind>>>>type="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 469
    invoke-static {}, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;->getInstance()Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/service/PanoramicServiceManager;->getiAidlInterface()Lcom/hozonauto/panoramic/IAidlInterface;

    move-result-object v1

    const/4 v2, 0x6

    const/4 v3, 0x1

    if-ne p0, v3, :cond_0

    const/4 v4, 0x7

    goto :goto_0

    :cond_0
    move v4, v3

    :goto_0
    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    invoke-interface {v1, p1, v2, v4, v3}, Lcom/hozonauto/panoramic/IAidlInterface;->openAppExtra(IIIZ)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p0

    const-string p1, "executeClickApaEntry()>>>>>>\u8c03\u7528\u6cca\u8f66aidl\u51fa\u9519"

    .line 471
    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 472
    invoke-virtual {p0}, Landroid/os/RemoteException;->printStackTrace()V

    :goto_2
    return-void
.end method

.method public static synthetic lambda$orzhHrUvQ0_Hvx0Vn6jJ8rg2LDM(Lcom/hozonauto/multiwindow/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/MainActivity;->activeStateListener()V

    return-void
.end method

.method private onApaCanSignalHandler(Landroid/car/hardware/CarPropertyValue;)V
    .locals 1

    .line 368
    invoke-static {}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->isOrin()Z

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "MultiMainActivity"

    const-string v0, "SystemPropertyUtils.isOrin() is false, hide apa entry\uff01\uff01\uff01 do nothing \uff01\uff01\uff01"

    .line 369
    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 372
    :cond_0
    new-instance v0, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$xb4ZDjeHSY-izFhtA6RHQruoD2c;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$xb4ZDjeHSY-izFhtA6RHQruoD2c;-><init>(Lcom/hozonauto/multiwindow/MainActivity;Landroid/car/hardware/CarPropertyValue;)V

    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ThreadUtils;->runOnMainThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private registerPrimaryShowingReceiver()V
    .locals 4

    .line 527
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "primaryShowing"

    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/multiwindow/MainActivity;->copilotPrimaryShowingContentObserver:Landroid/database/ContentObserver;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    return-void
.end method

.method private registerSplitStateReceiver()V
    .locals 2

    .line 690
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.action.screen.split"

    .line 691
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 692
    iget-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity;->mSplitStateReceiver:Lcom/hozonauto/commonbase/split/SplitReceiver;

    if-nez v1, :cond_0

    .line 693
    new-instance v1, Lcom/hozonauto/commonbase/split/SplitReceiver;

    invoke-direct {v1}, Lcom/hozonauto/commonbase/split/SplitReceiver;-><init>()V

    iput-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity;->mSplitStateReceiver:Lcom/hozonauto/commonbase/split/SplitReceiver;

    .line 694
    invoke-virtual {p0, v1, v0}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 696
    :cond_0
    new-instance v0, Lcom/hozonauto/multiwindow/MainActivity$6;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/MainActivity$6;-><init>(Lcom/hozonauto/multiwindow/MainActivity;)V

    invoke-static {v0}, Lcom/hozonauto/commonbase/split/SplitUtil;->addSplitStateListener(Lcom/hozonauto/commonbase/split/SplitUtil$ISplitListener;)V

    return-void
.end method

.method private setIsActivity(Z)V
    .locals 2

    .line 1320
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1321
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->themeConstraintLayout:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

    if-nez v0, :cond_0

    return-void

    .line 1322
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " setIsActivity isActivity: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MultiMainActivity"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1323
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->themeConstraintLayout:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

    invoke-virtual {v0, p1}, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;->setIsActivity(Z)V

    :cond_1
    return-void
.end method

.method private unRegisterScreenDisplayReceiver()V
    .locals 2

    .line 531
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity;->copilotPrimaryShowingContentObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    return-void
.end method

.method private updateFaultState(ZZ)V
    .locals 7

    # sr_route_candidate_begin
    const/16 v6, 4
    invoke-static {p0, v6, p1, p2}, Lcom/hozonauto/multiwindow/MainActivity;->sRouteEnter(Ljava/lang/Object;III)Ljava/lang/Object;
    move-result-object v5
    :sr_business_start
    # sr_route_candidate_end
    .line 1029
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setFaultStateCallBack showFaultView:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", showIgnoreBtn:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " cardState:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MultiMainActivity"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1030
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->showFaultCard:Z

    .line 1031
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->ignore_btn:Lcom/hozonauto/widget/btn/ContainerButton;

    const/4 v2, 0x0

    if-eqz p2, :cond_0

    iget-boolean p2, p0, Lcom/hozonauto/multiwindow/MainActivity;->isBigCardSize:Z

    if-eqz p2, :cond_0

    move p2, v2

    goto :goto_0

    :cond_0
    const/16 p2, 0x8

    :goto_0
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1033
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp41()Z

    move-result p2

    if-eqz p2, :cond_3

    .line 1034
    sget p2, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    sget v0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->SMALL_CARD:I

    if-eq p2, v0, :cond_1

    # sr_route_candidate_begin
    const/16 v6, 1
    invoke-static {v5, v6}, Lcom/hozonauto/multiwindow/MainActivity;->sRouteExit(Ljava/lang/Object;I)V
    # sr_route_candidate_end
    return-void

    :cond_1
    if-eqz p1, :cond_2

    .line 1038
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {p1, v2}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->faultViewShow(Z)V

    goto/16 :goto_4

    .line 1040
    :cond_2
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {p1, v2}, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->faultViewHide(Z)V

    goto/16 :goto_4

    .line 1042
    :cond_3
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result p2

    if-eqz p2, :cond_b

    .line 1043
    iget-object p2, p0, Lcom/hozonauto/multiwindow/MainActivity;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    const v0, 0x7f0902d5

    invoke-virtual {p2, v0}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object p2

    if-nez p2, :cond_4

    # sr_route_candidate_begin
    const/16 v6, 2
    invoke-static {v5, v6}, Lcom/hozonauto/multiwindow/MainActivity;->sRouteExit(Ljava/lang/Object;I)V
    # sr_route_candidate_end
    return-void

    :cond_4
    const/4 v0, 0x2

    const/4 v3, 0x1

    if-eqz p1, :cond_7

    .line 1048
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {p1, v2}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    iget-boolean p1, p1, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->isInBigLayout:Z

    if-nez p1, :cond_5

    .line 1049
    invoke-virtual {p2}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_5

    goto :goto_1

    :cond_5
    move v0, v3

    .line 1052
    :goto_1
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {p1, v2}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    iget p1, p1, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I

    .line 1053
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "updateFaultState currentPage\uff1a"

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " index:"

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-ne p1, v0, :cond_6

    # sr_route_candidate_begin
    const/16 v6, 3
    invoke-static {v5, v6}, Lcom/hozonauto/multiwindow/MainActivity;->sRouteExit(Ljava/lang/Object;I)V
    # sr_route_candidate_end
    return-void

    .line 1055
    :cond_6
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {p1, v2}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {p1, v0, v3}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->setOverridePage(IZ)V

    goto :goto_4

    .line 1057
    :cond_7
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {p1, v2}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    iget p1, p1, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->currentPage:I

    .line 1058
    iget-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    iget-boolean v1, v1, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->isInBigLayout:Z

    if-nez v1, :cond_8

    .line 1059
    invoke-virtual {p2}, Landroid/view/View;->getVisibility()I

    move-result p2

    if-nez p2, :cond_8

    move p2, v3

    goto :goto_2

    :cond_8
    move p2, v2

    :goto_2
    const/4 v1, -0x1

    if-eqz p2, :cond_9

    if-ne p1, v0, :cond_a

    .line 1062
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {p1, v2}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    iget p1, p1, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->lastPage:I

    goto :goto_3

    :cond_9
    if-ne p1, v3, :cond_a

    .line 1066
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {p1, v2}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    iget p1, p1, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->lastPage:I

    goto :goto_3

    :cond_a
    move p1, v1

    :goto_3
    if-le p1, v1, :cond_b

    .line 1070
    iget-object p2, p0, Lcom/hozonauto/multiwindow/MainActivity;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    invoke-virtual {p2, v2}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {p2, p1, v2}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->setOverridePage(IZ)V

    :cond_b
    :goto_4
    # sr_route_candidate_begin
    const/16 v6, 4
    invoke-static {v5, v6}, Lcom/hozonauto/multiwindow/MainActivity;->sRouteExit(Ljava/lang/Object;I)V
    # sr_route_candidate_end
    return-void
    # sr_route_candidate_begin
    :sr_business_end
    .catchall {:sr_business_start .. :sr_business_end} :sr_business_throw
    :sr_business_throw
    move-exception v6
    const/4 v0, -0x1
    invoke-static {v5, v0}, Lcom/hozonauto/multiwindow/MainActivity;->sRouteExit(Ljava/lang/Object;I)V
    throw v6
    # sr_route_candidate_end
.end method

.method private updateSplitFloatView(Z)V
    .locals 4

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 482
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "MultiMainActivity"

    const-string v3, "updateSplitFloatView isBigCard : {?}"

    invoke-static {v1, v3, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 483
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isShowBigCardEnable()Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    .line 485
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->mTbtSmallCardLayout:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result p1

    const/16 v0, 0x8

    if-eq p1, v0, :cond_1

    .line 486
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->mTbtSmallCardLayout:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    goto :goto_0

    .line 489
    :cond_0
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->mTbtSmallCardLayout:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_1

    .line 490
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->mTbtSmallCardLayout:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public OnReceiveMessage(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1301
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Client(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public UpdateFrameDropStatus(Lcom/hozonauto/commonbase/event/UpdateFrameDropStatusEvent;)V
    .locals 2
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 557
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "-UpdateFrameDropStatus-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p1, Lcom/hozonauto/commonbase/event/UpdateFrameDropStatusEvent;->isHideAvmOrApa:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MultiMainActivity"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 558
    invoke-static {}, Lcom/hozonauto/sr/util/SrUnityHelper;->getInstance()Lcom/hozonauto/sr/util/SrUnityHelper;

    move-result-object v0

    iget-boolean p1, p1, Lcom/hozonauto/commonbase/event/UpdateFrameDropStatusEvent;->isHideAvmOrApa:Z

    invoke-virtual {v0, p1}, Lcom/hozonauto/sr/util/SrUnityHelper;->sendFrameDropState(I)V

    return-void
.end method

.method public finish()V
    .locals 2

    const-string v0, "zzy"

    const-string v1, "multiwindow finish"

    .line 1296
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public interceptChildAction(Lcom/hozonauto/commonbase/event/InterceptActionEvent;)V
    .locals 1
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 549
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->dockCardScrollLayout:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    .line 550
    invoke-virtual {p1, v0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->setInterceptChildEvent(Z)V

    :cond_0
    return-void
.end method

.method public synthetic lambda$addApaEntryClickAction$1$MainActivity(Landroid/view/View;)V
    .locals 1

    const-string p1, "MultiMainActivity"

    const-string v0, "valet_park_text>>>>onclick()"

    .line 434
    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x1

    .line 435
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/MainActivity;->executeClickApaEntry(I)V

    return-void
.end method

.method public synthetic lambda$addApaEntryClickAction$2$MainActivity(Landroid/view/View;)V
    .locals 2

    .line 441
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->valet_park_text:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 442
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "apa_entry_image>>>>onclick()>>>type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MultiMainActivity"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 443
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/MainActivity;->executeClickApaEntry(I)V

    return-void
.end method

.method public synthetic lambda$checkActive$5$MainActivity(Landroid/view/View;)V
    .locals 0

    const-string p1, "smallCard click"

    .line 758
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/MainActivity;->checkActive(Ljava/lang/String;)V

    return-void
.end method

.method public synthetic lambda$checkActive$6$MainActivity(Landroid/view/View;)V
    .locals 0

    const-string p1, "bigCard click"

    .line 763
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/MainActivity;->checkActive(Ljava/lang/String;)V

    return-void
.end method

.method public synthetic lambda$initRightFaultView$7$MainActivity(Landroid/view/View;)V
    .locals 1

    .line 965
    invoke-static {}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->getInstance()Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/DockCardCarInfoManager;->clickIgnoreBtn()V

    .line 966
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->ignore_btn:Lcom/hozonauto/widget/btn/ContainerButton;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method public synthetic lambda$initRightFaultView$8$MainActivity(Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;Z)V
    .locals 6

    .line 1016
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->mTbtSmallCardLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    .line 1017
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    aput-object v4, v3, v2

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    aput-object v4, v3, v1

    const-string v4, "MultiMainActivity"

    const-string v5, "splitFloatView changed---tbtShow:{?} , mTbtSmallCardLayout:{?}"

    invoke-static {v4, v5, v3}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p2, :cond_1

    if-eqz v0, :cond_1

    move v3, v1

    goto :goto_1

    :cond_1
    move v3, v2

    .line 1018
    :goto_1
    invoke-virtual {p1, v3}, Lcom/hozonauto/multiwindow/map/nav/fault/RightFaultView;->updateUI(Z)V

    .line 1019
    invoke-static {}, Lcom/hozonauto/sr/util/SrUnityHelper;->getInstance()Lcom/hozonauto/sr/util/SrUnityHelper;

    move-result-object p1

    if-eqz p2, :cond_2

    if-eqz v0, :cond_2

    goto :goto_2

    :cond_2
    move v1, v2

    :goto_2
    invoke-virtual {p1, v1}, Lcom/hozonauto/sr/util/SrUnityHelper;->setTbtStatus(Z)V

    return-void
.end method

.method public synthetic lambda$onApaCanSignalHandler$0$MainActivity(Landroid/car/hardware/CarPropertyValue;)V
    .locals 6

    const-string v0, "MultiMainActivity"

    if-eqz p1, :cond_2

    .line 375
    :try_start_0
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 376
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onApaCanSignalHandler>>>>>>getPropertyId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const v2, 0x2140062c

    .line 377
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v3

    if-ne v2, v3, :cond_0

    .line 378
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onApaCanSignalHandler()>>>>>>HzVehiclePropertyIds.HZ_GEAR_STATUS>>>>>propertyValue="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 380
    :cond_0
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v2

    const/4 v3, 0x0

    const v4, 0x21400c18

    const v5, 0x21400c61

    if-ne v5, v2, :cond_1

    .line 381
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object p1

    invoke-virtual {p1, v4, v3}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getIntProperty(II)I

    move-result p1

    .line 382
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onApaCanSignalHandler()>>>>>>HzVehiclePropertyIds.HZ_HPA_BACK_TO_START>>>>>propertyValue="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "  avmModOn="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 383
    invoke-direct {p0, p1, v1}, Lcom/hozonauto/multiwindow/MainActivity;->dealApaEntryUI(II)V

    goto :goto_0

    .line 384
    :cond_1
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result p1

    if-ne v4, p1, :cond_2

    .line 385
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object p1

    invoke-virtual {p1, v5, v3}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getIntProperty(II)I

    move-result p1

    .line 386
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onApaCanSignalHandler()>>>>>>HzVehiclePropertyIds.HZ_AVM_MOD_ON>>>>>propertyValue="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "  hpaBackToStart="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 387
    invoke-direct {p0, v1, p1}, Lcom/hozonauto/multiwindow/MainActivity;->dealApaEntryUI(II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 391
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2
    :goto_0
    return-void
.end method

.method public synthetic lambda$refreshShortcutButton$4$MainActivity(Lcom/hozonauto/commonbase/event/ShortcutButtonActionEvent;)V
    .locals 1

    .line 584
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->vcWidgetButtonLayout:Landroid/widget/FrameLayout;

    iget-boolean p1, p1, Lcom/hozonauto/commonbase/event/ShortcutButtonActionEvent;->isVisible:Z

    if-eqz p1, :cond_0

    const/16 p1, 0x8

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    return-void
.end method

.method public onAttachedToWindow()V
    .locals 0

    .line 946
    invoke-super {p0}, Landroid/app/Activity;->onAttachedToWindow()V

    return-void
.end method

.method public onBackPressed()V
    .locals 2

    const-string v0, "zzy"

    const-string v1, "multiwindow onBackPressed"

    .line 1291
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 3
    .param p1    # Landroid/content/res/Configuration;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 1178
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 1179
    iget v0, p1, Landroid/content/res/Configuration;->orientation:I

    const-string v1, "MultiMainActivity"

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    const-string v0, "onConfigurationChanged-----\u6a2a\u5c4f"

    .line 1180
    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const-string v0, "onConfigurationChanged-----\u7ad6\u5c4f"

    .line 1182
    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1184
    :goto_0
    invoke-static {}, Lcom/hozonauto/sr/view/UnityViewHelper;->getInstance()Lcom/hozonauto/sr/view/UnityViewHelper;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/sr/view/UnityViewHelper;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 1185
    invoke-static {}, Lcom/hozonauto/commonbase/utils/FontScaleManager;->getInstance()Lcom/hozonauto/commonbase/utils/FontScaleManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/commonbase/utils/FontScaleManager;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 1187
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isThemeChanged(Landroid/content/res/Configuration;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    .line 1188
    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p1, p1, 0x30

    const/16 v0, 0x20

    if-ne p1, v0, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    move p1, v1

    .line 1189
    :goto_1
    invoke-static {}, Lcom/hozonauto/sr/view/UnityViewHelper;->getInstance()Lcom/hozonauto/sr/view/UnityViewHelper;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/sr/view/UnityViewHelper;->nightModeCharge(Z)V

    .line 1190
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1191
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->fault_root_layout:Landroid/widget/FrameLayout;

    if-eqz p1, :cond_5

    const v0, 0x7f0704d7

    .line 1192
    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_2

    :cond_2
    const p1, 0x7f090281

    .line 1195
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    if-eqz p1, :cond_3

    const v0, 0x7f050217

    .line 1197
    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1199
    :cond_3
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->widgetContainerLayout:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_4

    const v0, 0x7f0704fc

    .line 1200
    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1202
    :cond_4
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->mIvDriveMode:Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView;

    if-eqz p1, :cond_5

    const v0, 0x7f050214

    .line 1203
    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1206
    :cond_5
    :goto_2
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->mWidgetButtonManager:Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;

    if-eqz p1, :cond_6

    .line 1207
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->updateIcon()V

    .line 1212
    :cond_6
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->valet_park_text:Landroid/widget/TextView;

    if-eqz p1, :cond_7

    const v0, 0x7f0704b7

    .line 1213
    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1214
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->valet_park_text:Landroid/widget/TextView;

    const v0, 0x7f0503a9

    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1215
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->valet_park_text:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f0600ab

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    invoke-virtual {p1, v1, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1217
    :cond_7
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->apa_entry_image:Landroid/widget/ImageView;

    if-eqz p1, :cond_8

    const v0, 0x7f07009c

    .line 1218
    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_8
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ClickableViewAccessibility"
        }
    .end annotation

    .line 221
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->ssInit(Landroid/app/Activity;)V

    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/NavCollector;->initialize(Landroid/content/Context;)V

    const p1, 0x7f0c001e

    .line 222
    invoke-virtual {p0, p1}, Landroid/app/Activity;->setContentView(I)V

    .line 223
    new-instance p1, Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;-><init>(Landroid/content/res/Configuration;)V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    .line 224
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    .line 225
    invoke-static {}, Lcom/hozonauto/commonbase/utils/FontScaleManager;->getInstance()Lcom/hozonauto/commonbase/utils/FontScaleManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/utils/FontScaleManager;->init()V

    .line 226
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/MainActivity;->registerPrimaryShowingReceiver()V

    .line 228
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v0, "sizeSizeBig"

    sget v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    invoke-static {p1, v0, v1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 230
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 232
    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onCreate:act:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " DockCardHelper:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/DockCardHelper;->getInstance()Lcom/hozonauto/netahome/dockcard/DockCardHelper;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MultiMainActivity"

    invoke-static {v0, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    const p1, 0x7f09014a

    .line 233
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->mUnityContainer:Landroid/widget/FrameLayout;

    const p1, 0x7f090174

    .line 234
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->handlerCenterView:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    const p1, 0x7f0900f3

    .line 235
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->dockCardScrollLayout:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    const p1, 0x7f09019d

    .line 236
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->mIvDriveMode:Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView;

    .line 237
    invoke-virtual {p0}, Landroidx/activity/ComponentActivity;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object p1

    iget-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity;->mIvDriveMode:Lcom/hozonauto/multiwindow/map/nav/view/DrivingModeImageView;

    invoke-virtual {p1, v1}, Landroidx/lifecycle/Lifecycle;->addObserver(Landroidx/lifecycle/LifecycleObserver;)V

    const p1, 0x7f090140

    .line 238
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->mAdasView:Landroid/widget/FrameLayout;

    const p1, 0x7f0902d6

    .line 239
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->splitFloatView:Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;

    const p1, 0x7f090110

    .line 240
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/viewpager2/widget/ViewPager2;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->mDockCardViewpager:Landroidx/viewpager2/widget/ViewPager2;

    const p1, 0x7f09014b

    .line 241
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->mUnityFrameBg:Landroid/widget/FrameLayout;

    const p1, 0x7f090308

    .line 242
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->mTbtSmallCardLayout:Landroid/widget/FrameLayout;

    const p1, 0x7f090335

    .line 243
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->themeConstraintLayout:Lcom/hozonauto/multiwindow/map/nav/view/ThemeConstraintLayout;

    .line 244
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result p1

    if-eqz p1, :cond_0

    const p1, 0x7f090188

    .line 247
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->mIndicatorView:Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;

    .line 248
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->dockCardScrollLayout:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    new-instance v1, Lcom/hozonauto/multiwindow/MainActivity$1;

    invoke-direct {v1, p0}, Lcom/hozonauto/multiwindow/MainActivity$1;-><init>(Lcom/hozonauto/multiwindow/MainActivity;)V

    invoke-virtual {p1, v1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->setCardScrollChangeListener(Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout$ICardScrollChangeListener;)V

    .line 267
    :cond_0
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->splitFloatView:Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;

    invoke-virtual {p1, p0}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->init(Landroid/content/Context;)V

    .line 268
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->splitFloatView:Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->setOnShowBigCard(Z)V

    .line 269
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/MainActivity;->checkAndRequestPermission()V

    .line 270
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/MainActivity;->initUnity()V

    .line 272
    invoke-static {}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->getInstance()Lcom/hozonauto/adas/IntelligenceDrivingManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->init()V

    .line 273
    invoke-static {}, Lcom/hozonauto/adas/AdasViewManager;->getInstance()Lcom/hozonauto/adas/AdasViewManager;

    move-result-object p1

    iget-object v2, p0, Lcom/hozonauto/multiwindow/MainActivity;->mAdasView:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v2}, Lcom/hozonauto/adas/AdasViewManager;->setAdasViewRoot(Landroid/view/ViewGroup;)V

    const p1, 0x7f0900c0

    .line 280
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    const p1, 0x7f0900be

    .line 281
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->cardLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    const p1, 0x7f090205

    .line 282
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->mediaContainerLayout:Landroid/widget/LinearLayout;

    const p1, 0x7f090244

    .line 283
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->smallCardInActiveView:Landroid/view/View;

    const p1, 0x7f090206

    .line 284
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->bigCardInActiveView:Landroid/view/View;

    const p1, 0x7f0903b2

    .line 285
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->widgetContainerLayout:Landroid/widget/LinearLayout;

    const p1, 0x7f090007

    .line 286
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->CompasswidgetContainerLayout:Landroid/widget/FrameLayout;

    const p1, 0x7f09000d

    .line 287
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->RacewidgetContainerLayout:Landroid/widget/FrameLayout;

    const p1, 0x7f0903a3

    .line 288
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->vcWidgetButtonLayout:Landroid/widget/FrameLayout;

    const p1, 0x7f090186

    .line 289
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/constraintlayout/widget/ConstraintLayout;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->clWidgetButtonLayout:Landroidx/constraintlayout/widget/ConstraintLayout;

    const p1, 0x7f090307

    .line 290
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->tbtBigCardLayout:Landroid/widget/FrameLayout;

    const p1, 0x7f090136

    .line 291
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->faultBigCardLayout:Landroid/widget/FrameLayout;

    const p1, 0x7f090204

    .line 292
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->mediaCardSrollLayout:Landroid/widget/FrameLayout;

    const p1, 0x7f090270

    .line 293
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->raceCardSrollLayout:Landroid/widget/FrameLayout;

    const p1, 0x7f0900c8

    .line 294
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->compassCardSrollLayout:Landroid/widget/FrameLayout;

    .line 296
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/MainActivity;->initRightFaultView()V

    .line 297
    invoke-static {}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->getInstance()Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->addListener()V

    .line 298
    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    .line 299
    iget-object v2, p0, Lcom/hozonauto/multiwindow/MainActivity;->splitAction:Ljava/lang/String;

    invoke-virtual {p1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v2, "com.hozon.tboxservice.ACTION_NOTIFY_ACTIVE_STATUS_CHANGED"

    .line 300
    invoke-virtual {p1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v2, "com.hozonauto.account.tbox_active_flag_changed"

    .line 301
    invoke-virtual {p1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 302
    iget-object v3, p0, Lcom/hozonauto/multiwindow/MainActivity;->splitReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v3, p1}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 304
    new-instance p1, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;

    invoke-direct {p1}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->mWidgetButtonManager:Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;

    .line 305
    iget-object v3, p0, Lcom/hozonauto/multiwindow/MainActivity;->clWidgetButtonLayout:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getRootView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {p1, p0, v3}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->init(Landroid/app/Activity;Landroid/view/View;)V

    const-string p1, "user"

    .line 308
    invoke-virtual {p0, p1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/UserManager;

    const/4 v3, 0x0

    if-eqz p1, :cond_1

    .line 309
    invoke-virtual {p1}, Landroid/os/UserManager;->isUserUnlocked()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 310
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/MainActivity;->addWidget()V

    goto :goto_1

    .line 312
    :cond_1
    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/MainActivity;->mRegisterReceiver:Z

    .line 313
    new-instance p1, Lcom/hozonauto/multiwindow/MainActivity$AddWidgetBroadcastReceiver;

    invoke-direct {p1, p0, v3}, Lcom/hozonauto/multiwindow/MainActivity$AddWidgetBroadcastReceiver;-><init>(Lcom/hozonauto/multiwindow/MainActivity;Lcom/hozonauto/multiwindow/MainActivity$1;)V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->addWidgetReceiver:Lcom/hozonauto/multiwindow/MainActivity$AddWidgetBroadcastReceiver;

    .line 314
    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    const-string v4, "android.intent.action.USER_UNLOCKED"

    .line 315
    invoke-virtual {p1, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 316
    iget-object v4, p0, Lcom/hozonauto/multiwindow/MainActivity;->addWidgetReceiver:Lcom/hozonauto/multiwindow/MainActivity$AddWidgetBroadcastReceiver;

    invoke-virtual {p0, v4, p1}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 319
    :goto_1
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 320
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v4, 0x7f0c0039

    invoke-virtual {p1, v4, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->mediaView:Landroid/view/View;

    .line 321
    new-instance p1, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    iget-object v3, p0, Lcom/hozonauto/multiwindow/MainActivity;->mediaView:Landroid/view/View;

    invoke-direct {p1, v3}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->mediaHolder:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    .line 322
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->mediaCardSrollLayout:Landroid/widget/FrameLayout;

    iget-object v3, p0, Lcom/hozonauto/multiwindow/MainActivity;->mediaView:Landroid/view/View;

    invoke-virtual {p1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    :cond_2
    const-string p1, "onCreate"

    .line 324
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/MainActivity;->checkActive(Ljava/lang/String;)V

    .line 326
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/MainActivity;->bindSplitService()V

    .line 327
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/MainActivity;->registerSplitStateReceiver()V

    .line 328
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/MainActivity;->initSrEnvDebugUtil()V

    .line 329
    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    const-string v3, "com.hozonauto.hideMUltiwindow"

    .line 330
    invoke-virtual {p1, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 331
    iget-object v3, p0, Lcom/hozonauto/multiwindow/MainActivity;->hideMultiWindowReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v3, p1}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    const-string p1, "zzy"

    const-string v3, "register hideMultiWindowReceiver"

    .line 332
    invoke-static {p1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 333
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 334
    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->getInstance()Lcom/hozonauto/maplibs/navi/manager/CardShowManager;

    move-result-object p1

    sget v3, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    sget v4, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->SMALL_CARD:I

    const/4 v5, 0x0

    if-eq v3, v4, :cond_3

    move v3, v1

    goto :goto_2

    :cond_3
    move v3, v5

    :goto_2
    iget-object v4, p0, Lcom/hozonauto/multiwindow/MainActivity;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    check-cast v4, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    invoke-virtual {v4}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->getCurrentVisualPage()I

    move-result v4

    if-nez v4, :cond_4

    goto :goto_3

    :cond_4
    move v1, v5

    :goto_3
    invoke-virtual {p1, v3, v1}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->updateSRCardExpandStatus(ZZ)V

    .line 335
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    check-cast p1, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    new-instance v1, Lcom/hozonauto/multiwindow/MainActivity$2;

    invoke-direct {v1, p0}, Lcom/hozonauto/multiwindow/MainActivity$2;-><init>(Lcom/hozonauto/multiwindow/MainActivity;)V

    invoke-virtual {p1, v1}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->setCardScrollChangeListener(Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout$ICardScrollChangeListener;)V

    :cond_5
    const p1, 0x7f090079

    .line 346
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->apa_entry_root_layout:Landroid/widget/RelativeLayout;

    const p1, 0x7f0903a2

    .line 348
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->valet_park_text:Landroid/widget/TextView;

    const p1, 0x7f090078

    .line 350
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->apa_entry_image:Landroid/widget/ImageView;

    .line 351
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/MainActivity;->addApaEntryClickAction()V

    .line 352
    invoke-static {}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->isOrin()Z

    move-result p1

    if-nez p1, :cond_6

    const-string p1, "SystemPropertyUtils.isOrin() is false, hide apa entry\uff01\uff01\uff01"

    .line 353
    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 354
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->apa_entry_root_layout:Landroid/widget/RelativeLayout;

    if-eqz p1, :cond_6

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 356
    :cond_6
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 357
    new-instance p1, Lcom/hozonauto/multiwindow/ActiveStateChangedReceiver;

    new-instance v0, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$orzhHrUvQ0_Hvx0Vn6jJ8rg2LDM;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$orzhHrUvQ0_Hvx0Vn6jJ8rg2LDM;-><init>(Lcom/hozonauto/multiwindow/MainActivity;)V

    invoke-direct {p1, v0}, Lcom/hozonauto/multiwindow/ActiveStateChangedReceiver;-><init>(Lcom/hozonauto/multiwindow/ActiveStateChangedReceiver$ActiveStateListener;)V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->activeStateChangedReceiver:Lcom/hozonauto/multiwindow/ActiveStateChangedReceiver;

    .line 358
    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    .line 359
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->activeStateChangedReceiver:Lcom/hozonauto/multiwindow/ActiveStateChangedReceiver;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 360
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->activeStateChangedReceiver:Lcom/hozonauto/multiwindow/ActiveStateChangedReceiver;

    invoke-virtual {p0, v0, p1}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    :cond_7
    return-void
.end method

.method protected onDestroy()V
    .locals 3

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->ssRelease(Landroid/app/Activity;)V

    .line 1236
    invoke-static {p0}, Lcom/hozonauto/multiwindow/ui/ShortcutButtonIcons;->release(Landroid/app/Activity;)V

    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/NavCollectionButton;->detach(Landroid/app/Activity;)V

    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onDestroy()V

    .line 1237
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->mWidgetButtonManager:Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;

    if-eqz v0, :cond_0

    .line 1238
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->onDestroyView()V

    .line 1240
    :cond_0
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/MainActivity;->unRegisterScreenDisplayReceiver()V

    .line 1241
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    .line 1242
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->serviceConnection:Landroid/content/ServiceConnection;

    invoke-virtual {p0, v0}, Landroid/app/Activity;->unbindService(Landroid/content/ServiceConnection;)V

    const/4 v0, 0x0

    .line 1243
    iput-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->splitScreen:Lcom/hozonauto/splitscreenservice/ISplitScreenService;

    .line 1244
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDestroy:act="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MultiMainActivity"

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1245
    invoke-static {}, Lcom/hozonauto/sr/view/UnityViewHelper;->getInstance()Lcom/hozonauto/sr/view/UnityViewHelper;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/sr/view/UnityViewHelper;->onDestroy()V

    .line 1246
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getInstance()Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->onDestroy()V

    .line 1247
    invoke-static {}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->getInstance()Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/map/nav/fault/FullScreenManager;->onDestroy()V

    .line 1248
    iget-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity;->splitReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 1249
    invoke-static {}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->getInstance()Lcom/hozonauto/adas/IntelligenceDrivingManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->unInit()V

    .line 1250
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/MainActivity;->mRegisterReceiver:Z

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    .line 1251
    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/MainActivity;->mRegisterReceiver:Z

    .line 1252
    iget-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity;->addWidgetReceiver:Lcom/hozonauto/multiwindow/MainActivity$AddWidgetBroadcastReceiver;

    invoke-virtual {p0, v1}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 1254
    :cond_1
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    .line 1257
    iget-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity;->mSplitStateReceiver:Lcom/hozonauto/commonbase/split/SplitReceiver;

    if-eqz v1, :cond_2

    .line 1258
    invoke-virtual {p0, v1}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 1260
    :cond_2
    invoke-static {}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->getInstance()Lcom/hozonauto/sr/util/SrEnvDebugUtil;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->unregisterReceiver()V

    .line 1261
    iget-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity;->hideMultiWindowReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 1263
    :try_start_0
    invoke-static {}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->getInstance()Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;->setApaCanSignalListener(Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$ApaCanSignalListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 1265
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 1268
    :goto_0
    iget-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity;->activeStateChangedReceiver:Lcom/hozonauto/multiwindow/ActiveStateChangedReceiver;

    if-eqz v1, :cond_3

    .line 1269
    invoke-virtual {p0, v1}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 1270
    iput-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->activeStateChangedReceiver:Lcom/hozonauto/multiwindow/ActiveStateChangedReceiver;

    :cond_3
    return-void
.end method

.method public onLowMemory()V
    .locals 1

    .line 1161
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onLowMemory()V

    .line 1162
    invoke-static {}, Lcom/hozonauto/sr/view/UnityViewHelper;->getInstance()Lcom/hozonauto/sr/view/UnityViewHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/sr/view/UnityViewHelper;->onLowMemory()V

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 2

    .line 727
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onNewIntent(Landroid/content/Intent;)V

    const-string v0, "multi_notify_action"

    .line 728
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 729
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onNewIntent:extra:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MultiMainActivity"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 730
    invoke-static {p1}, Lcom/hozonauto/commonbase/res/utils/StringUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "com.hozonauto.multi.adas_fault"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 731
    invoke-static {}, Lcom/hozonauto/adas/AdasViewManager;->getInstance()Lcom/hozonauto/adas/AdasViewManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/adas/AdasViewManager;->showAdasFaultDetailDialog()V

    :cond_0
    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 1145
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onPause()V

    const-string v0, "MultiMainActivity"

    const-string v1, "onPause"

    .line 1146
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1147
    invoke-static {}, Lcom/hozonauto/sr/util/SrUnityHelper;->getInstance()Lcom/hozonauto/sr/util/SrUnityHelper;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/hozonauto/sr/util/SrUnityHelper;->setUnityPaused(Z)V

    .line 1148
    invoke-static {}, Lcom/hozonauto/sr/view/UnityViewHelper;->getInstance()Lcom/hozonauto/sr/view/UnityViewHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/sr/view/UnityViewHelper;->onPause()V

    return-void
.end method

.method public onPointerCaptureChanged(Z)V
    .locals 0

    .line 1231
    invoke-super {p0, p1}, Landroid/app/Activity;->onPointerCaptureChanged(Z)V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 1137
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onResume()V

    .line 1138
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onResume:act:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MultiMainActivity"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1139
    invoke-static {}, Lcom/hozonauto/sr/util/SrUnityHelper;->getInstance()Lcom/hozonauto/sr/util/SrUnityHelper;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/hozonauto/sr/util/SrUnityHelper;->setUnityPaused(Z)V

    .line 1140
    invoke-static {}, Lcom/hozonauto/sr/view/UnityViewHelper;->getInstance()Lcom/hozonauto/sr/view/UnityViewHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/sr/view/UnityViewHelper;->onResume()V

    return-void
.end method

.method protected onStop()V
    .locals 2

    .line 1153
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onStop()V

    const-string v0, "MultiMainActivity"

    const-string v1, "onStop"

    .line 1154
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1155
    invoke-static {}, Lcom/hozonauto/adas/AdasViewManager;->getInstance()Lcom/hozonauto/adas/AdasViewManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/adas/AdasViewManager;->onStop()V

    return-void
.end method

.method public onTrimMemory(I)V
    .locals 1

    .line 1168
    invoke-super {p0, p1}, Landroid/app/Activity;->onTrimMemory(I)V

    const/16 v0, 0xf

    if-ne p1, v0, :cond_0

    .line 1170
    invoke-static {}, Lcom/hozonauto/sr/view/UnityViewHelper;->getInstance()Lcom/hozonauto/sr/view/UnityViewHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/sr/view/UnityViewHelper;->onLowMemory()V

    const-string p1, "MultiMainActivity"

    const-string v0, "onTrimMemory"

    .line 1171
    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onUnityPlayerInitFailed()V
    .locals 0

    return-void
.end method

.method public onUnityPlayerQuitted()V
    .locals 0

    return-void
.end method

.method public onUnityPlayerUnloaded()V
    .locals 0

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 2

    .line 1225
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    .line 1226
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onWindowFocusChanged:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MultiMainActivity"

    invoke-static {v0, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public refreshAdapter(Lcom/hozonauto/commonbase/bean/RefrehAdapterBean;)V
    .locals 4
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    # sr_route_candidate_begin
    const/16 v3, 6
    const/4 v0, -0x1
    invoke-static {p0, v3, v0, v0}, Lcom/hozonauto/multiwindow/MainActivity;->sRouteEnter(Ljava/lang/Object;III)Ljava/lang/Object;
    move-result-object v2
    :sr_business_start
    # sr_route_candidate_end
    .line 563
    sget p1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    sget v0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->SMALL_CARD:I

    const/4 v1, 0x1

    if-ne p1, v0, :cond_0

    .line 564
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->dockCardScrollLayout:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {p1, v1, v1}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->setOverridePage(IZ)V

    goto :goto_0

    .line 566
    :cond_0
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    check-cast p1, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    const/4 v0, 0x2

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->setOverridePage(IZ)V

    .line 568
    :goto_0
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/MainActivity;->sendCompassWidgetBroadcast()V

    # sr_route_candidate_begin
    const/16 v3, 1
    invoke-static {v2, v3}, Lcom/hozonauto/multiwindow/MainActivity;->sRouteExit(Ljava/lang/Object;I)V
    # sr_route_candidate_end
    return-void
    # sr_route_candidate_begin
    :sr_business_end
    .catchall {:sr_business_start .. :sr_business_end} :sr_business_throw
    :sr_business_throw
    move-exception v3
    const/4 v0, -0x1
    invoke-static {v2, v0}, Lcom/hozonauto/multiwindow/MainActivity;->sRouteExit(Ljava/lang/Object;I)V
    throw v3
    # sr_route_candidate_end
.end method

.method public refreshCard40(Lcom/hozonauto/commonbase/bean/CardSizeChange40Bean;)V
    .locals 9
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    # sr_route_candidate_begin
    const/16 v8, 7
    const/4 v0, -0x1
    invoke-static {p0, v8, v0, v0}, Lcom/hozonauto/multiwindow/MainActivity;->sRouteEnter(Ljava/lang/Object;III)Ljava/lang/Object;
    move-result-object v7
    :sr_business_start
    # sr_route_candidate_end
    .line 592
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "refreshCard40,SplitConstraintLayout.isSmallCard="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " statusChanged:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p1, Lcom/hozonauto/commonbase/bean/CardSizeChange40Bean;->statusChanged:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "zzy"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 593
    iget-boolean v0, p1, Lcom/hozonauto/commonbase/bean/CardSizeChange40Bean;->statusChanged:Z

    if-nez v0, :cond_0

    # sr_route_candidate_begin
    const/16 v8, 1
    invoke-static {v7, v8}, Lcom/hozonauto/multiwindow/MainActivity;->sRouteExit(Ljava/lang/Object;I)V
    # sr_route_candidate_end
    return-void

    .line 596
    :cond_0
    sget v0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    sget v2, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->SMALL_CARD:I

    const/16 v3, 0x8

    const/4 v4, 0x0

    if-ne v0, v2, :cond_2

    .line 597
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->mediaView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    iget-object v2, p0, Lcom/hozonauto/multiwindow/MainActivity;->mediaCardSrollLayout:Landroid/widget/FrameLayout;

    if-eq v0, v2, :cond_1

    .line 598
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->mediaView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 599
    iget-object v2, p0, Lcom/hozonauto/multiwindow/MainActivity;->mediaView:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 600
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->mediaCardSrollLayout:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/MainActivity;->mediaView:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 602
    :cond_1
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->tbtBigCardLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 603
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->faultBigCardLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 604
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->fault_root_layout:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getTag()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "show"

    invoke-static {v2, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 605
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->fault_root_layout:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v4}, Landroid/widget/FrameLayout;->setVisibility(I)V

    goto :goto_1

    .line 608
    :cond_2
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->mediaView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    iget-object v2, p0, Lcom/hozonauto/multiwindow/MainActivity;->mediaContainerLayout:Landroid/widget/LinearLayout;

    if-eq v0, v2, :cond_3

    .line 609
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->mediaView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 610
    iget-object v2, p0, Lcom/hozonauto/multiwindow/MainActivity;->mediaView:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 611
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->mediaContainerLayout:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/MainActivity;->mediaView:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 613
    :cond_3
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isShowBigCardEnable()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 614
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->tbtBigCardLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v4}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 616
    :cond_4
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->faultBigCardLayout:Landroid/widget/FrameLayout;

    iget-boolean v2, p0, Lcom/hozonauto/multiwindow/MainActivity;->showSmallCard:Z

    if-eqz v2, :cond_5

    move v2, v4

    goto :goto_0

    :cond_5
    move v2, v3

    :goto_0
    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 617
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->fault_root_layout:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 619
    :cond_6
    :goto_1
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->mediaHolder:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    sget v2, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    sget v3, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->SMALL_CARD:I

    const/4 v5, 0x1

    if-ne v2, v3, :cond_7

    move v2, v5

    goto :goto_2

    :cond_7
    move v2, v4

    :goto_2
    invoke-virtual {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->onMusicCardSizeChanged(Z)V

    .line 620
    sget v0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    sget v2, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->BIG_CARD_HANDLER_LEFT:I

    const/4 v3, 0x2

    if-ne v0, v2, :cond_b

    .line 621
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->dockCardScrollLayout:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->getCurrentVisualPage()I

    move-result v0

    iput v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->dockCardPageWhenBecomeBig:I

    .line 622
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->handlerCenterView:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->rightView:Landroid/view/View;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/MainActivity;->cardLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    if-ne v0, v2, :cond_a

    .line 623
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->dockCardScrollLayout:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->getCurrentVisualPage()I

    move-result v0

    if-eq v0, v5, :cond_9

    if-ne v0, v3, :cond_8

    goto :goto_3

    :cond_8
    move v3, v5

    .line 628
    :cond_9
    :goto_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "refreshCard40,dockCardPage1="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 629
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    check-cast v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    invoke-virtual {v0, v3, v5}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->setOverridePage(IZ)V

    goto/16 :goto_6

    .line 631
    :cond_a
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    check-cast v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    invoke-virtual {v0, v4, v5}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->setOverridePage(IZ)V

    goto/16 :goto_6

    .line 633
    :cond_b
    sget v0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    sget v2, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->BIG_CARD_HANDLER_RIGHT:I

    if-ne v0, v2, :cond_f

    .line 634
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->dockCardScrollLayout:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->getCurrentVisualPage()I

    move-result v0

    iput v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->dockCardPageWhenBecomeBig:I

    .line 635
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->handlerCenterView:Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/map/nav/view/HandlerCenterView;->leftView:Landroid/view/View;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/MainActivity;->cardLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    if-ne v0, v2, :cond_e

    .line 636
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->dockCardScrollLayout:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->getCurrentVisualPage()I

    move-result v0

    if-eq v0, v5, :cond_d

    if-ne v0, v3, :cond_c

    goto :goto_4

    :cond_c
    move v3, v5

    .line 641
    :cond_d
    :goto_4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "refreshCard40,dockCardPage2="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 642
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    check-cast v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    invoke-virtual {v0, v3, v5}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->setOverridePage(IZ)V

    goto/16 :goto_6

    .line 644
    :cond_e
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    check-cast v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    invoke-virtual {v0, v4, v5}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->setOverridePage(IZ)V

    goto :goto_6

    .line 646
    :cond_f
    sget v0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    sget v2, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->SMALL_CARD:I

    if-ne v0, v2, :cond_14

    .line 647
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "refreshCard40,((WidgetVScrollLayout)srLayout).currentPage="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/MainActivity;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    check-cast v2, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    invoke-virtual {v2}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->getCurrentVisualPage()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ",dockCardPageWhenBecomeBig="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/hozonauto/multiwindow/MainActivity;->dockCardPageWhenBecomeBig:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 648
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    check-cast v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->getCurrentVisualPage()I

    move-result v0

    if-nez v0, :cond_11

    .line 649
    iget v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->dockCardPageWhenBecomeBig:I

    if-ne v0, v3, :cond_10

    .line 650
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->dockCardScrollLayout:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {v0, v5, v5}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->setOverridePage(IZ)V

    goto :goto_5

    .line 652
    :cond_10
    iget-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity;->dockCardScrollLayout:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {v1, v0, v5}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->setOverridePage(IZ)V

    goto :goto_5

    .line 654
    :cond_11
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    check-cast v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->getCurrentVisualPage()I

    move-result v0

    if-ne v0, v5, :cond_12

    .line 655
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->dockCardScrollLayout:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {v0, v4, v5}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->setOverridePage(IZ)V

    goto :goto_5

    .line 656
    :cond_12
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    check-cast v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->getCurrentVisualPage()I

    move-result v0

    if-ne v0, v3, :cond_13

    .line 657
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->dockCardScrollLayout:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {v0, v5, v5}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->setOverridePage(IZ)V

    .line 659
    :cond_13
    :goto_5
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    check-cast v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    invoke-virtual {v0, v4, v5}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->setOverridePage(IZ)V

    .line 661
    :cond_14
    :goto_6
    iget p1, p1, Lcom/hozonauto/commonbase/bean/CardSizeChange40Bean;->widgetVScrollOverridePage:I

    const/4 v0, -0x1

    if-eq p1, v0, :cond_15

    .line 662
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    check-cast v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    invoke-virtual {v0, p1, v5}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->setOverridePage(IZ)V

    .line 664
    :cond_15
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/MainActivity;->sendCompassWidgetBroadcast()V

    .line 665
    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->getInstance()Lcom/hozonauto/maplibs/navi/manager/CardShowManager;

    move-result-object p1

    sget v0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    sget v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->SMALL_CARD:I

    if-eq v0, v1, :cond_16

    move v0, v5

    goto :goto_7

    :cond_16
    move v0, v4

    :goto_7
    iget-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    check-cast v1, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->getCurrentVisualPage()I

    move-result v1

    if-nez v1, :cond_17

    move v4, v5

    :cond_17
    invoke-virtual {p1, v0, v4}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->updateSRCardExpandStatus(ZZ)V

    # sr_route_candidate_begin
    const/16 v8, 2
    invoke-static {v7, v8}, Lcom/hozonauto/multiwindow/MainActivity;->sRouteExit(Ljava/lang/Object;I)V
    # sr_route_candidate_end
    return-void
    # sr_route_candidate_begin
    :sr_business_end
    .catchall {:sr_business_start .. :sr_business_end} :sr_business_throw
    :sr_business_throw
    move-exception v8
    const/4 v0, -0x1
    invoke-static {v7, v0}, Lcom/hozonauto/multiwindow/MainActivity;->sRouteExit(Ljava/lang/Object;I)V
    throw v8
    # sr_route_candidate_end
.end method

.method public refreshShortcutButton(Lcom/hozonauto/commonbase/event/ShortcutButtonActionEvent;)V
    .locals 3
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 579
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 580
    sget v0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    sget v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->SMALL_CARD:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    .line 581
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->isFromEvent:Z

    .line 582
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "refreshShortcutButton----isShow="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p1, Lcom/hozonauto/commonbase/event/ShortcutButtonActionEvent;->isVisible:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "zzy"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 583
    new-instance v0, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$ipCu660qVgsV_LYDMa91Voru8mQ;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/multiwindow/-$$Lambda$MainActivity$ipCu660qVgsV_LYDMa91Voru8mQ;-><init>(Lcom/hozonauto/multiwindow/MainActivity;Lcom/hozonauto/commonbase/event/ShortcutButtonActionEvent;)V

    const-wide/16 v1, 0x12c

    invoke-static {v0, v1, v2}, Lcom/hozonauto/maplibs/utils/ThreadUtils;->post(Ljava/lang/Runnable;J)V

    :cond_0
    return-void
.end method

.method public sendCompassWidgetBroadcast()V
    .locals 8

    .line 184
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40OrEp36()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 185
    sget v0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    sget v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->BIG_CARD_HANDLER_LEFT:I

    const-string v2, "com.multiwindow.widgetAttached"

    const-string v3, "com.multiwindow.widgetDetached"

    const/4 v4, 0x2

    const/4 v5, 0x0

    const-string v6, "com.hozonauto.launcher/com.hozonauto.launcher.widget.CompassWidgetProvider"

    const-string v7, "name"

    if-eq v0, v1, :cond_5

    sget v0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    sget v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->BIG_CARD_HANDLER_RIGHT:I

    if-ne v0, v1, :cond_0

    goto :goto_3

    .line 197
    :cond_0
    sget v0, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->isSmallCard:I

    sget v1, Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;->SMALL_CARD:I

    if-ne v0, v1, :cond_7

    .line 198
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->dockCardScrollLayout:Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/view/CardScrollLayout;->getCurrentVisualPage()I

    move-result v0

    if-ne v0, v4, :cond_1

    .line 199
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 200
    invoke-virtual {v0, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 201
    invoke-virtual {p0, v0}, Landroid/app/Activity;->sendBroadcast(Landroid/content/Intent;)V

    goto :goto_0

    .line 203
    :cond_1
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 204
    invoke-virtual {v0, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 205
    invoke-virtual {p0, v0}, Landroid/app/Activity;->sendBroadcast(Landroid/content/Intent;)V

    .line 208
    :goto_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->fault_root_layout:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_2

    const/4 v0, 0x1

    goto :goto_1

    :cond_2
    move v0, v5

    .line 209
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sendCompassWidgetBroadcast isShow="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " isFromEvent: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/hozonauto/multiwindow/MainActivity;->isFromEvent:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "zzy"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 210
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/MainActivity;->isFromEvent:Z

    if-nez v1, :cond_4

    .line 211
    iget-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity;->vcWidgetButtonLayout:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_3

    const/16 v0, 0x8

    goto :goto_2

    :cond_3
    move v0, v5

    :goto_2
    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 213
    :cond_4
    iput-boolean v5, p0, Lcom/hozonauto/multiwindow/MainActivity;->isFromEvent:Z

    goto :goto_5

    .line 187
    :cond_5
    :goto_3
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    check-cast v0, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->getCurrentVisualPage()I

    move-result v0

    if-ne v0, v4, :cond_6

    .line 188
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 189
    invoke-virtual {v0, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 190
    invoke-virtual {p0, v0}, Landroid/app/Activity;->sendBroadcast(Landroid/content/Intent;)V

    goto :goto_4

    .line 192
    :cond_6
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 193
    invoke-virtual {v0, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 194
    invoke-virtual {p0, v0}, Landroid/app/Activity;->sendBroadcast(Landroid/content/Intent;)V

    .line 196
    :goto_4
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->vcWidgetButtonLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v5}, Landroid/widget/FrameLayout;->setVisibility(I)V

    :cond_7
    :goto_5
    return-void
.end method

.method public splitDragEnd(FF)V
    .locals 2

    .line 810
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "splitDragEnd,splitScreen="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity;->splitScreen:Lcom/hozonauto/splitscreenservice/ISplitScreenService;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "zzy"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 811
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->splitScreen:Lcom/hozonauto/splitscreenservice/ISplitScreenService;

    if-eqz v0, :cond_0

    .line 813
    :try_start_0
    invoke-interface {v0, p1, p2}, Lcom/hozonauto/splitscreenservice/ISplitScreenService;->splitDragEnd(FF)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 815
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public splitDragStart(FF)V
    .locals 2

    .line 788
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "splitDragStart,splitScreen="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity;->splitScreen:Lcom/hozonauto/splitscreenservice/ISplitScreenService;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "zzy"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 789
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->splitScreen:Lcom/hozonauto/splitscreenservice/ISplitScreenService;

    if-eqz v0, :cond_0

    .line 791
    :try_start_0
    invoke-interface {v0, p1, p2}, Lcom/hozonauto/splitscreenservice/ISplitScreenService;->splitDragStart(FF)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 793
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public splitDragging(FF)V
    .locals 2

    .line 799
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " splitDragging,splitScreen="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/MainActivity;->splitScreen:Lcom/hozonauto/splitscreenservice/ISplitScreenService;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "zzy"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 800
    iget-object v0, p0, Lcom/hozonauto/multiwindow/MainActivity;->splitScreen:Lcom/hozonauto/splitscreenservice/ISplitScreenService;

    if-eqz v0, :cond_0

    .line 802
    :try_start_0
    invoke-interface {v0, p1, p2}, Lcom/hozonauto/splitscreenservice/ISplitScreenService;->splitDragging(FF)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 804
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public switchPos(Lcom/hozonauto/commonbase/bean/SwitchPosBean;)V
    .locals 2
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 573
    iget-object p1, p0, Lcom/hozonauto/multiwindow/MainActivity;->srLayout:Lcom/hozonauto/multiwindow/map/nav/view/SplitConstraintLayout;

    check-cast p1, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/multiwindow/map/nav/view/WidgetVScrollLayout;->setOverridePage(IZ)V

    const-string p1, "MultiMainActivity"

    const-string v0, "srLayout SwitchPos"

    .line 574
    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static sRouteEnter(Ljava/lang/Object;III)Ljava/lang/Object;
    .locals 1
    :sr_try
    invoke-static {p0, p1, p2, p3}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->enter(Ljava/lang/Object;III)Ljava/lang/Object;
    move-result-object v0
    return-object v0
    :sr_end
    .catch Ljava/lang/Throwable; {:sr_try .. :sr_end} :sr_catch
    :sr_catch
    move-exception v0
    const/4 v0, 0x0
    return-object v0
.end method

.method private static sRouteExit(Ljava/lang/Object;I)V
    .locals 1
    :sr_try
    invoke-static {p0, p1}, Lcom/hozonauto/sr/util/SrRoutingDiagnostics;->exit(Ljava/lang/Object;I)V
    return-void
    :sr_end
    .catch Ljava/lang/Throwable; {:sr_try .. :sr_end} :sr_catch
    :sr_catch
    move-exception v0
    return-void
.end method
