.class public Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;
.super Landroid/widget/LinearLayout;
.source "NavRoadSpeedLimitView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/adas/view/NavRoadSpeedLimitView$RoadSpeedLimitShowRunnable;
    }
.end annotation


# instance fields
.field private mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

.field private mIsCameraLimit:Z

.field private mOverLimit:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    .line 61
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 65
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 69
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, -0x1

    .line 37
    iput p2, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mOverLimit:I

    .line 70
    invoke-direct {p0, p1}, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;Lcom/hozonauto/adas/AlarmBean;)V
    .registers 2

    .line 33
    invoke-direct {p0, p1}, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->showRoadSpeedLimitView(Lcom/hozonauto/adas/AlarmBean;)V

    return-void
.end method

.method private initView(Landroid/content/Context;)V
    .registers 3

    .line 74
    sget v0, Lcom/hozonauto/adas/R$layout;->nav_road_speed_limit:I

    invoke-static {p1, v0, p0}, Landroid/widget/LinearLayout;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 75
    invoke-static {p1}, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->bind(Landroid/view/View;)Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    return-void
.end method

.method private showHideRoadCamera()V
    .registers 5

    .line 172
    iget-object v0, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->navRoadCamera:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getVisibility()I

    move-result v0

    .line 173
    iget-boolean v1, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mIsCameraLimit:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_f

    move v1, v2

    goto :goto_11

    :cond_f
    const/16 v1, 0x8

    :goto_11
    if-eq v1, v0, :cond_4a

    .line 175
    iget-object v0, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->navRoadCamera:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    if-nez v1, :cond_1e

    const/4 v0, 0x1

    goto :goto_1f

    :cond_1e
    move v0, v2

    .line 176
    :goto_1f
    invoke-static {v0}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setShowCamera(Z)V

    .line 177
    iget-object v0, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->navRoadCamera:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_34

    .line 178
    iget-object v0, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->navRoadSpeedLimit:Landroid/widget/TextView;

    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    goto :goto_4a

    .line 180
    :cond_34
    iget-object v0, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->navRoadSpeedLimit:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v3, Lcom/hozonauto/adas/R$dimen;->px_7:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {v0, v2, v1, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    :cond_4a
    :goto_4a
    return-void
.end method

.method private showRoadSpeedLimitView(Lcom/hozonauto/adas/AlarmBean;)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    .line 103
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "showRoadSpeedLimitView--alarm="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/hozonauto/adas/AlarmBean;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NavRoadSpeedLimitView"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    iget v0, p1, Lcom/hozonauto/adas/AlarmBean;->id:I

    const/16 v1, 0xfa5

    const/4 v2, 0x0

    if-eq v0, v1, :cond_4e

    packed-switch v0, :pswitch_data_56

    goto :goto_55

    .line 114
    :pswitch_28
    iget p1, p1, Lcom/hozonauto/adas/AlarmBean;->instructValue:I

    invoke-virtual {p0, p1}, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->showOverLimitView(I)V

    goto :goto_55

    .line 109
    :pswitch_2e
    iget p1, p1, Lcom/hozonauto/adas/AlarmBean;->instructValue:I

    .line 110
    iget-object v0, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->navRoadSpeedLimitRemind:Landroid/widget/ImageView;

    if-lez p1, :cond_37

    goto :goto_39

    :cond_37
    const/16 v2, 0x8

    :goto_39
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 111
    iget-object v0, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->navRoadSpeedLimitRemind:Landroid/widget/ImageView;

    invoke-static {p1}, Lcom/hozonauto/adas/IntelliUtils;->getTsrProhibitIcon(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_55

    .line 106
    :pswitch_48
    iget-object p1, p1, Lcom/hozonauto/adas/AlarmBean;->speed:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->setRoadLimitSpeed(Ljava/lang/String;)V

    goto :goto_55

    .line 117
    :cond_4e
    iget p1, p1, Lcom/hozonauto/adas/AlarmBean;->instructValue:I

    if-nez p1, :cond_53

    const/4 v2, 0x1

    :cond_53
    iput-boolean v2, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mIsCameraLimit:Z

    :goto_55
    return-void

    :pswitch_data_56
    .packed-switch 0x3eb
        :pswitch_48
        :pswitch_2e
        :pswitch_28
    .end packed-switch
.end method


# virtual methods
.method protected bridge synthetic generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 33
    invoke-super {p0}, Landroid/widget/LinearLayout;->generateDefaultLayoutParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 33
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 33
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
    .registers 2

    .line 33
    invoke-super {p0}, Landroid/widget/LinearLayout;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    return-object v0
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 2

    .line 194
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 195
    iget-object p1, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    if-eqz p1, :cond_1d

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p1

    if-nez p1, :cond_1d

    iget-object p1, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->speedLimitRl:Landroid/widget/RelativeLayout;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_18

    goto :goto_1d

    .line 198
    :cond_18
    iget p1, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mOverLimit:I

    invoke-virtual {p0, p1}, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->showOverLimitView(I)V

    :cond_1d
    :goto_1d
    return-void
.end method

.method public onNavAlarmEvent(Lcom/hozonauto/adas/AlarmBean;)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    .line 83
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "nav_speed_limit id:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Lcom/hozonauto/adas/AlarmBean;->id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " alarm type:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Lcom/hozonauto/adas/AlarmBean;->buttonType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NavRoadSpeedLimitView"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    iget v0, p1, Lcom/hozonauto/adas/AlarmBean;->buttonType:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_32

    .line 85
    new-instance v0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView$RoadSpeedLimitShowRunnable;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView$RoadSpeedLimitShowRunnable;-><init>(Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;Lcom/hozonauto/adas/AlarmBean;)V

    invoke-static {v0}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;)V

    :cond_32
    return-void
.end method

.method public releasePageView()V
    .registers 2

    .line 186
    iget-object v0, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->speedLimitPag:Lcom/hozonauto/adas/view/SkinCompatPagView;

    if-eqz v0, :cond_d

    .line 187
    invoke-virtual {v0}, Lcom/hozonauto/adas/view/SkinCompatPagView;->stop()V

    const/4 v0, 0x0

    .line 188
    invoke-static {v0}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setShowExceed(Z)V

    :cond_d
    return-void
.end method

.method public setRoadLimitSpeed(Ljava/lang/String;)V
    .registers 6

    .line 153
    iget-object v0, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    if-eqz v0, :cond_51

    invoke-static {p1}, Lcom/hozonauto/commonbase/res/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_51

    .line 156
    :cond_b
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const-string v1, "type_speedlimit"

    const/4 v2, 0x0

    if-nez v0, :cond_22

    .line 157
    iget-object p1, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->speedLimitRl:Landroid/widget/RelativeLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 158
    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setIconVisible(Ljava/lang/String;Z)V

    goto :goto_4e

    .line 160
    :cond_22
    iget-object v0, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->speedLimitRl:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result v0

    const/4 v3, 0x1

    if-nez v0, :cond_2f

    move v0, v3

    goto :goto_30

    :cond_2f
    move v0, v2

    :goto_30
    if-nez v0, :cond_3c

    .line 162
    iget-object v0, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->speedLimitRl:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 163
    invoke-static {v1, v3}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setIconVisible(Ljava/lang/String;Z)V

    .line 165
    :cond_3c
    iget-object v0, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->navRoadSpeedLimit:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 166
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p1}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setSpeed(I)V

    .line 168
    :goto_4e
    invoke-direct {p0}, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->showHideRoadCamera()V

    :cond_51
    :goto_51
    return-void
