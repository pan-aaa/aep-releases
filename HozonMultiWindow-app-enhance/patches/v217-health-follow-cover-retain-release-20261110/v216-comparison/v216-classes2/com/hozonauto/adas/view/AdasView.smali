.class public Lcom/hozonauto/adas/view/AdasView;
.super Landroid/widget/RelativeLayout;
.source "AdasView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/adas/view/AdasView$AdasSpdLayoutRunnable;
    }
.end annotation


# instance fields
.field private final mAccDistanceCardChangeRunnable:Ljava/lang/Runnable;

.field private mAdasSpdLayoutRunnable:Ljava/lang/Runnable;

.field private mBinding:Lcom/hozonauto/adas/databinding/NavLaneBinding;

.field mCardShowListener:Lcom/hozonauto/maplibs/navi/manager/CardShowManager$ICardShowListener;

.field private mContentResolver:Landroid/content/ContentResolver;

.field private mIsExpand:Z

.field private mIsSmallCard:Z

.field private mNavAlarmListener:Lcom/hozonauto/adas/INavAlarmListener;

.field private mSrSizeObserver:Landroid/database/ContentObserver;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    .line 55
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/adas/view/AdasView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x0

    .line 59
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/adas/view/AdasView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 63
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 76
    new-instance p2, Lcom/hozonauto/adas/view/AdasView$1;

    invoke-direct {p2, p0}, Lcom/hozonauto/adas/view/AdasView$1;-><init>(Lcom/hozonauto/adas/view/AdasView;)V

    iput-object p2, p0, Lcom/hozonauto/adas/view/AdasView;->mAccDistanceCardChangeRunnable:Ljava/lang/Runnable;

    .line 114
    new-instance p2, Lcom/hozonauto/adas/view/AdasView$2;

    new-instance p3, Landroid/os/Handler;

    invoke-direct {p3}, Landroid/os/Handler;-><init>()V

    invoke-direct {p2, p0, p3}, Lcom/hozonauto/adas/view/AdasView$2;-><init>(Lcom/hozonauto/adas/view/AdasView;Landroid/os/Handler;)V

    iput-object p2, p0, Lcom/hozonauto/adas/view/AdasView;->mSrSizeObserver:Landroid/database/ContentObserver;

    .line 204
    new-instance p2, Lcom/hozonauto/adas/view/AdasView$3;

    invoke-direct {p2, p0}, Lcom/hozonauto/adas/view/AdasView$3;-><init>(Lcom/hozonauto/adas/view/AdasView;)V

    iput-object p2, p0, Lcom/hozonauto/adas/view/AdasView;->mNavAlarmListener:Lcom/hozonauto/adas/INavAlarmListener;

    .line 270
    new-instance p2, Lcom/hozonauto/adas/view/AdasView$4;

    invoke-direct {p2, p0}, Lcom/hozonauto/adas/view/AdasView$4;-><init>(Lcom/hozonauto/adas/view/AdasView;)V

    iput-object p2, p0, Lcom/hozonauto/adas/view/AdasView;->mCardShowListener:Lcom/hozonauto/maplibs/navi/manager/CardShowManager$ICardShowListener;

    .line 64
    invoke-direct {p0, p1}, Lcom/hozonauto/adas/view/AdasView;->init(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/adas/view/AdasView;)Z
    .registers 1

    .line 41
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasView;->isSrSmallSize()Z

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lcom/hozonauto/adas/view/AdasView;)Lcom/hozonauto/adas/databinding/NavLaneBinding;
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/hozonauto/adas/view/AdasView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneBinding;

    return-object p0
.end method

.method static synthetic access$200(Lcom/hozonauto/adas/view/AdasView;)Z
    .registers 1

    .line 41
    iget-boolean p0, p0, Lcom/hozonauto/adas/view/AdasView;->mIsSmallCard:Z

    return p0
.end method

.method static synthetic access$202(Lcom/hozonauto/adas/view/AdasView;Z)Z
    .registers 2

    .line 41
    iput-boolean p1, p0, Lcom/hozonauto/adas/view/AdasView;->mIsSmallCard:Z

    return p1
.end method

.method static synthetic access$300(Lcom/hozonauto/adas/view/AdasView;)V
    .registers 1

    .line 41
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasView;->refreshAccDistanceCardSize()V

    return-void
.end method

.method static synthetic access$400(Lcom/hozonauto/adas/view/AdasView;)V
    .registers 1

    .line 41
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasView;->updateAdasSpeedLayout()V

    return-void
.end method

.method static synthetic access$600(Lcom/hozonauto/adas/view/AdasView;)Z
    .registers 1

    .line 41
    iget-boolean p0, p0, Lcom/hozonauto/adas/view/AdasView;->mIsExpand:Z

    return p0
