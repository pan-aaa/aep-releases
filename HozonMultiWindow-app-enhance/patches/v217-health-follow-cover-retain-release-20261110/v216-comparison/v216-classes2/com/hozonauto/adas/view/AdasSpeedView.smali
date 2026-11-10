.class public Lcom/hozonauto/adas/view/AdasSpeedView;
.super Landroid/widget/LinearLayout;
.source "AdasSpeedView.java"


# instance fields
.field private mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

.field private mBinding:Lcom/hozonauto/adas/databinding/NavLaneSpeedViewBinding;

.field private mHideHandler:Lcom/hozonauto/commonbase/utils/WeakHandler;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    .line 51
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/adas/view/AdasSpeedView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 55
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/adas/view/AdasSpeedView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 59
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 39
    new-instance p2, Lcom/hozonauto/adas/view/AdasSpeedView$1;

    invoke-direct {p2, p0}, Lcom/hozonauto/adas/view/AdasSpeedView$1;-><init>(Lcom/hozonauto/adas/view/AdasSpeedView;)V

    iput-object p2, p0, Lcom/hozonauto/adas/view/AdasSpeedView;->mHideHandler:Lcom/hozonauto/commonbase/utils/WeakHandler;

    .line 60
    invoke-direct {p0, p1}, Lcom/hozonauto/adas/view/AdasSpeedView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/adas/view/AdasSpeedView;)Lcom/hozonauto/commonbase/utils/WeakHandler;
    .registers 1

    .line 31
    iget-object p0, p0, Lcom/hozonauto/adas/view/AdasSpeedView;->mHideHandler:Lcom/hozonauto/commonbase/utils/WeakHandler;

    return-object p0
.end method

.method static synthetic access$100(Lcom/hozonauto/adas/view/AdasSpeedView;)Lcom/hozonauto/adas/databinding/NavLaneSpeedViewBinding;
    .registers 1

    .line 31
    iget-object p0, p0, Lcom/hozonauto/adas/view/AdasSpeedView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneSpeedViewBinding;

    return-object p0
.end method

.method private initView(Landroid/content/Context;)V
    .registers 3

    .line 64
    sget v0, Lcom/hozonauto/adas/R$layout;->nav_lane_speed_view:I

    invoke-static {p1, v0, p0}, Landroid/widget/LinearLayout;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 65
    invoke-static {p1}, Lcom/hozonauto/adas/databinding/NavLaneSpeedViewBinding;->bind(Landroid/view/View;)Lcom/hozonauto/adas/databinding/NavLaneSpeedViewBinding;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasSpeedView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneSpeedViewBinding;

    const/16 p1, 0x8

    .line 66
    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 31
    invoke-super {p0}, Landroid/widget/LinearLayout;->generateDefaultLayoutParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 31
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 31
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
    .registers 2

    .line 31
    invoke-super {p0}, Landroid/widget/LinearLayout;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    return-object v0
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 3

    .line 87
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 88
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "applySkin mAlarmBean:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSpeedView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " isAttach:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->isAttachedToWindow()Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Intelli_SpeedView"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSpeedView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneSpeedViewBinding;

    if-eqz p1, :cond_3c

    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSpeedView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    if-eqz p1, :cond_3c

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_3c

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_3c

    nop

    :cond_3c
    return-void
.end method

.method public setSpeedHide()V
    .registers 3

    const-string v0, "Intelli_SpeedView"

    const-string v1, "setSpeedHide"

    .line 110
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 111
    new-instance v0, Lcom/hozonauto/adas/view/AdasSpeedView$2;

    invoke-direct {v0, p0}, Lcom/hozonauto/adas/view/AdasSpeedView$2;-><init>(Lcom/hozonauto/adas/view/AdasSpeedView;)V

    invoke-static {v0}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;)V

    return-void
.end method
