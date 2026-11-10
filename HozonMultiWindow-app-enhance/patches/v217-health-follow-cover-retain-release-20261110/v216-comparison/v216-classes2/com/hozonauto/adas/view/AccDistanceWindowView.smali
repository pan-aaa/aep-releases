.class public Lcom/hozonauto/adas/view/AccDistanceWindowView;
.super Landroid/widget/LinearLayout;
.source "AccDistanceWindowView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/adas/view/AccDistanceWindowView$AlarmRunnable;
    }
.end annotation


# instance fields
.field private ACC_DELAY_TIME:J

.field private currentDistance:I

.field private mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

.field private mAlarmRunnable:Lcom/hozonauto/adas/view/AccDistanceWindowView$AlarmRunnable;

.field private stepsBg:Landroid/widget/ImageView;

.field private tvAccDistance:Landroid/widget/TextView;

.field private final warnHandler:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 46
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const-wide/16 v0, 0xbb8

    .line 29
    iput-wide v0, p0, Lcom/hozonauto/adas/view/AccDistanceWindowView;->ACC_DELAY_TIME:J

    const/4 v0, 0x0

    .line 34
    iput v0, p0, Lcom/hozonauto/adas/view/AccDistanceWindowView;->currentDistance:I

    .line 84
    new-instance v0, Lcom/hozonauto/adas/view/AccDistanceWindowView$1;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/hozonauto/adas/view/AccDistanceWindowView$1;-><init>(Lcom/hozonauto/adas/view/AccDistanceWindowView;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/hozonauto/adas/view/AccDistanceWindowView;->warnHandler:Landroid/os/Handler;

    .line 47
    invoke-direct {p0, p1}, Lcom/hozonauto/adas/view/AccDistanceWindowView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 5

    .line 51
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-wide/16 v0, 0xbb8

    .line 29
    iput-wide v0, p0, Lcom/hozonauto/adas/view/AccDistanceWindowView;->ACC_DELAY_TIME:J

    const/4 p2, 0x0

    .line 34
    iput p2, p0, Lcom/hozonauto/adas/view/AccDistanceWindowView;->currentDistance:I

    .line 84
    new-instance p2, Lcom/hozonauto/adas/view/AccDistanceWindowView$1;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p2, p0, v0}, Lcom/hozonauto/adas/view/AccDistanceWindowView$1;-><init>(Lcom/hozonauto/adas/view/AccDistanceWindowView;Landroid/os/Looper;)V

    iput-object p2, p0, Lcom/hozonauto/adas/view/AccDistanceWindowView;->warnHandler:Landroid/os/Handler;

    .line 52
    invoke-direct {p0, p1}, Lcom/hozonauto/adas/view/AccDistanceWindowView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$100(Lcom/hozonauto/adas/view/AccDistanceWindowView;)Landroid/os/Handler;
    .registers 1

    .line 25
    iget-object p0, p0, Lcom/hozonauto/adas/view/AccDistanceWindowView;->warnHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$200(Lcom/hozonauto/adas/view/AccDistanceWindowView;Z)V
    .registers 2

    .line 25
    invoke-direct {p0, p1}, Lcom/hozonauto/adas/view/AccDistanceWindowView;->hide(Z)V

    return-void
.end method

.method static synthetic access$302(Lcom/hozonauto/adas/view/AccDistanceWindowView;Lcom/hozonauto/adas/AlarmBean;)Lcom/hozonauto/adas/AlarmBean;
    .registers 2

    .line 25
    iput-object p1, p0, Lcom/hozonauto/adas/view/AccDistanceWindowView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    return-object p1
.end method

.method private hide(Z)V
    .registers 3

    if-eqz p1, :cond_5

    const/16 v0, 0x8

    goto :goto_6

    :cond_5
    const/4 v0, 0x0

    .line 98
    :goto_6
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    if-eqz p1, :cond_14

    .line 100
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    iget-object v0, p0, Lcom/hozonauto/adas/view/AccDistanceWindowView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    :cond_14
    return-void
.end method