.end method

.method static synthetic access$700(Lcom/hozonauto/adas/view/AdasView;ZZ)V
    .registers 3

    .line 41
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/adas/view/AdasView;->updateViewWithExpandStatus(ZZ)V

    return-void
.end method

.method private init(Landroid/content/Context;)V
    .registers 4

    const-string v0, "layout_inflater"

    .line 69
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    .line 70
    sget v0, Lcom/hozonauto/adas/R$layout;->nav_lane:I

    const/4 v1, 0x1

    invoke-virtual {p1, v0, p0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 71
    new-instance p1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p1, v0, v0}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 72
    invoke-static {p0}, Lcom/hozonauto/adas/databinding/NavLaneBinding;->bind(Landroid/view/View;)Lcom/hozonauto/adas/databinding/NavLaneBinding;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneBinding;

    return-void
.end method

.method private isSrSmallSize()Z
    .registers 4

    .line 330
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "muitiWindowSrSize"

    invoke-static {v0, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 331
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_16

    const-string v0, "00"

    :cond_16
    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 334
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 335
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    if-ne v2, v0, :cond_23

    move v1, v2

    :cond_23
    return v1
.end method

.method private refreshAccDistanceCardSize()V
    .registers 2

    .line 95
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasView;->mAccDistanceCardChangeRunnable:Ljava/lang/Runnable;

    invoke-static {v0}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method private updateAdasSpeedLayout()V
    .registers 3

    .line 152
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasView;->mAdasSpdLayoutRunnable:Ljava/lang/Runnable;

    if-nez v0, :cond_c

    .line 153
    new-instance v0, Lcom/hozonauto/adas/view/AdasView$AdasSpdLayoutRunnable;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/hozonauto/adas/view/AdasView$AdasSpdLayoutRunnable;-><init>(Lcom/hozonauto/adas/view/AdasView;Lcom/hozonauto/adas/view/AdasView$1;)V

    iput-object v0, p0, Lcom/hozonauto/adas/view/AdasView;->mAdasSpdLayoutRunnable:Ljava/lang/Runnable;

    .line 155
    :cond_c
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasView;->mAdasSpdLayoutRunnable:Ljava/lang/Runnable;

    invoke-static {v0}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method private updateViewWithExpandStatus(ZZ)V
    .registers 5

    .line 340
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 343
    :cond_7
    iget-boolean v0, p0, Lcom/hozonauto/adas/view/AdasView;->mIsExpand:Z

    if-ne v0, p1, :cond_c

    return-void

    .line 346
    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mCardShowListener onSRCardExpandStatusChanged isExpand="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ",isSrCardShow="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "Intelli_AdasView"

    invoke-static {v0, p2}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 347
    iput-boolean p1, p0, Lcom/hozonauto/adas/view/AdasView;->mIsExpand:Z

    .line 348
    iget-object p2, p0, Lcom/hozonauto/adas/view/AdasView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneBinding;

    iget-object p2, p2, Lcom/hozonauto/adas/databinding/NavLaneBinding;->adasTsrLight:Lcom/hozonauto/adas/view/TsrTrafficLightView;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Landroid/widget/RelativeLayout$LayoutParams;

    .line 349
    iget-boolean v0, p0, Lcom/hozonauto/adas/view/AdasView;->mIsExpand:Z

    if-eqz v0, :cond_48

    .line 350
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozonauto/adas/R$dimen;->px_30:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    float-to-int v0, v0

    iput v0, p2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    goto :goto_62

    .line 352
    :cond_48
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->getInstance()Lcom/hozonauto/maplibs/navi/manager/CardShowManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->isTbtShow()Z

    move-result v1

    if-eqz v1, :cond_59

    sget v1, Lcom/hozonauto/adas/R$dimen;->px_72:I

    goto :goto_5b

    :cond_59
    sget v1, Lcom/hozonauto/adas/R$dimen;->px_30:I

    :goto_5b
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    float-to-int v0, v0

    iput v0, p2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 355
    :goto_62
    iget-object p2, p0, Lcom/hozonauto/adas/view/AdasView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneBinding;

    iget-object p2, p2, Lcom/hozonauto/adas/databinding/NavLaneBinding;->laneSpeed:Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Landroid/widget/RelativeLayout$LayoutParams;

    .line 356
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-eqz p1, :cond_75

    sget v1, Lcom/hozonauto/adas/R$dimen;->adas_state_icon_expand_right:I

    goto :goto_77

    :cond_75
    sget v1, Lcom/hozonauto/adas/R$dimen;->adas_state_icon_marginLeft:I

    :goto_77
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    float-to-int v0, v0

    iput v0, p2, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    .line 357
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneBinding;->laneSpeed:Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 359
    iget-object p2, p0, Lcom/hozonauto/adas/view/AdasView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneBinding;

    iget-object p2, p2, Lcom/hozonauto/adas/databinding/NavLaneBinding;->laneLeftDiv:Landroid/widget/LinearLayout;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz p1, :cond_9d

    .line 360
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozonauto/adas/R$dimen;->adas_state_icon_expand_left:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    float-to-int v0, v0

    goto :goto_9e

    :cond_9d
    const/4 v0, 0x0

    :goto_9e
    iput v0, p2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 361
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneBinding;->laneLeftDiv:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 363
    iget-object p2, p0, Lcom/hozonauto/adas/view/AdasView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneBinding;

    iget-object p2, p2, Lcom/hozonauto/adas/databinding/NavLaneBinding;->adasAlarm:Lcom/hozonauto/adas/view/AlarmView;

    invoke-virtual {p2, p1}, Lcom/hozonauto/adas/view/AlarmView;->updateAlarmViewWithExpandStatus(Z)V

    return-void
.end method


# virtual methods
.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 41
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/RelativeLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
    .registers 2

    .line 41
    invoke-super {p0}, Landroid/widget/RelativeLayout;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    return-object v0
.end method

.method protected onAttachedToWindow()V
    .registers 5

    .line 100
    invoke-super {p0}, Landroid/widget/RelativeLayout;->onAttachedToWindow()V

    .line 102
    invoke-static {}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->getInstance()Lcom/hozonauto/adas/IntelligenceDrivingManager;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasView;->mNavAlarmListener:Lcom/hozonauto/adas/INavAlarmListener;

    invoke-virtual {v0, v1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->addNaviAlarmListener(Lcom/hozonauto/adas/INavAlarmListener;)V

    .line 103
    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->getInstance()Lcom/hozonauto/maplibs/navi/manager/CardShowManager;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasView;->mCardShowListener:Lcom/hozonauto/maplibs/navi/manager/CardShowManager$ICardShowListener;

    invoke-virtual {v0, v1}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->addListener(Lcom/hozonauto/maplibs/navi/manager/CardShowManager$ICardShowListener;)V

    .line 104
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    if-nez v0, :cond_1c

    return-void

    .line 107
    :cond_1c
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasView;->mContentResolver:Landroid/content/ContentResolver;

    if-nez v0, :cond_2a

    .line 108
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/adas/view/AdasView;->mContentResolver:Landroid/content/ContentResolver;

    .line 110
    :cond_2a
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasView;->mContentResolver:Landroid/content/ContentResolver;

    const-string v1, "muitiWindowSrSize"

    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/hozonauto/adas/view/AdasView;->mSrSizeObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 3

    .line 160
    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    .line 162
    invoke-static {}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->getInstance()Lcom/hozonauto/adas/IntelligenceDrivingManager;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasView;->mNavAlarmListener:Lcom/hozonauto/adas/INavAlarmListener;

    invoke-virtual {v0, v1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->removeNaviAlarmListener(Lcom/hozonauto/adas/INavAlarmListener;)V

    .line 163
    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->getInstance()Lcom/hozonauto/maplibs/navi/manager/CardShowManager;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasView;->mCardShowListener:Lcom/hozonauto/maplibs/navi/manager/CardShowManager$ICardShowListener;

    invoke-virtual {v0, v1}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->removeListener(Lcom/hozonauto/maplibs/navi/manager/CardShowManager$ICardShowListener;)V

    .line 164
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    if-nez v0, :cond_1c

    return-void

    .line 167
    :cond_1c
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasView;->mContentResolver:Landroid/content/ContentResolver;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasView;->mSrSizeObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    return-void
.end method

.method public onStop()V
    .registers 2

    .line 177
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneBinding;

    if-eqz v0, :cond_9

    .line 178
    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneBinding;->laneSpeed:Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;

    invoke-virtual {v0}, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->releasePageView()V

    :cond_9
    return-void
.end method

.method public setRoadLimitSpeed(Ljava/lang/String;)V
    .registers 3

    .line 171
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneBinding;

    if-eqz v0, :cond_9

    .line 172
    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneBinding;->laneSpeed:Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;

    invoke-virtual {v0, p1}, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->setRoadLimitSpeed(Ljava/lang/String;)V

    :cond_9
    return-void
.end method

.method public showAdasFaultDetailDialog()V
    .registers 2

    .line 321
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneBinding;->adasAlarm:Lcom/hozonauto/adas/view/AlarmView;

    invoke-virtual {v0}, Lcom/hozonauto/adas/view/AlarmView;->showAdasFaultDetailDialog()V

    return-void
.end method
