.class public Lcom/hozonauto/adas/view/AdasAccView;
.super Lskin/support/widget/SkinCompatRelativeLayout;
.source "AdasAccView.java"

# interfaces
.implements Lskin/support/widget/SkinCompatSupportable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/adas/view/AdasAccView$SpeedStatusRunnable;,
        Lcom/hozonauto/adas/view/AdasAccView$AccMaxRunnable;,
        Lcom/hozonauto/adas/view/AdasAccView$AccStateRunnable;,
        Lcom/hozonauto/adas/view/AdasAccView$LaneAccShowRunnable;
    }
.end annotation


# static fields
.field private static final ACC_SPEED_RUNNABLE:I = 0x119

.field private static final TAG:Ljava/lang/String; = "Intelli_AccView"


# instance fields
.field private SPEED_DELAY_TIME:J

.field private mAccMaxRunnable:Lcom/hozonauto/adas/view/AdasAccView$AccMaxRunnable;

.field private mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

.field private mBinding:Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;

.field private mCurNnpStatus:I

.field private mCurPilotStatus:I

.field private mCurStatus:I

.field private mLastSpeed:I

.field private final speedStatusHandler:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 54
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/adas/view/AdasAccView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 58
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/adas/view/AdasAccView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 62
    invoke-direct {p0, p1, p2, p3}, Lskin/support/widget/SkinCompatRelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, -0x1

    .line 49
    iput p2, p0, Lcom/hozonauto/adas/view/AdasAccView;->mLastSpeed:I

    const-wide/16 p2, 0xbb8

    .line 50
    iput-wide p2, p0, Lcom/hozonauto/adas/view/AdasAccView;->SPEED_DELAY_TIME:J

    .line 267
    new-instance p2, Lcom/hozonauto/adas/view/AdasAccView$1;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p3

    invoke-direct {p2, p0, p3}, Lcom/hozonauto/adas/view/AdasAccView$1;-><init>(Lcom/hozonauto/adas/view/AdasAccView;Landroid/os/Looper;)V

    iput-object p2, p0, Lcom/hozonauto/adas/view/AdasAccView;->speedStatusHandler:Landroid/os/Handler;

    .line 63
    invoke-direct {p0, p1}, Lcom/hozonauto/adas/view/AdasAccView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method private UpdateSpeedStatus(Lcom/hozonauto/adas/AlarmBean;)V
    .locals 5

    if-eqz p1, :cond_4

    .line 280
    iget-object v0, p1, Lcom/hozonauto/adas/AlarmBean;->speed:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    iget v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mCurStatus:I

    const/4 v1, 0x2

    if-ne v0, v1, :legacy_acc_arrow_sampled

    iget-object v0, p1, Lcom/hozonauto/adas/AlarmBean;->speed:Ljava/lang/String;

    invoke-static {v0}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setLegacyAccSpeed(Ljava/lang/String;)V

    :legacy_acc_arrow_sampled

    iget v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mLastSpeed:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p1, Lcom/hozonauto/adas/AlarmBean;->speed:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    iget v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mCurStatus:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto :goto_3

    :cond_0
    const/4 v2, 0x0

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    move v0, v2

    .line 284
    :goto_0
    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasAccView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;

    iget-object v1, v1, Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;->speedStatus:Landroid/widget/ImageView;

    iget-object v3, p1, Lcom/hozonauto/adas/AlarmBean;->speed:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    iget v4, p0, Lcom/hozonauto/adas/view/AdasAccView;->mLastSpeed:I

    if-eq v3, v4, :cond_2

    const/4 v3, -0x1

    if-eq v4, v3, :cond_2

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    const/16 v2, 0x8

    :goto_1
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 285
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;->speedStatus:Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p1, Lcom/hozonauto/adas/AlarmBean;->speed:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iget v3, p0, Lcom/hozonauto/adas/view/AdasAccView;->mLastSpeed:I

    if-le v2, v3, :cond_3

    sget v2, Lcom/hozonauto/adas/R$drawable;->adas_acc_speed_up:I

    goto :goto_2

    :cond_3
    sget v2, Lcom/hozonauto/adas/R$drawable;->adas_acc_speed_down:I

    :goto_2
    invoke-static {v1, v2}, Lskin/support/content/res/SkinCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 286
    iget-object p1, p1, Lcom/hozonauto/adas/AlarmBean;->speed:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/adas/view/AdasAccView;->mLastSpeed:I

    :cond_4
    :goto_3
    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/adas/view/AdasAccView;Lcom/hozonauto/adas/AlarmBean;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Lcom/hozonauto/adas/view/AdasAccView;->showLaneAccView(Lcom/hozonauto/adas/AlarmBean;)V

    return-void
