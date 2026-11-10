.class public Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;
.super Landroid/widget/LinearLayout;
.source "SplitGuidanceTbtFloatingView.java"

# interfaces
.implements Lcom/hozonauto/maplibs/navi/listener/ITbtInfoListener;
.implements Lcom/hozonauto/maplibs/navi/NavServiceManager$ConnectListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView$ICardScrollListsener;,
        Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView$ViewVisibilityChangeListener;
    }
.end annotation


# instance fields
.field private cardScrollListsener:Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView$ICardScrollListsener;

.field private listener:Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView$ViewVisibilityChangeListener;

.field private mArriveTime:Landroid/widget/TextView;

.field private mContext:Landroid/content/Context;

.field private mFontFamily:Ljava/lang/String;

.field private mGuidanceRoadInfoView:Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadInfoView;

.field private mGuidanceRoadLineInfo:Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadLineFloatingCard;

.field private mGuidanceSgIn:Landroid/widget/TextView;

.field private mGuidanceSgTurnDistance:Landroid/widget/TextView;

.field private mGuidanceSgTurnIcon:Landroid/widget/ImageView;

.field private mGuidanceSgTurnStreet:Landroid/widget/TextView;

.field private mGuidanceSgUnit:Landroid/widget/TextView;

.field private mHandler:Landroid/os/Handler;

.field private mIsOnShowBigCard:Z

.field private mNavInfoServiceManager:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;

.field private mNeExitDirectionInfo:Lcom/hozonauto/maplibs/navinfo/NeHighInfo;

.field private mNow:Ljava/lang/String;

.field private mRemainMileage:Landroid/widget/TextView;

.field private mRemainTime:Landroid/widget/TextView;

.field private mShowCardRunnable:Ljava/lang/Runnable;

.field private mStatus:I

.field private mTbtInfo:Landroidx/constraintlayout/widget/ConstraintLayout;

.field private mTollExitEnter:Landroid/widget/TextView;

.field private tbtOpenTime:J