.method private initView(Landroid/content/Context;)V
    .registers 3

    .line 56
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcom/hozonauto/adas/R$layout;->acc_distance_window_view:I

    invoke-virtual {p1, v0, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 57
    sget v0, Lcom/hozonauto/adas/R$id;->tv_acc_distance:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/adas/view/AccDistanceWindowView;->tvAccDistance:Landroid/widget/TextView;

    .line 58
    sget v0, Lcom/hozonauto/adas/R$id;->iv_steps_bg:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/hozonauto/adas/view/AccDistanceWindowView;->stepsBg:Landroid/widget/ImageView;

    return-void
.end method

.method private initViewWithSkinMode()V
    .registers 4

    .line 132
    iget-object v0, p0, Lcom/hozonauto/adas/view/AccDistanceWindowView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    if-eqz v0, :cond_29

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_b

    goto :goto_29

    .line 135
    :cond_b
    iget-object v0, p0, Lcom/hozonauto/adas/view/AccDistanceWindowView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    iget v0, v0, Lcom/hozonauto/adas/AlarmBean;->instructValue:I

    iput v0, p0, Lcom/hozonauto/adas/view/AccDistanceWindowView;->currentDistance:I

    .line 136
    iget-object v0, p0, Lcom/hozonauto/adas/view/AccDistanceWindowView;->tvAccDistance:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lcom/hozonauto/adas/view/AccDistanceWindowView;->currentDistance:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_29
    :goto_29
    return-void
.end method


# virtual methods
.method protected bridge synthetic generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 25
    invoke-super {p0}, Landroid/widget/LinearLayout;->generateDefaultLayoutParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 25
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 25
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
    .registers 2

    .line 25
    invoke-super {p0}, Landroid/widget/LinearLayout;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    return-object v0
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 2

    .line 141
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 142
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AccDistanceWindowView;->initViewWithSkinMode()V

    return-void
.end method

.method public onNavAlarmEvent(Lcom/hozonauto/adas/AlarmBean;)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    .line 65
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "distance:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Lcom/hozonauto/adas/AlarmBean;->instructValue:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AccDistanceWindowView"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    iput-object p1, p0, Lcom/hozonauto/adas/view/AccDistanceWindowView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    .line 67
    iget-object p1, p0, Lcom/hozonauto/adas/view/AccDistanceWindowView;->mAlarmRunnable:Lcom/hozonauto/adas/view/AccDistanceWindowView$AlarmRunnable;

    if-nez p1, :cond_29

    .line 68
    new-instance p1, Lcom/hozonauto/adas/view/AccDistanceWindowView$AlarmRunnable;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/hozonauto/adas/view/AccDistanceWindowView$AlarmRunnable;-><init>(Lcom/hozonauto/adas/view/AccDistanceWindowView;Lcom/hozonauto/adas/view/AccDistanceWindowView$1;)V

    iput-object p1, p0, Lcom/hozonauto/adas/view/AccDistanceWindowView;->mAlarmRunnable:Lcom/hozonauto/adas/view/AccDistanceWindowView$AlarmRunnable;

    .line 70
    :cond_29
    iget-object p1, p0, Lcom/hozonauto/adas/view/AccDistanceWindowView;->warnHandler:Landroid/os/Handler;

    const/16 v0, 0x109

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 71
    iget-object p1, p0, Lcom/hozonauto/adas/view/AccDistanceWindowView;->mAlarmRunnable:Lcom/hozonauto/adas/view/AccDistanceWindowView$AlarmRunnable;

    invoke-static {p1}, Lcom/hozonauto/commonbase/task/TaskProxy;->cancel(Ljava/lang/Runnable;)V

    .line 72
    iget-object p1, p0, Lcom/hozonauto/adas/view/AccDistanceWindowView;->mAlarmRunnable:Lcom/hozonauto/adas/view/AccDistanceWindowView$AlarmRunnable;

    invoke-static {p1}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;)V

    .line 73
    iget-object p1, p0, Lcom/hozonauto/adas/view/AccDistanceWindowView;->warnHandler:Landroid/os/Handler;

    iget-wide v1, p0, Lcom/hozonauto/adas/view/AccDistanceWindowView;->ACC_DELAY_TIME:J

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method

