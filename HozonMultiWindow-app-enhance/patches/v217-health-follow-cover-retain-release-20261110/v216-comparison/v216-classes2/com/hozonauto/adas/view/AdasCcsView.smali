.class public Lcom/hozonauto/adas/view/AdasCcsView;
.super Landroid/widget/LinearLayout;
.source "AdasCcsView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/adas/view/AdasCcsView$SpeedStatusRunnable;,
        Lcom/hozonauto/adas/view/AdasCcsView$CCSStateRunnable;,
        Lcom/hozonauto/adas/view/AdasCcsView$LaneSpdBgSwitchRunnable;,
        Lcom/hozonauto/adas/view/AdasCcsView$LaneCCSShowRunnable;
    }
.end annotation


# instance fields
.field private SPEED_DELAY_TIME:J

.field private mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

.field private mBinding:Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;

.field private mCurStatus:I

.field private mLastSpeed:I

.field mNormalSize:I

.field private mSpdBgSwitchRunnable:Lcom/hozonauto/adas/view/AdasCcsView$LaneSpdBgSwitchRunnable;

.field private final speedStatusHandler:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    .line 55
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/adas/view/AdasCcsView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 59
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/adas/view/AdasCcsView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 63
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 47
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lcom/hozonauto/adas/R$dimen;->adas_state_icon_size:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/adas/view/AdasCcsView;->mNormalSize:I

    .line 48
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lcom/hozonauto/adas/R$dimen;->adas_icon_CC_large_size:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    .line 49
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lcom/hozonauto/adas/R$dimen;->adas_state_icon_marginLeft:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    const/4 p2, -0x1

    .line 50
    iput p2, p0, Lcom/hozonauto/adas/view/AdasCcsView;->mLastSpeed:I

    const-wide/16 p2, 0xbb8

    .line 51
    iput-wide p2, p0, Lcom/hozonauto/adas/view/AdasCcsView;->SPEED_DELAY_TIME:J

    .line 231
    new-instance p2, Lcom/hozonauto/adas/view/AdasCcsView$1;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p3

    invoke-direct {p2, p0, p3}, Lcom/hozonauto/adas/view/AdasCcsView$1;-><init>(Lcom/hozonauto/adas/view/AdasCcsView;Landroid/os/Looper;)V

    iput-object p2, p0, Lcom/hozonauto/adas/view/AdasCcsView;->speedStatusHandler:Landroid/os/Handler;

    .line 64
    invoke-direct {p0, p1}, Lcom/hozonauto/adas/view/AdasCcsView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method private UpdateSpeedStatus(Lcom/hozonauto/adas/AlarmBean;)V
    .registers 7

    if-eqz p1, :cond_63

    .line 244
    iget-object v0, p1, Lcom/hozonauto/adas/AlarmBean;->speed:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_63

    iget v0, p0, Lcom/hozonauto/adas/view/AdasCcsView;->mLastSpeed:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p1, Lcom/hozonauto/adas/AlarmBean;->speed:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_63

    iget v0, p0, Lcom/hozonauto/adas/view/AdasCcsView;->mCurStatus:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1e

    goto :goto_63

    :cond_1e
    const/4 v2, 0x0

    if-ne v0, v1, :cond_23

    const/4 v0, 0x1

    goto :goto_24

    :cond_23
    move v0, v2

    .line 248
    :goto_24
    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasCcsView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;

    iget-object v1, v1, Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;->speedStatus:Landroid/widget/ImageView;

    iget-object v3, p1, Lcom/hozonauto/adas/AlarmBean;->speed:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    iget v4, p0, Lcom/hozonauto/adas/view/AdasCcsView;->mLastSpeed:I

    if-eq v3, v4, :cond_38

    const/4 v3, -0x1

    if-eq v4, v3, :cond_38

    if-eqz v0, :cond_38

    goto :goto_3a

    :cond_38
    const/16 v2, 0x8

    :goto_3a
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 249
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasCcsView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;->speedStatus:Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget-object v2, p1, Lcom/hozonauto/adas/AlarmBean;->speed:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iget v3, p0, Lcom/hozonauto/adas/view/AdasCcsView;->mLastSpeed:I

    if-le v2, v3, :cond_52

    sget v2, Lcom/hozonauto/adas/R$drawable;->adas_cc_speed_up:I

    goto :goto_54

    :cond_52
    sget v2, Lcom/hozonauto/adas/R$drawable;->adas_cc_speed_down:I

    :goto_54
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 250
    iget-object p1, p1, Lcom/hozonauto/adas/AlarmBean;->speed:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/adas/view/AdasCcsView;->mLastSpeed:I

    :cond_63
    :goto_63
    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/adas/view/AdasCcsView;Lcom/hozonauto/adas/AlarmBean;)V
    .registers 2

    .line 40
    invoke-direct {p0, p1}, Lcom/hozonauto/adas/view/AdasCcsView;->showLaneCCSView(Lcom/hozonauto/adas/AlarmBean;)V

    return-void