.end method

.method public showOverLimitView(I)V
    .registers 4

    .line 130
    iput p1, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mOverLimit:I

    const/4 v0, 0x0

    const-string v1, "NavRoadSpeedLimitView"

    if-lez p1, :cond_3b

    const-string p1, "showOverLimitView--speedLimitPag.play()"

    .line 132
    invoke-static {v1, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 133
    iget-object p1, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->speedLimitPag:Lcom/hozonauto/adas/view/SkinCompatPagView;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 134
    iget-object p1, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->speedLimitPag:Lcom/hozonauto/adas/view/SkinCompatPagView;

    invoke-virtual {p1}, Lorg/libpag/PAGImageView;->isPlaying()Z

    move-result p1

    if-nez p1, :cond_31

    .line 135
    iget-object p1, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->speedLimitPag:Lcom/hozonauto/adas/view/SkinCompatPagView;

    const-string v0, "adas_limit_speed_over_bmp.pag"

    invoke-virtual {p1, v0}, Lcom/hozonauto/adas/view/SkinCompatPagView;->showPag(Ljava/lang/String;)V

    .line 136
    iget-object p1, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->speedLimitPag:Lcom/hozonauto/adas/view/SkinCompatPagView;

    invoke-virtual {p1}, Lorg/libpag/PAGImageView;->play()V

    const/4 p1, 0x1

    .line 137
    invoke-static {p1}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setShowExceed(Z)V

    .line 139
    :cond_31
    iget-object p1, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->navRoadSpeedLimitBg:Landroid/widget/TextView;

    sget v0, Lcom/hozonauto/adas/R$drawable;->bg_transparent:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    goto :goto_66

    :cond_3b
    const-string p1, "showOverLimitView--speedLimitPag.stop()"

    .line 141
    invoke-static {v1, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    iget-object p1, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->speedLimitPag:Lcom/hozonauto/adas/view/SkinCompatPagView;

    invoke-virtual {p1}, Lorg/libpag/PAGImageView;->isPlaying()Z

    move-result p1

    if-eqz p1, :cond_54

    .line 143
    iget-object p1, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->speedLimitPag:Lcom/hozonauto/adas/view/SkinCompatPagView;

    invoke-virtual {p1}, Lcom/hozonauto/adas/view/SkinCompatPagView;->stop()V

    .line 144
    invoke-static {v0}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setShowExceed(Z)V

    .line 146
    :cond_54
    iget-object p1, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->speedLimitPag:Lcom/hozonauto/adas/view/SkinCompatPagView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 147
    iget-object p1, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->navRoadSpeedLimitBg:Landroid/widget/TextView;

    sget v0, Lcom/hozonauto/adas/R$drawable;->map_nnp_icon_speed_limit_xlarge:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 149
    :goto_66
    invoke-direct {p0}, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->showHideRoadCamera()V

    return-void
.end method