.method public updateViewBg()V
    .registers 3

    .line 105
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_c0

    iget-object v0, p0, Lcom/hozonauto/adas/view/AccDistanceWindowView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    if-eqz v0, :cond_c0

    const/4 v0, 0x0

    .line 106
    invoke-direct {p0, v0}, Lcom/hozonauto/adas/view/AccDistanceWindowView;->hide(Z)V

    .line 107
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AccDistanceWindowView;->initViewWithSkinMode()V

    .line 110
    iget v0, p0, Lcom/hozonauto/adas/view/AccDistanceWindowView;->currentDistance:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_9e

    const/4 v1, 0x2

    if-eq v0, v1, :cond_80

    const/4 v1, 0x3

    if-eq v0, v1, :cond_62

    const/4 v1, 0x4

    if-eq v0, v1, :cond_41

    .line 124
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp36()Z

    move-result v0

    if-eqz v0, :cond_29

    sget v0, Lcom/hozonauto/adas/R$drawable;->acc_step_36_5:I

    goto/16 :goto_bb

    :cond_29
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40()Z

    move-result v0

    if-eqz v0, :cond_33

    sget v0, Lcom/hozonauto/adas/R$drawable;->acc_step_40_5:I

    goto/16 :goto_bb

    :cond_33
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp41()Z

    move-result v0

    if-eqz v0, :cond_3d

    sget v0, Lcom/hozonauto/adas/R$drawable;->acc_step_41_5:I

    goto/16 :goto_bb

    :cond_3d
    sget v0, Lcom/hozonauto/adas/R$drawable;->acc_steps_5:I

    goto/16 :goto_bb

    .line 112
    :cond_41
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp36()Z

    move-result v0

    if-eqz v0, :cond_4b

    sget v0, Lcom/hozonauto/adas/R$drawable;->acc_step_36_4:I

    goto/16 :goto_bb

    :cond_4b
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40()Z

    move-result v0

    if-eqz v0, :cond_55

    sget v0, Lcom/hozonauto/adas/R$drawable;->acc_step_40_4:I

    goto/16 :goto_bb

    :cond_55
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp41()Z

    move-result v0

    if-eqz v0, :cond_5f

    sget v0, Lcom/hozonauto/adas/R$drawable;->acc_step_41_4:I

    goto/16 :goto_bb

    :cond_5f
    sget v0, Lcom/hozonauto/adas/R$drawable;->acc_steps_4:I

    goto :goto_bb

    .line 115
    :cond_62
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp36()Z

    move-result v0

    if-eqz v0, :cond_6b

    sget v0, Lcom/hozonauto/adas/R$drawable;->acc_step_36_3:I

    goto :goto_bb

    :cond_6b
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40()Z

    move-result v0

    if-eqz v0, :cond_74

    sget v0, Lcom/hozonauto/adas/R$drawable;->acc_step_40_3:I

    goto :goto_bb

    :cond_74
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp41()Z

    move-result v0

    if-eqz v0, :cond_7d

    sget v0, Lcom/hozonauto/adas/R$drawable;->acc_step_41_3:I

    goto :goto_bb

    :cond_7d
    sget v0, Lcom/hozonauto/adas/R$drawable;->acc_steps_3:I

    goto :goto_bb

    .line 118
    :cond_80
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp36()Z

    move-result v0

    if-eqz v0, :cond_89

    sget v0, Lcom/hozonauto/adas/R$drawable;->acc_step_36_2:I

    goto :goto_bb

    :cond_89
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40()Z

    move-result v0

    if-eqz v0, :cond_92

    sget v0, Lcom/hozonauto/adas/R$drawable;->acc_step_40_2:I

    goto :goto_bb

    :cond_92
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp41()Z

    move-result v0

    if-eqz v0, :cond_9b

    sget v0, Lcom/hozonauto/adas/R$drawable;->acc_step_41_2:I

    goto :goto_bb

    :cond_9b
    sget v0, Lcom/hozonauto/adas/R$drawable;->acc_steps_2:I

    goto :goto_bb

    .line 121
    :cond_9e
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp36()Z

    move-result v0

    if-eqz v0, :cond_a7

    sget v0, Lcom/hozonauto/adas/R$drawable;->acc_step_36_1:I

    goto :goto_bb

    :cond_a7
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40()Z

    move-result v0

    if-eqz v0, :cond_b0

    sget v0, Lcom/hozonauto/adas/R$drawable;->acc_step_40_1:I

    goto :goto_bb

    :cond_b0
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp41()Z

    move-result v0

    if-eqz v0, :cond_b9

    sget v0, Lcom/hozonauto/adas/R$drawable;->acc_step_41_1:I

    goto :goto_bb

    :cond_b9
    sget v0, Lcom/hozonauto/adas/R$drawable;->acc_steps_1:I

    .line 127
    :goto_bb
    iget-object v1, p0, Lcom/hozonauto/adas/view/AccDistanceWindowView;->stepsBg:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_c0
    return-void
.end method