.end method

.method static synthetic access$100(Lcom/hozonauto/adas/view/AdasCcsView;)V
    .registers 1

    .line 40
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasCcsView;->updateStatus()V

    return-void
.end method

.method static synthetic access$300(Lcom/hozonauto/adas/view/AdasCcsView;I)V
    .registers 2

    .line 40
    invoke-direct {p0, p1}, Lcom/hozonauto/adas/view/AdasCcsView;->setCurrentStatus(I)V

    return-void
.end method

.method static synthetic access$400(Lcom/hozonauto/adas/view/AdasCcsView;Lcom/hozonauto/adas/AlarmBean;)V
    .registers 2

    .line 40
    invoke-direct {p0, p1}, Lcom/hozonauto/adas/view/AdasCcsView;->UpdateSpeedStatus(Lcom/hozonauto/adas/AlarmBean;)V

    return-void
.end method

.method static synthetic access$500(Lcom/hozonauto/adas/view/AdasCcsView;)Landroid/os/Handler;
    .registers 1

    .line 40
    iget-object p0, p0, Lcom/hozonauto/adas/view/AdasCcsView;->speedStatusHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$600(Lcom/hozonauto/adas/view/AdasCcsView;)Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;
    .registers 1

    .line 40
    iget-object p0, p0, Lcom/hozonauto/adas/view/AdasCcsView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;

    return-object p0
.end method

