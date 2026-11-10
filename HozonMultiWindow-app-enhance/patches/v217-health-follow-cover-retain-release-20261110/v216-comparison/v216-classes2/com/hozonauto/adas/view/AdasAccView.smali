.class public Lcom/hozonauto/adas/view/AdasAccView;
.super Landroid/widget/RelativeLayout;
.source "AdasAccView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/adas/view/AdasAccView$SpeedStatusRunnable;,
        Lcom/hozonauto/adas/view/AdasAccView$AccMaxRunnable;,
        Lcom/hozonauto/adas/view/AdasAccView$AccStateRunnable;,
        Lcom/hozonauto/adas/view/AdasAccView$LaneAccShowRunnable;
    }
.end annotation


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
    .registers 3

    const/4 v0, 0x0

    .line 54
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/adas/view/AdasAccView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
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
    .registers 4
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 62
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, -0x1

    .line 49
    iput p2, p0, Lcom/hozonauto/adas/view/AdasAccView;->mLastSpeed:I

    const-wide/16 p2, 0xbb8

    .line 50
    iput-wide p2, p0, Lcom/hozonauto/adas/view/AdasAccView;->SPEED_DELAY_TIME:J

    .line 269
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
    .registers 8

    if-eqz p1, :cond_74

    .line 283
    iget-object v0, p1, Lcom/hozonauto/adas/AlarmBean;->speed:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_74

    iget v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mLastSpeed:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p1, Lcom/hozonauto/adas/AlarmBean;->speed:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_74

    iget v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mCurStatus:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1e

    goto :goto_74

    :cond_1e
    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_24

    move v0, v2

    goto :goto_25

    :cond_24
    move v0, v3

    .line 287
    :goto_25
    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasAccView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;

    iget-object v1, v1, Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;->speedStatus:Landroid/widget/ImageView;

    iget-object v4, p1, Lcom/hozonauto/adas/AlarmBean;->speed:Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    iget v5, p0, Lcom/hozonauto/adas/view/AdasAccView;->mLastSpeed:I

    if-eq v4, v5, :cond_3a

    const/4 v4, -0x1

    if-eq v5, v4, :cond_3a

    if-eqz v0, :cond_3a

    move v0, v3

    goto :goto_3c

    :cond_3a
    const/16 v0, 0x8

    :goto_3c
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 288
    iget-object v0, p1, Lcom/hozonauto/adas/AlarmBean;->speed:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iget v1, p0, Lcom/hozonauto/adas/view/AdasAccView;->mLastSpeed:I

    if-le v0, v1, :cond_4a

    move v3, v2

    .line 289
    :cond_4a
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;->speedStatus:Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    if-eqz v3, :cond_57

    sget v4, Lcom/hozonauto/adas/R$drawable;->adas_acc_speed_up:I

    goto :goto_59

    :cond_57
    sget v4, Lcom/hozonauto/adas/R$drawable;->adas_acc_speed_down:I

    :goto_59
    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    if-eqz v3, :cond_65

    const-string v0, "accarrow_up"

    goto :goto_67

    :cond_65
    const-string v0, "accarrow_down"

    :goto_67
    const-string v1, "type_accarrow"

    .line 290
    invoke-static {v1, v0, v2}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setIconStatusAndVisible(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 291
    iget-object p1, p1, Lcom/hozonauto/adas/AlarmBean;->speed:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/adas/view/AdasAccView;->mLastSpeed:I

    :cond_74
    :goto_74
    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/adas/view/AdasAccView;Lcom/hozonauto/adas/AlarmBean;)V
    .registers 2

    .line 40
    invoke-direct {p0, p1}, Lcom/hozonauto/adas/view/AdasAccView;->showLaneAccView(Lcom/hozonauto/adas/AlarmBean;)V

    return-void
.end method

.method static synthetic access$200(Lcom/hozonauto/adas/view/AdasAccView;I)V
    .registers 2

    .line 40
    invoke-direct {p0, p1}, Lcom/hozonauto/adas/view/AdasAccView;->setCurrentStatus(I)V

    return-void