.end method

.method static synthetic access$200(Lcom/hozonauto/adas/view/AdasAccView;I)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Lcom/hozonauto/adas/view/AdasAccView;->setCurrentStatus(I)V

    return-void
.end method

.method static synthetic access$300(Lcom/hozonauto/adas/view/AdasAccView;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasAccView;->closeRemindView()V

    return-void
.end method

.method static synthetic access$400(Lcom/hozonauto/adas/view/AdasAccView;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasAccView;->updateStatus()V

    return-void
.end method

.method static synthetic access$500(Lcom/hozonauto/adas/view/AdasAccView;Lcom/hozonauto/adas/AlarmBean;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Lcom/hozonauto/adas/view/AdasAccView;->UpdateSpeedStatus(Lcom/hozonauto/adas/AlarmBean;)V

    return-void
.end method

.method static synthetic access$600(Lcom/hozonauto/adas/view/AdasAccView;)Landroid/os/Handler;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/hozonauto/adas/view/AdasAccView;->speedStatusHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$700(Lcom/hozonauto/adas/view/AdasAccView;)Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;

    return-object p0
.end method

.method private closeRemindView()V
    .locals 1

    const/4 v0, 0x0

    .line 74
    iput-object v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    .line 75
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasAccView;->updateStatus()V

    return-void
.end method

.method private initView(Landroid/content/Context;)V
    .locals 1

    .line 67
    sget v0, Lcom/hozonauto/adas/R$layout;->nav_lane_acc_view:I

    invoke-static {p1, v0, p0}, Landroid/widget/RelativeLayout;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 68
    invoke-static {p1}, Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;->bind(Landroid/view/View;)Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasAccView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;

    .line 69
    new-instance p1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p1, v0, v0}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x4

    .line 70
    invoke-virtual {p0, p1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    return-void
.end method

.method private isAccSpeedPulseUnable(Lcom/hozonauto/adas/AlarmBean;)Z
    .locals 2

    .line 165
    iget v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mCurStatus:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    iget p1, p1, Lcom/hozonauto/adas/AlarmBean;->id:I

    const/16 v0, 0x3ea

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private isAccSpeedSetUnable(Lcom/hozonauto/adas/AlarmBean;)Z
    .locals 1

    .line 176
    iget v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mCurStatus:I

    if-nez v0, :cond_0

    iget p1, p1, Lcom/hozonauto/adas/AlarmBean;->id:I

    const/16 v0, 0x3e9

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private isPilotNnpActive()Z
    .locals 4

    .line 243
    iget v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mCurPilotStatus:I

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    iget v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mCurNnpStatus:I

    const/4 v3, 0x4

    if-eq v0, v3, :cond_2

    if-eq v0, v1, :cond_2

    if-eqz v0, :cond_2

    :cond_0
    iget v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mCurPilotStatus:I

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mCurNnpStatus:I

    if-ne v0, v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :cond_2
    :goto_0
    return v1
.end method

.method private setCurrentStatus(I)V
    .locals 0

    .line 116
    iput p1, p0, Lcom/hozonauto/adas/view/AdasAccView;->mCurStatus:I

    .line 117
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasAccView;->updateStatus()V

    return-void
.end method

.method private showLaneAccView(Lcom/hozonauto/adas/AlarmBean;)V
    .locals 2

    .line 79
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "showLaneAccView--alarm id:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Lcom/hozonauto/adas/AlarmBean;->id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " alarm type:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Lcom/hozonauto/adas/AlarmBean;->buttonType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Intelli_AccView"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasAccView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    .line 81
    iget v0, p1, Lcom/hozonauto/adas/AlarmBean;->id:I

    const/16 v1, 0x3e9

    if-eq v0, v1, :cond_0

    const/16 v1, 0x3ea

    if-ne v0, v1, :cond_1

    .line 84
    :cond_0
    invoke-virtual {p0, p1}, Lcom/hozonauto/adas/view/AdasAccView;->setCurrentSpeed(Lcom/hozonauto/adas/AlarmBean;)V

    :cond_1
    return-void
.end method

.method private updateBg(ZZ)V
    .locals 3

    .line 249
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;->speedType:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 250
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;->speedType:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eqz p1, :cond_0

    sget v2, Lcom/hozonauto/adas/R$string;->adas_txt_acc:I

    goto :goto_0

    :cond_0
    sget v2, Lcom/hozonauto/adas/R$string;->adas_txt_max:I

    :goto_0
    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 251
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;->speedType:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    if-nez p2, :cond_1

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    sget p2, Lcom/hozonauto/adas/R$color;->public_nav_lane_gray_text:I

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    sget p2, Lcom/hozonauto/adas/R$color;->public_nav_blue_text:I

    :goto_1
    invoke-static {p1, p2}, Lskin/support/content/res/SkinCompatResources;->getColor(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private updateStatus()V
    .locals 6

    .line 121
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateStatus  mAccCurStatus = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/adas/view/AdasAccView;->mCurStatus:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mCurPilotStatus = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/adas/view/AdasAccView;->mCurPilotStatus:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mCurNnpStatus = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/adas/view/AdasAccView;->mCurNnpStatus:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " ,isPilotNnpActive:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasAccView;->isPilotNnpActive()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Intelli_AccView"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 123
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasAccView;->isPilotNnpActive()Z

    move-result v0

    const-string v1, "type_acc"

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    .line 124
    invoke-virtual {p0, v3}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 125
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;->speed:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    sget v5, Lcom/hozonauto/adas/R$color;->public_nav_blue_text:I

    invoke-static {v4, v5}, Lskin/support/content/res/SkinCompatResources;->getColor(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 126
    invoke-direct {p0, v3, v3}, Lcom/hozonauto/adas/view/AdasAccView;->updateBg(ZZ)V

    const-string v0, "acc_max"

    .line 127
    invoke-static {v1, v0, v2}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setIconStatusAndVisible(Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_0

    .line 128
    :cond_0
    iget v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mCurStatus:I

    if-nez v0, :cond_1

    const/4 v0, 0x4

    .line 129
    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 130
    invoke-static {v1, v3}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setIconVisible(Ljava/lang/String;Z)V

    invoke-static {v3, v3}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setLegacyAccArrow(Ljava/lang/String;Z)V

    goto :goto_0

    :cond_1
    if-ne v0, v2, :cond_2

    .line 132
    invoke-virtual {p0, v3}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 133
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;->speed:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    sget v5, Lcom/hozonauto/adas/R$color;->public_nav_lane_gray_text:I

    invoke-static {v4, v5}, Lskin/support/content/res/SkinCompatResources;->getColor(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 134
    invoke-direct {p0, v2, v3}, Lcom/hozonauto/adas/view/AdasAccView;->updateBg(ZZ)V

    const-string v0, "acc_off"

    .line 135
    invoke-static {v1, v0, v2}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setIconStatusAndVisible(Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_0

    :cond_2
    const/4 v4, 0x2

    if-ne v0, v4, :cond_3

    .line 137
    invoke-virtual {p0, v3}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 138
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;->speed:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    sget v4, Lcom/hozonauto/adas/R$color;->public_nav_blue_text:I

    invoke-static {v3, v4}, Lskin/support/content/res/SkinCompatResources;->getColor(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 139
    invoke-direct {p0, v2, v2}, Lcom/hozonauto/adas/view/AdasAccView;->updateBg(ZZ)V

    const-string v0, "acc_on"

    .line 140
    invoke-static {v1, v0, v2}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setIconStatusAndVisible(Ljava/lang/String;Ljava/lang/String;Z)V

    :cond_3
    :goto_0
    return-void
.end method


# virtual methods
.method public applySkin()V
    .locals 2

    .line 91
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasAccView;->updateStatus()V

    .line 92
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "applySkin mAlarmBean:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasAccView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " isAttach:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->isAttachedToWindow()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Intelli_AccView"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 96
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    invoke-direct {p0, v0}, Lcom/hozonauto/adas/view/AdasAccView;->showLaneAccView(Lcom/hozonauto/adas/AlarmBean;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onDrivingStateChange(II)V
    .locals 3

    const/16 v0, 0x7d0

    if-eq p1, v0, :cond_1

    const/16 v1, 0xbb8

    if-ne p1, v1, :cond_0

    goto :goto_0

    .line 209
    :cond_0
    new-instance p1, Lcom/hozonauto/adas/view/AdasAccView$AccStateRunnable;

    invoke-direct {p1, p0, p2}, Lcom/hozonauto/adas/view/AdasAccView$AccStateRunnable;-><init>(Lcom/hozonauto/adas/view/AdasAccView;I)V

    invoke-static {p1}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;)V

    goto :goto_2

    .line 198
    :cond_1
    :goto_0
    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasAccView;->mAccMaxRunnable:Lcom/hozonauto/adas/view/AdasAccView$AccMaxRunnable;

    if-nez v1, :cond_2

    .line 199
    new-instance v1, Lcom/hozonauto/adas/view/AdasAccView$AccMaxRunnable;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/hozonauto/adas/view/AdasAccView$AccMaxRunnable;-><init>(Lcom/hozonauto/adas/view/AdasAccView;Lcom/hozonauto/adas/view/AdasAccView$1;)V

    iput-object v1, p0, Lcom/hozonauto/adas/view/AdasAccView;->mAccMaxRunnable:Lcom/hozonauto/adas/view/AdasAccView$AccMaxRunnable;

    :cond_2
    if-ne p1, v0, :cond_3

    .line 202
    iput p2, p0, Lcom/hozonauto/adas/view/AdasAccView;->mCurPilotStatus:I

    goto :goto_1

    .line 204
    :cond_3
    iput p2, p0, Lcom/hozonauto/adas/view/AdasAccView;->mCurNnpStatus:I

    .line 206
    :goto_1
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasAccView;->mAccMaxRunnable:Lcom/hozonauto/adas/view/AdasAccView$AccMaxRunnable;

    invoke-static {p1}, Lcom/hozonauto/commonbase/task/TaskProxy;->cancel(Ljava/lang/Runnable;)V

    .line 207
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasAccView;->mAccMaxRunnable:Lcom/hozonauto/adas/view/AdasAccView$AccMaxRunnable;

    invoke-static {p1}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;)V

    :goto_2
    return-void
.end method

.method public onNavAlarmEvent(Lcom/hozonauto/adas/AlarmBean;)V
    .locals 4

    if-eqz p1, :cond_0

    .line 182
    iget v0, p1, Lcom/hozonauto/adas/AlarmBean;->buttonType:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    .line 183
    new-instance v0, Lcom/hozonauto/adas/view/AdasAccView$LaneAccShowRunnable;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/adas/view/AdasAccView$LaneAccShowRunnable;-><init>(Lcom/hozonauto/adas/view/AdasAccView;Lcom/hozonauto/adas/AlarmBean;)V

    .line 184
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "acc--alarm id:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Lcom/hozonauto/adas/AlarmBean;->id:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " alarm type:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Lcom/hozonauto/adas/AlarmBean;->buttonType:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " alarm speed:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lcom/hozonauto/adas/AlarmBean;->speed:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Intelli_AccView"

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 185
    invoke-static {v0}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;)V

    .line 187
    new-instance v0, Lcom/hozonauto/adas/view/AdasAccView$SpeedStatusRunnable;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/adas/view/AdasAccView$SpeedStatusRunnable;-><init>(Lcom/hozonauto/adas/view/AdasAccView;Lcom/hozonauto/adas/AlarmBean;)V

    .line 188
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasAccView;->speedStatusHandler:Landroid/os/Handler;

    const/16 v1, 0x119

    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 189
    invoke-static {v0}, Lcom/hozonauto/commonbase/task/TaskProxy;->cancel(Ljava/lang/Runnable;)V

    .line 190
    invoke-static {v0}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;)V

    .line 191
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasAccView;->speedStatusHandler:Landroid/os/Handler;

    iget-wide v2, p0, Lcom/hozonauto/adas/view/AdasAccView;->SPEED_DELAY_TIME:J

    invoke-virtual {p1, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_0
    return-void
.end method

.method public setCurrentSpeed(Lcom/hozonauto/adas/AlarmBean;)V
    .locals 3

    .line 145
    iget-object v0, p1, Lcom/hozonauto/adas/AlarmBean;->speed:Ljava/lang/String;

    invoke-static {v0}, Lcom/hozonauto/commonbase/res/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 148
    :cond_0
    invoke-direct {p0, p1}, Lcom/hozonauto/adas/view/AdasAccView;->isAccSpeedSetUnable(Lcom/hozonauto/adas/AlarmBean;)Z

    move-result v0

    .line 149
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isSpeedSetUnable  = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Intelli_AccView"

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "type_acc"

    if-eqz v0, :cond_1

    .line 151
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasAccView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;->speed:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {v1, p1}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setIconSpeed(Ljava/lang/String;I)V

    return-void

    .line 154
    :cond_1
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;->speed:Landroid/widget/TextView;

    iget-object v2, p1, Lcom/hozonauto/adas/AlarmBean;->speed:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 155
    iget-object p1, p1, Lcom/hozonauto/adas/AlarmBean;->speed:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {v1, p1}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setIconSpeed(Ljava/lang/String;I)V

    return-void
.end method
