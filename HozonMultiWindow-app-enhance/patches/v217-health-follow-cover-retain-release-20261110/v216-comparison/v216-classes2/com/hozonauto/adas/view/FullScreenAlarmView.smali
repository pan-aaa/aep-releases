.class public Lcom/hozonauto/adas/view/FullScreenAlarmView;
.super Landroid/widget/RelativeLayout;
.source "FullScreenAlarmView.java"


# instance fields
.field private mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

.field private mAnimatorAlpha:Landroid/animation/ObjectAnimator;

.field private mBinding:Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 35
    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 36
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/adas/view/FullScreenAlarmView;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 40
    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 41
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/adas/view/FullScreenAlarmView;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 45
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 46
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/adas/view/FullScreenAlarmView;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private initView(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 50
    sget p2, Lcom/hozonauto/adas/R$layout;->map_alarm_full_view:I

    invoke-static {p1, p2, p0}, Landroid/widget/RelativeLayout;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 51
    invoke-static {p1}, Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;->bind(Landroid/view/View;)Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/adas/view/FullScreenAlarmView;->mBinding:Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;

    return-void
.end method


# virtual methods
.method public destroy()V
    .registers 2

    .line 97
    iget-object v0, p0, Lcom/hozonauto/adas/view/FullScreenAlarmView;->mAnimatorAlpha:Landroid/animation/ObjectAnimator;

    if-eqz v0, :cond_a

    .line 98
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->cancel()V

    const/4 v0, 0x0

    .line 99
    iput-object v0, p0, Lcom/hozonauto/adas/view/FullScreenAlarmView;->mAnimatorAlpha:Landroid/animation/ObjectAnimator;

    :cond_a
    return-void
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 28
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/RelativeLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public getBgAnimation()Landroid/animation/ObjectAnimator;
    .registers 4

    .line 87
    iget-object v0, p0, Lcom/hozonauto/adas/view/FullScreenAlarmView;->mAnimatorAlpha:Landroid/animation/ObjectAnimator;

    if-nez v0, :cond_21

    const/4 v0, 0x3

    new-array v0, v0, [F

    .line 88
    fill-array-data v0, :array_24

    .line 89
    iget-object v1, p0, Lcom/hozonauto/adas/view/FullScreenAlarmView;->mBinding:Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;

    iget-object v1, v1, Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;->alarmFullBg:Landroid/widget/RelativeLayout;

    const-string v2, "alpha"

    invoke-static {v1, v2, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/adas/view/FullScreenAlarmView;->mAnimatorAlpha:Landroid/animation/ObjectAnimator;

    const-wide/16 v1, 0x4b0

    .line 90
    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 91
    iget-object v0, p0, Lcom/hozonauto/adas/view/FullScreenAlarmView;->mAnimatorAlpha:Landroid/animation/ObjectAnimator;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    .line 93
    :cond_21
    iget-object v0, p0, Lcom/hozonauto/adas/view/FullScreenAlarmView;->mAnimatorAlpha:Landroid/animation/ObjectAnimator;

    return-object v0

    :array_24
    .array-data 4
        0x3e99999a    # 0.3f
        0x3f800000    # 1.0f
        0x3e99999a    # 0.3f
    .end array-data
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
    .registers 2

    .line 28
    invoke-super {p0}, Landroid/widget/RelativeLayout;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    return-object v0
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 5

    .line 111
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 112
    iget-object p1, p0, Lcom/hozonauto/adas/view/FullScreenAlarmView;->mBinding:Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;->alarmCenterBigRl:Landroid/widget/RelativeLayout;

    invoke-static {}, Lcom/hozonauto/commonbase/utils/ResUtil;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozonauto/adas/R$drawable;->adas_center_alarm_bg:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 113
    iget-object p1, p0, Lcom/hozonauto/adas/view/FullScreenAlarmView;->mBinding:Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;->alarmFullContent:Landroid/widget/TextView;

    sget v0, Lcom/hozonauto/adas/R$color;->neutral_color_text_primary:I

    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ResUtil;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 115
    iget-object p1, p0, Lcom/hozonauto/adas/view/FullScreenAlarmView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    if-eqz p1, :cond_4a

    iget-object p1, p1, Lcom/hozonauto/adas/AlarmBean;->img:Ljava/lang/String;

    if-eqz p1, :cond_4a

    .line 116
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget-object v0, p0, Lcom/hozonauto/adas/view/FullScreenAlarmView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    iget-object v0, v0, Lcom/hozonauto/adas/AlarmBean;->img:Ljava/lang/String;

    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "drawable"

    invoke-virtual {p1, v0, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 117
    iget-object v0, p0, Lcom/hozonauto/adas/view/FullScreenAlarmView;->mBinding:Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;->alarmFullIv:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_4a
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 1

    .line 105
    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    .line 106
    invoke-virtual {p0}, Lcom/hozonauto/adas/view/FullScreenAlarmView;->destroy()V

    return-void
.end method

.method public setData(Lcom/hozonauto/adas/AlarmBean;)V
    .registers 7

    .line 55
    iput-object p1, p0, Lcom/hozonauto/adas/view/FullScreenAlarmView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    .line 56
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p1, Lcom/hozonauto/adas/AlarmBean;->img:Ljava/lang/String;

    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "drawable"

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 57
    iget-object v1, p0, Lcom/hozonauto/adas/view/FullScreenAlarmView;->mBinding:Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;

    iget-object v1, v1, Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;->alarmCenterBigRl:Landroid/widget/RelativeLayout;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 58
    iget-object v1, p0, Lcom/hozonauto/adas/view/FullScreenAlarmView;->mBinding:Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;

    iget-object v1, v1, Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;->alarmFullIv:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 59
    iget-object v0, p0, Lcom/hozonauto/adas/view/FullScreenAlarmView;->mBinding:Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;->alarmFullTitle:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/hozonauto/adas/AlarmBean;->title:Ljava/lang/String;

    invoke-static {v1}, Lcom/hozonauto/commonbase/res/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_37

    const/16 v2, 0x8

    :cond_37
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 60
    iget-object v0, p1, Lcom/hozonauto/adas/AlarmBean;->title:Ljava/lang/String;

    invoke-static {v0}, Lcom/hozonauto/commonbase/res/utils/StringUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "string"

    if-eqz v0, :cond_61

    .line 61
    iget-object v0, p0, Lcom/hozonauto/adas/view/FullScreenAlarmView;->mBinding:Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;->alarmFullTitle:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget-object v3, p1, Lcom/hozonauto/adas/AlarmBean;->title:Ljava/lang/String;

    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v1, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(I)V

    .line 63
    :cond_61
    iget-object v0, p1, Lcom/hozonauto/adas/AlarmBean;->text:Ljava/lang/String;

    invoke-static {v0}, Lcom/hozonauto/commonbase/res/utils/StringUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_86

    .line 64
    iget-object v0, p0, Lcom/hozonauto/adas/view/FullScreenAlarmView;->mBinding:Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;->alarmFullContent:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget-object p1, p1, Lcom/hozonauto/adas/AlarmBean;->text:Ljava/lang/String;

    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, p1, v1, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    .line 66
    :cond_86
    invoke-virtual {p0}, Lcom/hozonauto/adas/view/FullScreenAlarmView;->getBgAnimation()Landroid/animation/ObjectAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    return-void
.end method

.method public setMapFullDialogBgData(Lcom/hozonauto/adas/AlarmBean;)V
    .registers 6

    .line 81
    iget-object v0, p0, Lcom/hozonauto/adas/view/FullScreenAlarmView;->mBinding:Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;->alarmFullBgIv:Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget v2, p1, Lcom/hozonauto/adas/AlarmBean;->backgroundType:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_10

    sget v2, Lcom/hozonauto/adas/R$drawable;->battery_thermal_diffusion_bg_right:I

    goto :goto_12

    :cond_10
    sget v2, Lcom/hozonauto/adas/R$drawable;->battery_thermal_diffusion_green_bg_right:I

    :goto_12
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 82
    iget-object v0, p0, Lcom/hozonauto/adas/view/FullScreenAlarmView;->mBinding:Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;->alarmFullBgIvLeft:Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget p1, p1, Lcom/hozonauto/adas/AlarmBean;->backgroundType:I

    if-ne p1, v3, :cond_28

    sget p1, Lcom/hozonauto/adas/R$drawable;->battery_thermal_diffusion_bg_left:I

    goto :goto_2a

    :cond_28
    sget p1, Lcom/hozonauto/adas/R$drawable;->battery_thermal_diffusion_green_bg_left:I

    :goto_2a
    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 83
    invoke-virtual {p0}, Lcom/hozonauto/adas/view/FullScreenAlarmView;->getBgAnimation()Landroid/animation/ObjectAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    return-void
.end method

.method public setMapFullDialogData(Lcom/hozonauto/adas/AlarmBean;)V
    .registers 7

    .line 70
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p1, Lcom/hozonauto/adas/AlarmBean;->img:Ljava/lang/String;

    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "drawable"

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 71
    iget-object v1, p0, Lcom/hozonauto/adas/view/FullScreenAlarmView;->mBinding:Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;

    iget-object v1, v1, Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;->alarmCenterBigRl:Landroid/widget/RelativeLayout;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 72
    iget-object v1, p0, Lcom/hozonauto/adas/view/FullScreenAlarmView;->mBinding:Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;

    iget-object v1, v1, Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;->alarmFullTitle:Landroid/widget/TextView;

    iget-object v3, p1, Lcom/hozonauto/adas/AlarmBean;->title:Ljava/lang/String;

    invoke-static {v3}, Lcom/hozonauto/commonbase/res/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2e

    const/16 v2, 0x8

    :cond_2e
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 73
    iget-object v1, p0, Lcom/hozonauto/adas/view/FullScreenAlarmView;->mBinding:Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;

    iget-object v1, v1, Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;->alarmFullBgIv:Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget v3, p1, Lcom/hozonauto/adas/AlarmBean;->backgroundType:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_41

    sget v3, Lcom/hozonauto/adas/R$drawable;->battery_thermal_diffusion_bg_round:I

    goto :goto_43

    :cond_41
    sget v3, Lcom/hozonauto/adas/R$drawable;->adas_alarm_blue_bg:I

    :goto_43
    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 74
    iget v1, p1, Lcom/hozonauto/adas/AlarmBean;->backgroundType:I

    if-ne v1, v4, :cond_5a

    iget p1, p1, Lcom/hozonauto/adas/AlarmBean;->buttonType:I

    const/4 v1, 0x1

    if-ne p1, v1, :cond_5a

    .line 75
    iget-object p1, p0, Lcom/hozonauto/adas/view/FullScreenAlarmView;->mBinding:Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/MapAlarmFullViewBinding;->alarmFullIv:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 77
    :cond_5a
    invoke-virtual {p0}, Lcom/hozonauto/adas/view/FullScreenAlarmView;->getBgAnimation()Landroid/animation/ObjectAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    return-void
.end method