.field private theme:Landroid/content/res/Resources$Theme;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 98
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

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

    .line 102
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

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

    .line 106
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x1

    .line 61
    iput p2, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mStatus:I

    const-string p2, "\u73b0\u5728"

    .line 64
    iput-object p2, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mNow:Ljava/lang/String;

    const-string p2, ""

    .line 70
    iput-object p2, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mFontFamily:Ljava/lang/String;

    .line 88
    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p3

    invoke-direct {p2, p3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p2, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mHandler:Landroid/os/Handler;

    .line 89
    new-instance p2, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView$1;

    invoke-direct {p2, p0}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView$1;-><init>(Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;)V

    iput-object p2, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mShowCardRunnable:Ljava/lang/Runnable;

    .line 107
    iput-object p1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mContext:Landroid/content/Context;

    .line 108
    invoke-virtual {p0, p1}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->init(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;)V
    .registers 1

    .line 54
    invoke-direct {p0}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->switchStatusShow()V

    return-void
.end method

.method static synthetic access$100(Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;)V
    .registers 1

    .line 54
    invoke-direct {p0}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->resetTbtOpenTime()V

    return-void
.end method

.method private getTbtDistanceColor()I
    .registers 3

    .line 411
    iget-object v0, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mContext:Landroid/content/Context;

    sget v1, Lcom/hozonauto/maplibs/R$color;->function_color_link_default:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getColor(I)I

    move-result v0

    return v0
.end method

.method private isReadTbt()Z
    .registers 2

    .line 415
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method private resetTbtOpenTime()V
    .registers 3

    const-wide/16 v0, 0x0

    .line 419
    iput-wide v0, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->tbtOpenTime:J

    return-void
.end method

.method private showCard(I)V
    .registers 5

    .line 250
    iget v0, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mStatus:I

    const-string v1, "SplitGuidanceTbtFloatingView"

    if-ne v0, p1, :cond_c

    const-string p1, "\u76f8\u540c\u72b6\u6001 return"

    .line 251
    invoke-static {v1, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 258
    :cond_c
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNAppInfoUtils;->getAppForeground()Ljava/lang/String;

    move-result-object v0

    const-string v2, "com.hozon.screensaver.ui.screen.ScreenSaverActivity"

    .line 259
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_40

    const-string v2, "com.hozonauto.launcher.hvac.collinear.NavMainActivity"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_21

    goto :goto_40

    .line 264
    :cond_21
    iput p1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mStatus:I

    const/4 v0, 0x3

    if-ne p1, v0, :cond_3c

    const-string p1, "\u5ef6\u65f6250ms \u9690\u85cf"

    .line 266
    invoke-static {v1, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 267
    iget-object p1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mHandler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mShowCardRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 268
    iget-object p1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mHandler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mShowCardRunnable:Ljava/lang/Runnable;

    const-wide/16 v1, 0xfa

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_3f

    .line 270
    :cond_3c
    invoke-direct {p0}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->switchStatusShow()V

    :goto_3f
    return-void

    :cond_40
    :goto_40
    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, p1, v2

    const-string v0, "\u524d\u53f0\u5e94\u7528 \u672a\u5168\u90e8\u906e\u6321\u5730\u56fe :{?}"

    .line 260
    invoke-static {v1, v0, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/16 p1, 0x8

    .line 261
    invoke-virtual {p0, p1}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->setVisibility(I)V

    return-void
.end method

.method private switchStatusShow()V
    .registers 9

    .line 276
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/Object;

    .line 277
    iget v2, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mStatus:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v4, 0x1

    aput-object v2, v1, v4

    iget-object v2, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->cardScrollListsener:Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView$ICardScrollListsener;

    const/4 v5, 0x2

    aput-object v2, v1, v5

    iget-boolean v2, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mIsOnShowBigCard:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const/4 v6, 0x3

    aput-object v2, v1, v6

    const-string v2, "SplitGuidanceTbtFloatingView"

    const-string v7, " showCard status : {?},visibility : {?} , cardScrollListsener:{?} , mIsOnShowBigCard : {?}"

    invoke-static {v2, v7, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 278
    iget v1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mStatus:I

    if-eqz v1, :cond_62

    if-eq v1, v4, :cond_62

    if-eq v1, v5, :cond_37

    if-eq v1, v6, :cond_62

    goto :goto_88

    :cond_37
    if-eqz v0, :cond_88

    .line 300
    iget-object v0, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->cardScrollListsener:Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView$ICardScrollListsener;

    if-eqz v0, :cond_42

    .line 301
    invoke-interface {v0, v4}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView$ICardScrollListsener;->getPageAfterTbtChanged(Z)I

    move-result v0

    goto :goto_43

    :cond_42
    move v0, v3

    .line 303
    :goto_43
    invoke-virtual {p0, v3}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->setVisibility(I)V

    .line 304
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->tbtOpenTime:J

    .line 305
    iget-object v1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->listener:Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView$ViewVisibilityChangeListener;

    if-eqz v1, :cond_53

    .line 306
    invoke-interface {v1, v4}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView$ViewVisibilityChangeListener;->changed(Z)V

    .line 308
    :cond_53
    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->getInstance()Lcom/hozonauto/maplibs/navi/manager/CardShowManager;

    move-result-object v1

    invoke-virtual {v1, v4}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->updateTbtShow(Z)V

    .line 309
    iget-object v1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->cardScrollListsener:Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView$ICardScrollListsener;

    if-eqz v1, :cond_88

    .line 310
    invoke-interface {v1, v0, v4}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView$ICardScrollListsener;->setOverridePage(IZ)V

    goto :goto_88

    :cond_62
    const/16 v1, 0x8

    if-eq v0, v1, :cond_88

    .line 284
    iget-object v0, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->cardScrollListsener:Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView$ICardScrollListsener;

    if-eqz v0, :cond_6f

    .line 285
    invoke-interface {v0, v3}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView$ICardScrollListsener;->getPageAfterTbtChanged(Z)I

    move-result v0

    goto :goto_70

    :cond_6f
    move v0, v3

    .line 287
    :goto_70
    invoke-virtual {p0, v1}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->setVisibility(I)V

    .line 288
    iget-object v1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->listener:Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView$ViewVisibilityChangeListener;

    if-eqz v1, :cond_7a

    .line 289
    invoke-interface {v1, v3}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView$ViewVisibilityChangeListener;->changed(Z)V

    .line 291
    :cond_7a
    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->getInstance()Lcom/hozonauto/maplibs/navi/manager/CardShowManager;

    move-result-object v1

    invoke-virtual {v1, v3}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->updateTbtShow(Z)V

    .line 292
    iget-object v1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->cardScrollListsener:Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView$ICardScrollListsener;

    if-eqz v1, :cond_88

    .line 293
    invoke-interface {v1, v0, v4}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView$ICardScrollListsener;->setOverridePage(IZ)V

    :cond_88
    :goto_88
    return-void
.end method

.method private updatePassageway()V
    .registers 4

    .line 370
    iget-object v0, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mNeExitDirectionInfo:Lcom/hozonauto/maplibs/navinfo/NeHighInfo;

    if-eqz v0, :cond_4d

    iget-boolean v0, v0, Lcom/hozonauto/maplibs/navinfo/NeHighInfo;->showInfo:Z

    if-eqz v0, :cond_4d

    .line 371
    iget-object v0, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mTollExitEnter:Landroid/widget/TextView;

    if-eqz v0, :cond_1f

    const/4 v1, 0x0

    .line 372
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 373
    iget-object v0, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mTollExitEnter:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mNeExitDirectionInfo:Lcom/hozonauto/maplibs/navinfo/NeHighInfo;

    iget-object v2, v1, Lcom/hozonauto/maplibs/navinfo/NeHighInfo;->entranceExit:Ljava/lang/String;

    iget-object v1, v1, Lcom/hozonauto/maplibs/navinfo/NeHighInfo;->exitNameInfo:Ljava/util/ArrayList;

    invoke-static {v2, v1}, Lcom/hozonauto/maplibs/utils/Utils;->getExitEnterInfo(Ljava/lang/String;Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 376
    :cond_1f
    iget-object v0, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mNeExitDirectionInfo:Lcom/hozonauto/maplibs/navinfo/NeHighInfo;

    iget-object v0, v0, Lcom/hozonauto/maplibs/navinfo/NeHighInfo;->directionInfo:Ljava/util/ArrayList;

    if-eqz v0, :cond_56

    .line 378
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_56

    .line 379
    invoke-virtual {v0}, Ljava/util/ArrayList;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    const-string v2, "["

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "]"

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ", "

    const-string v2, ","

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 380
    iget-object v1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mGuidanceSgTurnStreet:Landroid/widget/TextView;

    if-eqz v1, :cond_56

    .line 381
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_56

    .line 385
    :cond_4d
    iget-object v0, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mTollExitEnter:Landroid/widget/TextView;

    if-eqz v0, :cond_56

    const/16 v1, 0x8

    .line 386
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_56
    :goto_56
    return-void
.end method

.method private updateRemainInfo(Lcom/hozonauto/maplibs/navinfo/TbtInfo;)V
    .registers 9

    .line 392
    iget v0, p1, Lcom/hozonauto/maplibs/navinfo/TbtInfo;->routeRemainDis:I

    .line 393
    iget p1, p1, Lcom/hozonauto/maplibs/navinfo/TbtInfo;->routeRemainTime:I

    const-string v1, ""

    if-lez v0, :cond_2e

    .line 397
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 398
    sget-object v2, Lcom/hozonauto/maplibs/utils/StringUtils$UnitLangEnum;->ZH:Lcom/hozonauto/maplibs/utils/StringUtils$UnitLangEnum;

    invoke-static {v0, v2, v1}, Lcom/hozonauto/maplibs/utils/StringUtils;->formatDistance(ILcom/hozonauto/maplibs/utils/StringUtils$UnitLangEnum;Ljava/lang/StringBuilder;)V

    .line 399
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    sget v3, Lcom/hozonauto/maplibs/R$string;->rg_sg_after_meters:I

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v1, v4, v5

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 400
    invoke-static {v1}, Lcom/hozonauto/maplibs/utils/NaviUiUtil;->getDistance(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 401
    invoke-static {v1}, Lcom/hozonauto/maplibs/utils/NaviUiUtil;->getDistanceUnit(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object v6, v2

    move-object v2, v1

    move-object v1, v6

    goto :goto_2f

    :cond_2e
    move-object v2, v1

    .line 403
    :goto_2f
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "routeReDis :"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ",remainDistanceUnit2 :"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ",routeTime :"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ",totalDis :"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "SplitGuidanceTbtFloatingView"

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    int-to-long v3, p1

    .line 404
    invoke-static {v3, v4}, Lcom/hozonauto/maplibs/utils/Utils;->formatTimeTotal(J)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->getTbtDistanceColor()I

    move-result v3

    iget-object v4, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mFontFamily:Ljava/lang/String;

    const-string v5, "0123456789:."

    invoke-static {v0, v5, v3, v4}, Lcom/hozonauto/maplibs/utils/Utils;->getColorText(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Landroid/text/SpannableStringBuilder;

    move-result-object v0

    .line 405
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->getTbtDistanceColor()I

    move-result v2

    iget-object v3, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mFontFamily:Ljava/lang/String;

    invoke-static {v1, v5, v2, v3}, Lcom/hozonauto/maplibs/utils/Utils;->getColorText(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Landroid/text/SpannableStringBuilder;

    move-result-object v1

    .line 406
    invoke-static {p1}, Lcom/hozonauto/maplibs/utils/NaviUiUtil;->getRoadArriveTime(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->getTbtDistanceColor()I

    move-result v2

    iget-object v3, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mFontFamily:Ljava/lang/String;

    invoke-static {p1, v5, v2, v3}, Lcom/hozonauto/maplibs/utils/Utils;->getColorText(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    .line 407
    iget-object v2, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mGuidanceRoadInfoView:Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadInfoView;

    invoke-virtual {v2, v0, v1, p1}, Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadInfoView;->updateData(Landroid/text/SpannableStringBuilder;Landroid/text/SpannableStringBuilder;Landroid/text/SpannableStringBuilder;)V

    return-void
.end method


# virtual methods
.method public addChangeListener(Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView$ViewVisibilityChangeListener;)V
    .registers 3

    .line 162
    iput-object p1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->listener:Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView$ViewVisibilityChangeListener;

    if-eqz p1, :cond_10

    .line 164
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    invoke-interface {p1, v0}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView$ViewVisibilityChangeListener;->changed(Z)V

    :cond_10
    return-void
.end method

.method protected bridge synthetic generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 54
    invoke-super {p0}, Landroid/widget/LinearLayout;->generateDefaultLayoutParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 54
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 54
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
    .registers 2

    .line 54
    invoke-super {p0}, Landroid/widget/LinearLayout;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    return-object v0
.end method

.method public getTbtDisplayDuration()J
    .registers 5

    .line 428
    iget-wide v0, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->tbtOpenTime:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Lcom/hozonauto/commonbase/utils/XNTimeUtils;->getDurationTimeSecond(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public init(Landroid/content/Context;)V
    .registers 5

    const-string v0, "layout_inflater"

    .line 127
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    .line 129
    sget v1, Lcom/hozonauto/maplibs/R$layout;->split_guidance_tbt_floating_41:I

    const/4 v2, 0x1

    invoke-virtual {v0, v1, p0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 130
    sget v1, Lcom/hozonauto/maplibs/R$id;->guidance_sg_turn_icon:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mGuidanceSgTurnIcon:Landroid/widget/ImageView;

    .line 131
    sget v1, Lcom/hozonauto/maplibs/R$id;->guidance_sg_turn_distance:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mGuidanceSgTurnDistance:Landroid/widget/TextView;

    .line 132
    sget v1, Lcom/hozonauto/maplibs/R$id;->guidance_sg_unit:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mGuidanceSgUnit:Landroid/widget/TextView;

    .line 133
    sget v1, Lcom/hozonauto/maplibs/R$id;->guidance_sg_in:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mGuidanceSgIn:Landroid/widget/TextView;

    .line 134
    sget v1, Lcom/hozonauto/maplibs/R$id;->toll_exit_enter:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mTollExitEnter:Landroid/widget/TextView;

    .line 135
    sget v1, Lcom/hozonauto/maplibs/R$id;->guidance_sg_turn_street:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mGuidanceSgTurnStreet:Landroid/widget/TextView;

    .line 136
    sget v1, Lcom/hozonauto/maplibs/R$id;->remain_time:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mRemainTime:Landroid/widget/TextView;

    .line 137
    sget v1, Lcom/hozonauto/maplibs/R$id;->remain_mileage:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mRemainMileage:Landroid/widget/TextView;

    .line 138
    sget v1, Lcom/hozonauto/maplibs/R$id;->arrive_time:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mArriveTime:Landroid/widget/TextView;

    .line 139
    sget v1, Lcom/hozonauto/maplibs/R$id;->guidance_road_line_info:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadLineFloatingCard;

    iput-object v1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mGuidanceRoadLineInfo:Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadLineFloatingCard;

    .line 140
    sget v1, Lcom/hozonauto/maplibs/R$id;->guidance_road_info_view:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadInfoView;

    iput-object v1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mGuidanceRoadInfoView:Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadInfoView;

    .line 141
    sget v1, Lcom/hozonauto/maplibs/R$id;->tbt_info:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/constraintlayout/widget/ConstraintLayout;

    iput-object v1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mTbtInfo:Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 142
    sget v1, Lcom/hozonauto/maplibs/R$id;->guidance_tbt_info_rl:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    .line 143
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v1

    if-nez v1, :cond_a2

    .line 144
    invoke-static {}, Lcom/hozonauto/commonbase/utils/ResUtil;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/maplibs/R$drawable;->shadow_small_surface:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 146
    :cond_a2
    new-instance v0, Landroid/view/ContextThemeWrapper;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {p1}, Lcom/hozonauto/maplibs/utils/TbtThemeStyleUtils;->getThemeResId(Landroid/content/Context;)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    .line 147
    invoke-virtual {v0}, Landroid/view/ContextThemeWrapper;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->theme:Landroid/content/res/Resources$Theme;

    .line 148
    sget v0, Lcom/hozonauto/maplibs/R$string;->font_family_number_en:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mFontFamily:Ljava/lang/String;

    const/16 p1, 0x8

    .line 149
    invoke-virtual {p0, p1}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->setVisibility(I)V

    .line 150
    new-instance p1, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView$2;

    invoke-direct {p1, p0}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView$2;-><init>(Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;)V

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 158
    invoke-static {}, Lcom/hozonauto/maplibs/navi/NavServiceManager;->get()Lcom/hozonauto/maplibs/navi/NavServiceManager;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/hozonauto/maplibs/navi/NavServiceManager;->addConnectListener(Lcom/hozonauto/maplibs/navi/NavServiceManager$ConnectListener;)V

    return-void
.end method

.method protected onAttachedToWindow()V
    .registers 3

    .line 321
    invoke-super {p0}, Landroid/widget/LinearLayout;->onAttachedToWindow()V

    .line 322
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " onAttachedToWindow "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SplitGuidanceTbtFloatingView"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onCardStatusChanged(I)V
    .registers 4

    .line 209
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " onCardStatusChanged status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SplitGuidanceTbtFloatingView"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 210
    invoke-direct {p0, p1}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->showCard(I)V

    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 5

    .line 447
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 448
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onConfigurationChanged : "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/hozonauto/maplibs/utils/ThemeUtils;->isNight()Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SplitGuidanceTbtFloatingView"

    invoke-static {v0, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 449
    iget-object p1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mGuidanceRoadInfoView:Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadInfoView;

    if-eqz p1, :cond_2e

    .line 450
    invoke-static {}, Lcom/hozonauto/commonbase/utils/ResUtil;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozonauto/maplibs/R$drawable;->split_guidance_tbt_floating_bg:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 453
    :cond_2e
    iget-object p1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mGuidanceRoadLineInfo:Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadLineFloatingCard;

    if-eqz p1, :cond_3f

    .line 454
    invoke-static {}, Lcom/hozonauto/commonbase/utils/ResUtil;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozonauto/maplibs/R$drawable;->split_guidance_tbt_floating_bg:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 457
    :cond_3f
    iget-object p1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mTbtInfo:Landroidx/constraintlayout/widget/ConstraintLayout;

    if-eqz p1, :cond_50

    .line 458
    invoke-static {}, Lcom/hozonauto/commonbase/utils/ResUtil;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozonauto/maplibs/R$drawable;->neutral_color_background_surface_secondary:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 461
    :cond_50
    iget-object p1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mGuidanceSgTurnDistance:Landroid/widget/TextView;

    if-eqz p1, :cond_61

    .line 462
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/hozonauto/maplibs/R$color;->function_color_link_default:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 465
    :cond_61
    iget-object p1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mTollExitEnter:Landroid/widget/TextView;

    const/4 v0, 0x0

    if-eqz p1, :cond_77

    .line 466
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/maplibs/R$dimen;->caption_mini:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 469
    :cond_77
    iget-object p1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mGuidanceSgUnit:Landroid/widget/TextView;

    if-eqz p1, :cond_9b

    .line 470
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozonauto/maplibs/R$color;->neutral_color_text_secondary:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 471
    iget-object p1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mGuidanceSgUnit:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/maplibs/R$dimen;->caption_mini:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 473
    :cond_9b
    iget-object p1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mGuidanceSgIn:Landroid/widget/TextView;

    if-eqz p1, :cond_bf

    .line 474
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozonauto/maplibs/R$color;->neutral_color_text_secondary:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 475
    iget-object p1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mGuidanceSgIn:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/maplibs/R$dimen;->caption_mini:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 477
    :cond_bf
    iget-object p1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mGuidanceSgTurnStreet:Landroid/widget/TextView;

    if-eqz p1, :cond_e3

    .line 478
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozonauto/maplibs/R$color;->neutral_color_text_primary:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 479
    iget-object p1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mGuidanceSgTurnStreet:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/maplibs/R$dimen;->body_small:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_e3
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 3

    .line 327
    invoke-super {p0}, Landroid/widget/LinearLayout;->onDetachedFromWindow()V

    .line 328
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " onDetachedFromWindow"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SplitGuidanceTbtFloatingView"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onHighWayInfo(Lcom/hozonauto/maplibs/navinfo/NeHighInfo;)V
    .registers 5

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string v1, "SplitGuidanceTbtFloatingView"

    const-string v2, "highInfo:{?}"

    .line 215
    invoke-static {v1, v2, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 216
    iput-object p1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mNeExitDirectionInfo:Lcom/hozonauto/maplibs/navinfo/NeHighInfo;

    return-void
.end method

.method public onServiceConnected()V
    .registers 3

    const-string v0, "SplitGuidanceTbtFloatingView"

    const-string v1, " onServiceConnected"

    .line 171
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 172
    invoke-static {}, Lcom/hozonauto/maplibs/navi/NavServiceManager;->get()Lcom/hozonauto/maplibs/navi/NavServiceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/maplibs/navi/NavServiceManager;->getNavInfoServiceManager()Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mNavInfoServiceManager:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;

    if-eqz v0, :cond_16

    .line 174
    invoke-virtual {v0, p0}, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;->addListener(Lcom/hozonauto/maplibs/navi/listener/ITbtInfoListener;)V

    :cond_16
    return-void
.end method

.method public onServiceDisconnected()V
    .registers 3

    const-string v0, "SplitGuidanceTbtFloatingView"

    const-string v1, " onServiceDisconnected"

    .line 180
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 181
    invoke-direct {p0, v0}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->showCard(I)V

    .line 182
    iget-object v0, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mNavInfoServiceManager:Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;

    if-eqz v0, :cond_12

    .line 183
    invoke-virtual {v0, p0}, Lcom/hozonauto/maplibs/navi/manager/NavInfoServiceManager;->removeListener(Lcom/hozonauto/maplibs/navi/listener/ITbtInfoListener;)V

    :cond_12
    return-void
.end method

.method public onSignalInfo(II)V
    .registers 7

    const/4 v0, 0x1

    if-ne p1, v0, :cond_5a

    .line 222
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v1

    if-nez v1, :cond_5a

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    .line 223
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v2, v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v2, v0

    const-string p1, "SplitGuidanceTbtFloatingView"

    const-string v0, "type:{?},signal:{?}"

    invoke-static {p1, v0, v2}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p2, :cond_4a

    if-eq p2, v1, :cond_39

    const/4 p1, 0x3

    if-eq p2, p1, :cond_28

    goto :goto_5a

    .line 234
    :cond_28
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p0}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->getTbtDisplayDuration()J

    move-result-wide v0

    const-string p2, "\u56de\u5230\u5bfc\u822a"

    invoke-virtual {p1, p2, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->sendTbtFloatingClose(Ljava/lang/String;J)V

    .line 235
    invoke-direct {p0}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->resetTbtOpenTime()V

    goto :goto_5a

    .line 230
    :cond_39
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p0}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->getTbtDisplayDuration()J

    move-result-wide v0

    const-string p2, "\u5bfc\u822a\u81ea\u52a8\u7ed3\u675f"

    invoke-virtual {p1, p2, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->sendTbtFloatingClose(Ljava/lang/String;J)V

    .line 231
    invoke-direct {p0}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->resetTbtOpenTime()V

    goto :goto_5a

    .line 226
    :cond_4a
    invoke-static {}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getInstance()Lcom/hozonauto/commonbase/tracking/TrackingController;

    move-result-object p1

    invoke-virtual {p0}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->getTbtDisplayDuration()J

    move-result-wide v0

    const-string p2, "\u8bed\u97f3\u7ed3\u675f"

    invoke-virtual {p1, p2, v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->sendTbtFloatingClose(Ljava/lang/String;J)V

    .line 227
    invoke-direct {p0}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->resetTbtOpenTime()V

    :cond_5a
    :goto_5a
    return-void
.end method

.method public onUpdateLaneInfo(Lcom/hozonauto/maplibs/navinfo/LaneInfo;)V
    .registers 5

    .line 201
    invoke-direct {p0}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->isReadTbt()Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 202
    iget-object v0, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mGuidanceRoadLineInfo:Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadLineFloatingCard;

    const/4 v1, 0x0

    if-eqz p1, :cond_d

    const/4 v2, 0x1

    goto :goto_e

    :cond_d
    move v2, v1

    :goto_e
    invoke-virtual {v0, v2, p1}, Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadLineFloatingCard;->onUpdateLaneInfo(ZLcom/hozonauto/maplibs/navinfo/LaneInfo;)V

    .line 203
    iget-object v0, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mGuidanceRoadInfoView:Lcom/hozonauto/maplibs/traffic/SplitGuidanceRoadInfoView;

    if-eqz p1, :cond_17

    const/16 v1, 0x8

    :cond_17
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    :cond_1a
    return-void
.end method

.method public onUpdateTbtInfo(Lcom/hozonauto/maplibs/navinfo/TbtInfo;)V
    .registers 3

    if-eqz p1, :cond_7

    const/4 v0, 0x2

    .line 190
    invoke-direct {p0, v0}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->showCard(I)V

    goto :goto_b

    :cond_7
    const/4 v0, 0x1

    .line 192
    invoke-direct {p0, v0}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->showCard(I)V

    .line 194
    :goto_b
    invoke-direct {p0}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->isReadTbt()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 195
    invoke-virtual {p0, p1}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->updateTbtInfo(Lcom/hozonauto/maplibs/navinfo/TbtInfo;)V

    :cond_14
    return-void
.end method

.method public setCardScrollListsener(Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView$ICardScrollListsener;)V
    .registers 2

    .line 112
    iput-object p1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->cardScrollListsener:Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView$ICardScrollListsener;

    return-void
.end method

.method public setOnShowBigCard(Z)V
    .registers 2

    .line 442
    iput-boolean p1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mIsOnShowBigCard:Z

    return-void
.end method

.method public setVisibility(I)V
    .registers 3

    .line 117
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 118
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_15

    .line 119
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 122
    :cond_15
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method public updateTbtInfo(Lcom/hozonauto/maplibs/navinfo/TbtInfo;)V
    .registers 7

    if-eqz p1, :cond_92

    .line 333
    iget v0, p1, Lcom/hozonauto/maplibs/navinfo/TbtInfo;->remainDistance:I

    .line 334
    iget-object v1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mNow:Ljava/lang/String;

    const/16 v2, 0x14

    const/4 v3, 0x0

    if-le v0, v2, :cond_2d

    .line 337
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 338
    sget-object v2, Lcom/hozonauto/maplibs/utils/StringUtils$UnitLangEnum;->ZH:Lcom/hozonauto/maplibs/utils/StringUtils$UnitLangEnum;

    invoke-static {v0, v2, v1}, Lcom/hozonauto/maplibs/utils/StringUtils;->formatDistance(ILcom/hozonauto/maplibs/utils/StringUtils$UnitLangEnum;Ljava/lang/StringBuilder;)V

    .line 339
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v2, Lcom/hozonauto/maplibs/R$string;->format_meters:I

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v1, v4, v3

    invoke-virtual {v0, v2, v4}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 340
    invoke-static {v0}, Lcom/hozonauto/maplibs/utils/NaviUiUtil;->getDistance(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 341
    invoke-static {v0}, Lcom/hozonauto/maplibs/utils/NaviUiUtil;->getDistanceUnit(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2f

    :cond_2d
    const-string v0, ""

    .line 344
    :goto_2f
    invoke-static {v1}, Lcom/hozonauto/maplibs/utils/StringUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_45

    iget-object v2, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mNow:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_45

    .line 345
    iget-object v2, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mGuidanceSgUnit:Landroid/widget/TextView;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_4a

    .line 347
    :cond_45
    iget-object v2, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mGuidanceSgUnit:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 350
    :goto_4a
    iget-object v2, p1, Lcom/hozonauto/maplibs/navinfo/TbtInfo;->resName:Ljava/lang/String;

    invoke-static {v2}, Lcom/hozonauto/maplibs/utils/NaviUiUtil;->getDrawableID(Ljava/lang/String;)I

    move-result v2

    if-gtz v2, :cond_68

    .line 352
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "STATUS_TBT turnInfo.getResId(): "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "SplitGuidanceTbtFloatingView"

    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 354
    :cond_68
    iget-object v3, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->theme:Landroid/content/res/Resources$Theme;

    if-eqz v3, :cond_7b

    .line 355
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    iget-object v4, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->theme:Landroid/content/res/Resources$Theme;

    invoke-static {v3, v2, v4}, Landroidx/core/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 356
    iget-object v3, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mGuidanceSgTurnIcon:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 358
    :cond_7b
    iget-object v2, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mGuidanceSgTurnDistance:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 359
    iget-object v1, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mGuidanceSgUnit:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 360
    iget-object v0, p0, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->mGuidanceSgTurnStreet:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/hozonauto/maplibs/navinfo/TbtInfo;->nextRoadName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 362
    invoke-direct {p0, p1}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->updateRemainInfo(Lcom/hozonauto/maplibs/navinfo/TbtInfo;)V

    .line 364
    invoke-direct {p0}, Lcom/hozonauto/maplibs/tbtfloatcard/SplitGuidanceTbtFloatingView;->updatePassageway()V

    :cond_92
    return-void
.end method