.end method

.method static synthetic access$400(Lcom/hozonauto/adas/view/AdasAccView;)V
    .registers 1

    .line 40
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasAccView;->updateStatus()V

    return-void
.end method

.method static synthetic access$500(Lcom/hozonauto/adas/view/AdasAccView;Lcom/hozonauto/adas/AlarmBean;)V
    .registers 2

    .line 40
    invoke-direct {p0, p1}, Lcom/hozonauto/adas/view/AdasAccView;->UpdateSpeedStatus(Lcom/hozonauto/adas/AlarmBean;)V

    return-void
.end method

.method static synthetic access$600(Lcom/hozonauto/adas/view/AdasAccView;)Landroid/os/Handler;
    .registers 1

    .line 40
    iget-object p0, p0, Lcom/hozonauto/adas/view/AdasAccView;->speedStatusHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$700(Lcom/hozonauto/adas/view/AdasAccView;)Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;
    .registers 1

    .line 40
    iget-object p0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;

    return-object p0
.end method

.method private initView(Landroid/content/Context;)V
    .registers 3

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

.method private isAccSpeedSetUnable(Lcom/hozonauto/adas/AlarmBean;)Z
    .registers 3

    .line 178
    iget v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mCurStatus:I

    if-nez v0, :cond_c

    iget p1, p1, Lcom/hozonauto/adas/AlarmBean;->id:I

    const/16 v0, 0x3e9

    if-ne p1, v0, :cond_c

    const/4 p1, 0x1

    goto :goto_d

    :cond_c
    const/4 p1, 0x0

    :goto_d
    return p1
.end method

.method private isPilotNnpActive()Z
    .registers 5

    .line 245
    iget v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mCurPilotStatus:I

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-ne v0, v2, :cond_f

    iget v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mCurNnpStatus:I

    const/4 v3, 0x4

    if-eq v0, v3, :cond_19

    if-eq v0, v1, :cond_19

    if-eqz v0, :cond_19

    :cond_f
    iget v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mCurPilotStatus:I

    if-eqz v0, :cond_18

    iget v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mCurNnpStatus:I

    if-ne v0, v2, :cond_18

    goto :goto_19

    :cond_18
    const/4 v1, 0x0

    :cond_19
    :goto_19
    return v1
.end method

.method private setCurrentStatus(I)V
    .registers 2

    .line 117
    iput p1, p0, Lcom/hozonauto/adas/view/AdasAccView;->mCurStatus:I

    .line 118
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasAccView;->updateStatus()V

    return-void
.end method

.method private showLaneAccView(Lcom/hozonauto/adas/AlarmBean;)V
    .registers 4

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

    if-eq v0, v1, :cond_2e

    const/16 v1, 0x3ea

    if-ne v0, v1, :cond_31

    .line 84
    :cond_2e
    invoke-virtual {p0, p1}, Lcom/hozonauto/adas/view/AdasAccView;->setCurrentSpeed(Lcom/hozonauto/adas/AlarmBean;)V

    :cond_31
    return-void
.end method

