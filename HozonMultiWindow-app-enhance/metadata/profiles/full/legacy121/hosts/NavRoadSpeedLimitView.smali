.class public Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;
.super Lskin/support/widget/SkinCompatLinearLayout;
.source "NavRoadSpeedLimitView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/adas/view/NavRoadSpeedLimitView$RoadSpeedLimitShowRunnable;
    }
.end annotation


# static fields
.field public static final OVER_LIMIT_SPEED_OFF:I = -0x1

.field public static final OVER_LIMIT_SPEED_ON:I = 0x1

.field public static final ROAD_LIMIT_SPEED_TEXT:Ljava/lang/String; = "0"

.field private static final TAG:Ljava/lang/String; = "NavRoadSpeedLimitView"


# instance fields
.field private mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

.field private mIsCameraLimit:Z

.field private mOverLimit:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 58
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 62
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 66
    invoke-direct {p0, p1, p2, p3}, Lskin/support/widget/SkinCompatLinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, -0x1

    .line 34
    iput p2, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mOverLimit:I

    .line 67
    invoke-direct {p0, p1}, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;Lcom/hozonauto/adas/AlarmBean;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1}, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->showRoadSpeedLimitView(Lcom/hozonauto/adas/AlarmBean;)V

    return-void
.end method

.method private initView(Landroid/content/Context;)V
    .locals 1

    .line 71
    sget v0, Lcom/hozonauto/adas/R$layout;->nav_road_speed_limit:I

    invoke-static {p1, v0, p0}, Landroid/widget/LinearLayout;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 72
    invoke-static {p1}, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->bind(Landroid/view/View;)Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    return-void
.end method

.method private showHideRoadCamera()V
    .locals 4

    .line 154
    iget-object v0, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->navRoadCamera:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getVisibility()I

    move-result v0

    .line 155
    iget-boolean v1, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mIsCameraLimit:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    :goto_0
    if-eq v1, v0, :cond_2

    .line 157
    iget-object v0, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->navRoadCamera:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 159
    iget-object v0, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->navRoadCamera:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    .line 160
    iget-object v0, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->navRoadSpeedLimit:Landroid/widget/TextView;

    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    goto :goto_1

    .line 162
    :cond_1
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

    :cond_2
    :goto_1
    return-void
.end method