.method private initView(Landroid/content/Context;)V
    .registers 3

    .line 68
    sget v0, Lcom/hozonauto/adas/R$layout;->nav_lane_ccs_view:I

    invoke-static {p1, v0, p0}, Landroid/widget/LinearLayout;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 69
    invoke-static {p1}, Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;->bind(Landroid/view/View;)Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasCcsView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;

    .line 70
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    iget v0, p0, Lcom/hozonauto/adas/view/AdasCcsView;->mNormalSize:I

    invoke-direct {p1, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 71
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasCcsView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;->contentDiv:Landroid/widget/LinearLayout;

    const/16 v0, 0x50

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 72
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasCcsView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;->contentDiv:Landroid/widget/LinearLayout;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-void
.end method

.method private setCurrentStatus(I)V
    .registers 2

    .line 119
    iput p1, p0, Lcom/hozonauto/adas/view/AdasCcsView;->mCurStatus:I

    .line 120
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasCcsView;->updateStatus()V

    return-void
.end method

.method private showLaneCCSView(Lcom/hozonauto/adas/AlarmBean;)V
    .registers 4

    .line 76
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "showLaneCCSView--alarm="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/hozonauto/adas/AlarmBean;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Intelli_CCSView"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasCcsView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    .line 78
    invoke-virtual {p0, p1}, Lcom/hozonauto/adas/view/AdasCcsView;->setCurrentSpeed(Lcom/hozonauto/adas/AlarmBean;)V

    return-void
.end method

.method private updateStatus()V
    .registers 8

    .line 124
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateStatus mCurStatus = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/adas/view/AdasCcsView;->mCurStatus:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Intelli_CCSView"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 130
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasCcsView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;->tvCcsSpeed:Landroid/widget/TextView;

    .line 131
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/adas/R$dimen;->adas_road_CC_text_size:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    const/4 v2, 0x2

    .line 130
    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 132
    iget v0, p0, Lcom/hozonauto/adas/view/AdasCcsView;->mCurStatus:I

    const-string v1, "type_cc"

    const/16 v3, 0x8

    const/4 v4, 0x0

    if-nez v0, :cond_46

    .line 133
    invoke-virtual {p0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 134
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasCcsView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;->tvCcsSpeed:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 135
    const/4 v4, 0x0

    invoke-static {v1, v4}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setIconVisible(Ljava/lang/String;Z)V

    goto :goto_b0

    :cond_46
    const/4 v5, 0x1

    if-ne v0, v5, :cond_6a

    .line 137
    invoke-virtual {p0, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 138
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasCcsView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;->contentDiv:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v6, Lcom/hozonauto/adas/R$drawable;->map_icon_ccs_stand_by_xlarge:I

    invoke-virtual {v4, v6}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 139
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasCcsView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;->tvCcsSpeed:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    const-string v0, "cc_off"

    .line 140
    invoke-static {v1, v0, v5}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setIconStatusAndVisible(Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_b0

    :cond_6a
    if-ne v0, v2, :cond_8d

    .line 142
    invoke-virtual {p0, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 143
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasCcsView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;->contentDiv:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v6, Lcom/hozonauto/adas/R$drawable;->map_icon_ccs_active_xlarge:I

    invoke-virtual {v3, v6}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 144
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasCcsView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;->tvCcsSpeed:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    const-string v0, "cc_on"

    .line 145
    invoke-static {v1, v0, v5}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setIconStatusAndVisible(Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_b0

    :cond_8d
    const/4 v6, 0x3

    if-ne v0, v6, :cond_b0

    .line 147
    invoke-virtual {p0, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 148
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasCcsView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;->contentDiv:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v6, Lcom/hozonauto/adas/R$drawable;->map_icon_ccs_error_xlarge:I

    invoke-virtual {v4, v6}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 149
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasCcsView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;->tvCcsSpeed:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    const-string v0, "cc_fault"

    .line 150
    invoke-static {v1, v0, v5}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setIconStatusAndVisible(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 152
    :cond_b0
    :goto_b0
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    if-nez v0, :cond_c1

    .line 153
    iget v0, p0, Lcom/hozonauto/adas/view/AdasCcsView;->mCurStatus:I

    if-eq v0, v2, :cond_c1

    .line 154
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasCcsView;->mSpdBgSwitchRunnable:Lcom/hozonauto/adas/view/AdasCcsView$LaneSpdBgSwitchRunnable;

    if-eqz v0, :cond_c1

    .line 155
    invoke-static {v0}, Lcom/hozonauto/commonbase/task/TaskProxy;->cancel(Ljava/lang/Runnable;)V

    :cond_c1
    return-void
.end method


# virtual methods
.method protected bridge synthetic generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 40
    invoke-super {p0}, Landroid/widget/LinearLayout;->generateDefaultLayoutParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 40
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 40
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
    .registers 2

    .line 40
    invoke-super {p0}, Landroid/widget/LinearLayout;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    return-object v0
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 3

    .line 83
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 84
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "applySkin mAlarmBean:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasCcsView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " isAttach:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->isAttachedToWindow()Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Intelli_CCSView"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasCcsView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;

    if-eqz p1, :cond_3f

    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasCcsView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    if-eqz p1, :cond_3f

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_3f

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_3c

    goto :goto_3f

    .line 88
    :cond_3c
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasCcsView;->updateStatus()V

    :cond_3f
    :goto_3f
    return-void
.end method

.method public onDrivingStateChange(II)V
    .registers 3

    .line 201
    new-instance p1, Lcom/hozonauto/adas/view/AdasCcsView$CCSStateRunnable;

    invoke-direct {p1, p0, p2}, Lcom/hozonauto/adas/view/AdasCcsView$CCSStateRunnable;-><init>(Lcom/hozonauto/adas/view/AdasCcsView;I)V

    invoke-static {p1}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onNavAlarmEvent(Lcom/hozonauto/adas/AlarmBean;)V
    .registers 6

    if-eqz p1, :cond_61

    .line 179
    iget v0, p1, Lcom/hozonauto/adas/AlarmBean;->buttonType:I

    const/4 v1, 0x7

    if-ne v0, v1, :cond_61

    .line 180
    new-instance v0, Lcom/hozonauto/adas/view/AdasCcsView$LaneCCSShowRunnable;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/adas/view/AdasCcsView$LaneCCSShowRunnable;-><init>(Lcom/hozonauto/adas/view/AdasCcsView;Lcom/hozonauto/adas/AlarmBean;)V

    .line 181
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ccs--alarm id:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Lcom/hozonauto/adas/AlarmBean;->id:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " alarm type:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Lcom/hozonauto/adas/AlarmBean;->buttonType:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Intelli_CCSView"

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 182
    invoke-static {v0}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;)V

    .line 183
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasCcsView;->mSpdBgSwitchRunnable:Lcom/hozonauto/adas/view/AdasCcsView$LaneSpdBgSwitchRunnable;

    if-nez v0, :cond_3e

    .line 184
    new-instance v0, Lcom/hozonauto/adas/view/AdasCcsView$LaneSpdBgSwitchRunnable;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/hozonauto/adas/view/AdasCcsView$LaneSpdBgSwitchRunnable;-><init>(Lcom/hozonauto/adas/view/AdasCcsView;Lcom/hozonauto/adas/view/AdasCcsView$1;)V

    iput-object v0, p0, Lcom/hozonauto/adas/view/AdasCcsView;->mSpdBgSwitchRunnable:Lcom/hozonauto/adas/view/AdasCcsView$LaneSpdBgSwitchRunnable;

    goto :goto_41

    .line 186
    :cond_3e
    invoke-static {v0}, Lcom/hozonauto/commonbase/task/TaskProxy;->cancel(Ljava/lang/Runnable;)V

    .line 188
    :goto_41
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasCcsView;->mSpdBgSwitchRunnable:Lcom/hozonauto/adas/view/AdasCcsView$LaneSpdBgSwitchRunnable;

    const-wide/16 v1, 0x7d0

    invoke-static {v0, v1, v2}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;J)V

    .line 191
    new-instance v0, Lcom/hozonauto/adas/view/AdasCcsView$SpeedStatusRunnable;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/adas/view/AdasCcsView$SpeedStatusRunnable;-><init>(Lcom/hozonauto/adas/view/AdasCcsView;Lcom/hozonauto/adas/AlarmBean;)V

    .line 192
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasCcsView;->speedStatusHandler:Landroid/os/Handler;

    const/16 v1, 0x120

    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 193
    invoke-static {v0}, Lcom/hozonauto/commonbase/task/TaskProxy;->cancel(Ljava/lang/Runnable;)V

    .line 194
    invoke-static {v0}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;)V

    .line 195
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasCcsView;->speedStatusHandler:Landroid/os/Handler;

    iget-wide v2, p0, Lcom/hozonauto/adas/view/AdasCcsView;->SPEED_DELAY_TIME:J

    invoke-virtual {p1, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_61
    return-void
.end method

.method public setCurrentSpeed(Lcom/hozonauto/adas/AlarmBean;)V
    .registers 4

    .line 162
    iget-object v0, p1, Lcom/hozonauto/adas/AlarmBean;->speed:Ljava/lang/String;

    invoke-static {v0}, Lcom/hozonauto/commonbase/res/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 165
    :cond_9
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasCcsView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneCcsViewBinding;->tvCcsSpeed:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/hozonauto/adas/AlarmBean;->speed:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 166
    iget-object p1, p1, Lcom/hozonauto/adas/AlarmBean;->speed:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const-string v0, "type_cc"

    invoke-static {v0, p1}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setIconSpeed(Ljava/lang/String;I)V

    return-void
.end method