.method private updateBg(ZZ)V
    .registers 6

    .line 251
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;->speedType:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 252
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;->speedType:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eqz p1, :cond_15

    sget v2, Lcom/hozonauto/adas/R$string;->adas_txt_acc:I

    goto :goto_17

    :cond_15
    sget v2, Lcom/hozonauto/adas/R$string;->adas_txt_max:I

    :goto_17
    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 253
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;->speedType:Landroid/widget/TextView;

    if-eqz p1, :cond_2d

    if-nez p2, :cond_2d

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/hozonauto/adas/R$color;->acc_normal:I

    goto :goto_33

    :cond_2d
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/hozonauto/adas/R$color;->function_color_link_default:I

    :goto_33
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private updateStatus()V
    .registers 7

    .line 122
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

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 123
    iget v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mCurStatus:I

    const-string v1, "type_acc"

    const/4 v2, 0x0

    if-nez v0, :cond_59

    .line 124
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;->speedStatus:Landroid/widget/ImageView;

    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    const/4 v0, 0x4

    .line 125
    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 126
    const-string v2, "acc_off"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setIconStatusAndVisible(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "type_accarrow"

    .line 127
    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setIconVisible(Ljava/lang/String;Z)V

    goto :goto_bd

    .line 128
    :cond_59
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasAccView;->isPilotNnpActive()Z

    move-result v0

    const/4 v3, 0x1

    if-eqz v0, :cond_7d

    .line 129
    invoke-virtual {p0, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 130
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;->speed:Landroid/widget/TextView;

    invoke-static {}, Lcom/hozonauto/commonbase/utils/ResUtil;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcom/hozonauto/adas/R$color;->function_color_link_default:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 131
    invoke-direct {p0, v2, v2}, Lcom/hozonauto/adas/view/AdasAccView;->updateBg(ZZ)V

    const-string v0, "acc_max"

    .line 132
    invoke-static {v1, v0, v3}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setIconStatusAndVisible(Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_bd

    .line 133
    :cond_7d
    iget v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mCurStatus:I

    if-ne v0, v3, :cond_9e

    .line 134
    invoke-virtual {p0, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 135
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;->speed:Landroid/widget/TextView;

    invoke-static {}, Lcom/hozonauto/commonbase/utils/ResUtil;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcom/hozonauto/adas/R$color;->acc_normal:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 136
    invoke-direct {p0, v3, v2}, Lcom/hozonauto/adas/view/AdasAccView;->updateBg(ZZ)V

    const-string v0, "acc_off"

    .line 137
    invoke-static {v1, v0, v3}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setIconStatusAndVisible(Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_bd

    :cond_9e
    const/4 v4, 0x2

    if-ne v0, v4, :cond_bd

    .line 139
    invoke-virtual {p0, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 140
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;->speed:Landroid/widget/TextView;

    invoke-static {}, Lcom/hozonauto/commonbase/utils/ResUtil;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v4, Lcom/hozonauto/adas/R$color;->function_color_link_default:I

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 141
    invoke-direct {p0, v3, v3}, Lcom/hozonauto/adas/view/AdasAccView;->updateBg(ZZ)V

    const-string v0, "acc_on"

    .line 142
    invoke-static {v1, v0, v3}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setIconStatusAndVisible(Ljava/lang/String;Ljava/lang/String;Z)V

    :cond_bd
    :goto_bd
    return-void
.end method


# virtual methods
.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 40
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/RelativeLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
    .registers 2

    .line 40
    invoke-super {p0}, Landroid/widget/RelativeLayout;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    return-object v0
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 3

    .line 91
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 92
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasAccView;->updateStatus()V

    .line 93
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "applySkin mAlarmBean:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " isAttach:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->isAttachedToWindow()Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Intelli_AccView"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasAccView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;

    if-eqz p1, :cond_44

    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasAccView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    if-eqz p1, :cond_44

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_44

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_3f

    goto :goto_44

    .line 97
    :cond_3f
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasAccView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    invoke-direct {p0, p1}, Lcom/hozonauto/adas/view/AdasAccView;->showLaneAccView(Lcom/hozonauto/adas/AlarmBean;)V

    :cond_44
    :goto_44
    return-void
.end method

.method public onDrivingStateChange(II)V
    .registers 6

    const/16 v0, 0x7d0

    if-eq p1, v0, :cond_12

    const/16 v1, 0xbb8

    if-ne p1, v1, :cond_9

    goto :goto_12

    .line 211
    :cond_9
    new-instance p1, Lcom/hozonauto/adas/view/AdasAccView$AccStateRunnable;

    invoke-direct {p1, p0, p2}, Lcom/hozonauto/adas/view/AdasAccView$AccStateRunnable;-><init>(Lcom/hozonauto/adas/view/AdasAccView;I)V

    invoke-static {p1}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;)V

    goto :goto_2f

    .line 200
    :cond_12
    :goto_12
    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasAccView;->mAccMaxRunnable:Lcom/hozonauto/adas/view/AdasAccView$AccMaxRunnable;

    if-nez v1, :cond_1e

    .line 201
    new-instance v1, Lcom/hozonauto/adas/view/AdasAccView$AccMaxRunnable;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/hozonauto/adas/view/AdasAccView$AccMaxRunnable;-><init>(Lcom/hozonauto/adas/view/AdasAccView;Lcom/hozonauto/adas/view/AdasAccView$1;)V

    iput-object v1, p0, Lcom/hozonauto/adas/view/AdasAccView;->mAccMaxRunnable:Lcom/hozonauto/adas/view/AdasAccView$AccMaxRunnable;

    :cond_1e
    if-ne p1, v0, :cond_23

    .line 204
    iput p2, p0, Lcom/hozonauto/adas/view/AdasAccView;->mCurPilotStatus:I

    goto :goto_25

    .line 206
    :cond_23
    iput p2, p0, Lcom/hozonauto/adas/view/AdasAccView;->mCurNnpStatus:I

    .line 208
    :goto_25
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasAccView;->mAccMaxRunnable:Lcom/hozonauto/adas/view/AdasAccView$AccMaxRunnable;

    invoke-static {p1}, Lcom/hozonauto/commonbase/task/TaskProxy;->cancel(Ljava/lang/Runnable;)V

    .line 209
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasAccView;->mAccMaxRunnable:Lcom/hozonauto/adas/view/AdasAccView$AccMaxRunnable;

    invoke-static {p1}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;)V

    :goto_2f
    return-void
.end method

.method public onNavAlarmEvent(Lcom/hozonauto/adas/AlarmBean;)V
    .registers 6

    if-eqz p1, :cond_54

    .line 184
    iget v0, p1, Lcom/hozonauto/adas/AlarmBean;->buttonType:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_54

    .line 185
    new-instance v0, Lcom/hozonauto/adas/view/AdasAccView$LaneAccShowRunnable;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/adas/view/AdasAccView$LaneAccShowRunnable;-><init>(Lcom/hozonauto/adas/view/AdasAccView;Lcom/hozonauto/adas/AlarmBean;)V

    .line 186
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

    .line 187
    invoke-static {v0}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;)V

    .line 189
    new-instance v0, Lcom/hozonauto/adas/view/AdasAccView$SpeedStatusRunnable;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/adas/view/AdasAccView$SpeedStatusRunnable;-><init>(Lcom/hozonauto/adas/view/AdasAccView;Lcom/hozonauto/adas/AlarmBean;)V

    .line 190
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasAccView;->speedStatusHandler:Landroid/os/Handler;

    const/16 v1, 0x119

    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 191
    invoke-static {v0}, Lcom/hozonauto/commonbase/task/TaskProxy;->cancel(Ljava/lang/Runnable;)V

    .line 192
    invoke-static {v0}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;)V

    .line 193
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasAccView;->speedStatusHandler:Landroid/os/Handler;

    iget-wide v2, p0, Lcom/hozonauto/adas/view/AdasAccView;->SPEED_DELAY_TIME:J

    invoke-virtual {p1, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_54
    return-void
.end method

.method public setCurrentSpeed(Lcom/hozonauto/adas/AlarmBean;)V
    .registers 5

    .line 147
    iget-object v0, p1, Lcom/hozonauto/adas/AlarmBean;->speed:Ljava/lang/String;

    invoke-static {v0}, Lcom/hozonauto/commonbase/res/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 150
    :cond_9
    invoke-direct {p0, p1}, Lcom/hozonauto/adas/view/AdasAccView;->isAccSpeedSetUnable(Lcom/hozonauto/adas/AlarmBean;)Z

    move-result v0

    .line 151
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

    if-eqz v0, :cond_3f

    .line 153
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

    .line 156
    :cond_3f
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasAccView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneAccViewBinding;->speed:Landroid/widget/TextView;

    iget-object v2, p1, Lcom/hozonauto/adas/AlarmBean;->speed:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 157
    iget-object p1, p1, Lcom/hozonauto/adas/AlarmBean;->speed:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {v1, p1}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setIconSpeed(Ljava/lang/String;I)V

    return-void
.end method