.method private showRoadSpeedLimitView(Lcom/hozonauto/adas/AlarmBean;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    .line 90
    :cond_0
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

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    iget v0, p1, Lcom/hozonauto/adas/AlarmBean;->id:I

    const/16 v1, 0xfa5

    const/4 v2, 0x0

    if-eq v0, v1, :cond_2

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    .line 101
    :pswitch_0
    iget p1, p1, Lcom/hozonauto/adas/AlarmBean;->instructValue:I

    invoke-static {p1}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setLegacyOverLimit(I)V

    invoke-virtual {p0, p1}, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->showOverLimitView(I)V

    goto :goto_1

    .line 96
    :pswitch_1
    iget p1, p1, Lcom/hozonauto/adas/AlarmBean;->instructValue:I

    .line 97
    iget-object v0, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->navRoadSpeedLimitRemind:Landroid/widget/ImageView;

    if-lez p1, :cond_1

    goto :goto_0

    :cond_1
    const/16 v2, 0x8

    :goto_0
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 98
    iget-object v0, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->navRoadSpeedLimitRemind:Landroid/widget/ImageView;

    invoke-static {p1}, Lcom/hozonauto/adas/IntelliUtils;->getTsrProhibitIcon(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_1

    .line 93
    :pswitch_2
    iget-object p1, p1, Lcom/hozonauto/adas/AlarmBean;->speed:Ljava/lang/String;

    invoke-static {p1}, Lcom/hozonauto/commonbase/res/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :legacy_road_speed_no_value

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setLegacyRoadSpeedLimit(I)V

    :legacy_road_speed_no_value

    invoke-virtual {p0, p1}, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->setRoadLimitSpeed(Ljava/lang/String;)V

    goto :goto_1

    .line 104
    :cond_2
    iget p1, p1, Lcom/hozonauto/adas/AlarmBean;->instructValue:I

    if-nez p1, :cond_3

    const/4 v2, 0x1

    :cond_3
    iput-boolean v2, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mIsCameraLimit:Z

    invoke-static {v2}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setLegacyCameraLimit(Z)V

    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x3eb
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public applySkin()V
    .locals 1

    .line 170
    invoke-super {p0}, Lskin/support/widget/SkinCompatLinearLayout;->applySkin()V

    .line 171
    iget-object v0, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->speedLimitRl:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 174
    :cond_0
    iget v0, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mOverLimit:I

    invoke-virtual {p0, v0}, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->showOverLimitView(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onNavAlarmEvent(Lcom/hozonauto/adas/AlarmBean;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 80
    :cond_0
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

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 81
    iget v0, p1, Lcom/hozonauto/adas/AlarmBean;->buttonType:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_1

    .line 82
    new-instance v0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView$RoadSpeedLimitShowRunnable;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView$RoadSpeedLimitShowRunnable;-><init>(Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;Lcom/hozonauto/adas/AlarmBean;)V

    invoke-static {v0}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;)V

    :cond_1
    return-void
.end method

.method public setRoadLimitSpeed(Ljava/lang/String;)V
    .locals 2

    .line 138
    iget-object v0, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    if-eqz v0, :cond_4

    invoke-static {p1}, Lcom/hozonauto/commonbase/res/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 141
    :cond_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_1

    .line 142
    iget-object p1, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->speedLimitRl:Landroid/widget/RelativeLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    goto :goto_1

    .line 144
    :cond_1
    iget-object v0, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->speedLimitRl:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    move v0, v1

    :goto_0
    if-nez v0, :cond_3

    .line 146
    iget-object v0, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->speedLimitRl:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 148
    :cond_3
    iget-object v0, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->navRoadSpeedLimit:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 150
    :goto_1
    invoke-direct {p0}, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->showHideRoadCamera()V

    :cond_4
    :goto_2
    return-void
.end method

.method public showOverLimitView(I)V
    .locals 1

    .line 117
    iput p1, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mOverLimit:I

    const-string v0, "NavRoadSpeedLimitView"

    if-lez p1, :cond_1

    const-string p1, "showOverLimitView--speedLimitPag.play()"

    .line 119
    invoke-static {v0, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 120
    iget-object p1, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->speedLimitPag:Lcom/hozonauto/adas/view/SkinCompatPagView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 121
    iget-object p1, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->speedLimitPag:Lcom/hozonauto/adas/view/SkinCompatPagView;

    invoke-virtual {p1}, Lorg/libpag/PAGImageView;->isPlaying()Z

    move-result p1

    if-nez p1, :cond_0

    .line 122
    iget-object p1, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->speedLimitPag:Lcom/hozonauto/adas/view/SkinCompatPagView;

    const-string v0, "adas_limit_speed_over_bmp.pag"

    invoke-virtual {p1, v0}, Lcom/hozonauto/adas/view/SkinCompatPagView;->showPag(Ljava/lang/String;)V

    .line 123
    iget-object p1, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->speedLimitPag:Lcom/hozonauto/adas/view/SkinCompatPagView;

    invoke-virtual {p1}, Lorg/libpag/PAGImageView;->play()V

    .line 125
    :cond_0
    iget-object p1, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->navRoadSpeedLimitBg:Landroid/widget/TextView;

    sget v0, Lcom/hozonauto/adas/R$drawable;->bg_transparent:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    goto :goto_0

    :cond_1
    const-string p1, "showOverLimitView--speedLimitPag.stop()"

    .line 127
    invoke-static {v0, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 128
    iget-object p1, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->speedLimitPag:Lcom/hozonauto/adas/view/SkinCompatPagView;

    invoke-virtual {p1}, Lorg/libpag/PAGImageView;->isPlaying()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 129
    iget-object p1, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->speedLimitPag:Lcom/hozonauto/adas/view/SkinCompatPagView;

    invoke-virtual {p1}, Lcom/hozonauto/adas/view/SkinCompatPagView;->stop()V

    .line 131
    :cond_2
    iget-object p1, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->speedLimitPag:Lcom/hozonauto/adas/view/SkinCompatPagView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 132
    iget-object p1, p0, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->mBinding:Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/NavRoadSpeedLimitBinding;->navRoadSpeedLimitBg:Landroid/widget/TextView;

    sget v0, Lcom/hozonauto/adas/R$drawable;->map_nnp_icon_speed_limit_xlarge:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 134
    :goto_0
    invoke-direct {p0}, Lcom/hozonauto/adas/view/NavRoadSpeedLimitView;->showHideRoadCamera()V

    return-void
.end method
