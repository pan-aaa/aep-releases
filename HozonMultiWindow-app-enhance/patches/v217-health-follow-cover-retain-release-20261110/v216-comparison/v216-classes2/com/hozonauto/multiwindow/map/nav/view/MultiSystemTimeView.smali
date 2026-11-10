.class public Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;
.super Landroid/widget/LinearLayout;
.source "MultiSystemTimeView.java"


# instance fields
.field private mDateFormatter:Ljava/text/SimpleDateFormat;

.field mHandler:Landroid/os/Handler;

.field private mIsLogEnable:Z

.field private mTvDate:Landroid/widget/TextView;

.field private mTvLogSwitcher:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 43
    invoke-direct {p0, p1, v0, v1}, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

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

    .line 47
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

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

    .line 51
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x1

    .line 52
    invoke-virtual {p0, p2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 53
    invoke-virtual {p0, p1, p2}, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;->getTvItem(Landroid/content/Context;Z)Landroid/widget/TextView;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;->mTvLogSwitcher:Landroid/widget/TextView;

    const/4 p2, 0x0

    .line 54
    invoke-virtual {p0, p1, p2}, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;->getTvItem(Landroid/content/Context;Z)Landroid/widget/TextView;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;->mTvDate:Landroid/widget/TextView;

    .line 55
    invoke-static {}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->getInstance()Lcom/hozonauto/sr/util/SrEnvDebugUtil;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->isEnvLogEnable()Z

    move-result p1

    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;->mIsLogEnable:Z

    .line 56
    new-instance p1, Ljava/text/SimpleDateFormat;

    const-string p2, "yyyy-MM-dd HH:mm:ss"

    invoke-direct {p1, p2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;->mDateFormatter:Ljava/text/SimpleDateFormat;

    .line 57
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;->updateLogTipsView()V

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;)Z
    .registers 1

    .line 30
    iget-boolean p0, p0, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;->mIsLogEnable:Z

    return p0
.end method

.method static synthetic access$002(Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;Z)Z
    .registers 2

    .line 30
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;->mIsLogEnable:Z

    return p1
.end method

.method static synthetic access$100(Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;)V
    .registers 1

    .line 30
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;->updateLogTipsView()V

    return-void
.end method

.method static synthetic access$200(Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;)Ljava/text/SimpleDateFormat;
    .registers 1

    .line 30
    iget-object p0, p0, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;->mDateFormatter:Ljava/text/SimpleDateFormat;

    return-object p0
.end method

.method static synthetic access$300(Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;)Landroid/widget/TextView;
    .registers 1

    .line 30
    iget-object p0, p0, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;->mTvDate:Landroid/widget/TextView;

    return-object p0
.end method

.method private updateLogTipsView()V
    .registers 7

    .line 88
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNAppInfoUtils;->getAppVersionName()Ljava/lang/String;

    move-result-object v0

    .line 89
    iget-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;->mTvLogSwitcher:Landroid/widget/TextView;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    iget-boolean v3, p0, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;->mIsLogEnable:Z

    if-eqz v3, :cond_10

    const-string v3, "\u5df2\u5f00\u542f"

    goto :goto_12

    :cond_10
    const-string v3, "\u5df2\u5173\u95ed"

    :goto_12
    const/4 v4, 0x0

    aput-object v3, v2, v4

    const/4 v3, 0x1

    invoke-static {v0}, Lcom/hozonauto/commonbase/res/utils/StringUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_22

    const/4 v5, 0x7

    invoke-virtual {v0, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_24

    :cond_22
    const-string v0, ""

    :goto_24
    aput-object v0, v2, v3

    const-string v0, "SR\u65e5\u5fd7[%s] \u7248\u672c:%s"

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 90
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;->mTvLogSwitcher:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-boolean v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;->mIsLogEnable:Z

    if-eqz v2, :cond_3d

    const v2, 0x7f05047a

    goto :goto_40

    :cond_3d
    const v2, 0x7f0504b3

    :goto_40
    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 30
    invoke-super {p0}, Landroid/widget/LinearLayout;->generateDefaultLayoutParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 30
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 30
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
    .registers 2

    .line 30
    invoke-super {p0}, Landroid/widget/LinearLayout;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    return-object v0
.end method

.method public getTvItem(Landroid/content/Context;Z)Landroid/widget/TextView;
    .registers 5

    .line 94
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 95
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    if-eqz p2, :cond_f

    const p2, 0x7f05056e

    goto :goto_12

    :cond_f
    const p2, 0x7f0503f7

    :goto_12
    invoke-static {p1, p2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p1, 0x1

    .line 96
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result p2

    if-eqz p2, :cond_23

    const/high16 p2, 0x41a80000    # 21.0f

    goto :goto_25

    :cond_23
    const/high16 p2, 0x41d00000    # 26.0f

    :goto_25
    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 97
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 p2, 0x41000000    # 8.0f

    invoke-static {p1, p2}, Lcom/hozonauto/commonbase/sdk/utils/XNDisplayUtils;->dp2px(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p2}, Lcom/hozonauto/commonbase/sdk/utils/XNDisplayUtils;->dp2px(Landroid/content/Context;F)I

    move-result p2

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1, p2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 98
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method protected onDetachedFromWindow()V
    .registers 3

    .line 105
    invoke-super {p0}, Landroid/widget/LinearLayout;->onDetachedFromWindow()V

    .line 106
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_d

    const/4 v1, 0x0

    .line 107
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 108
    iput-object v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;->mHandler:Landroid/os/Handler;

    :cond_d
    return-void
.end method

.method public onTimeAction(ZZ)V
    .registers 6

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    .line 61
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const/4 v2, 0x1

    aput-object p1, v0, v2

    invoke-static {}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->getInstance()Lcom/hozonauto/sr/util/SrEnvDebugUtil;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;->isEnvLogEnable()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const/4 v2, 0x2

    aput-object p1, v0, v2

    const-string p1, "MultiSystemTimeView"

    const-string v2, "onTimeAction isInit:{?} isShow:{?} srLog:{?}"

    invoke-static {p1, v2, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p2, :cond_46

    .line 63
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 64
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;->mHandler:Landroid/os/Handler;

    if-nez p1, :cond_3b

    .line 65
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;->mHandler:Landroid/os/Handler;

    .line 67
    :cond_3b
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;->mHandler:Landroid/os/Handler;

    new-instance p2, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView$1;

    invoke-direct {p2, p0}, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView$1;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_53

    .line 80
    :cond_46
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/MultiSystemTimeView;->mHandler:Landroid/os/Handler;

    if-eqz p1, :cond_4e

    const/4 p2, 0x0

    .line 81
    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    :cond_4e
    const/16 p1, 0x8

    .line 83
    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :goto_53
    return-void
.end method
