.class public Lcom/hozonauto/adas/view/TsrTrafficLightView;
.super Landroid/widget/LinearLayout;
.source "TsrTrafficLightView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/adas/view/TsrTrafficLightView$LightRunnable;
    }
.end annotation


# instance fields
.field private mBinding:Lcom/hozonauto/adas/databinding/MapLayoutTsrLightBinding;

.field private mColor:I

.field private mLeftSignal:I

.field private mLeftType:I

.field private mRightSignal:I

.field private mRightType:I

.field private mStraightSignal:I

.field private mStraightType:I

.field private mTsrLightShow:Z

.field private mTyp:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 43
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, -0x1

    .line 39
    iput v0, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mTyp:I

    const/4 v0, 0x0

    .line 44
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/adas/view/TsrTrafficLightView;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 48
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, -0x1

    .line 39
    iput v0, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mTyp:I

    .line 49
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/adas/view/TsrTrafficLightView;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 53
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, -0x1

    .line 39
    iput p3, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mTyp:I

    .line 54
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/adas/view/TsrTrafficLightView;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private initView(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 58
    sget p2, Lcom/hozonauto/adas/R$layout;->map_layout_tsr_light:I

    invoke-static {p1, p2, p0}, Landroid/widget/LinearLayout;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 59
    invoke-static {p1}, Lcom/hozonauto/adas/databinding/MapLayoutTsrLightBinding;->bind(Landroid/view/View;)Lcom/hozonauto/adas/databinding/MapLayoutTsrLightBinding;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mBinding:Lcom/hozonauto/adas/databinding/MapLayoutTsrLightBinding;

    .line 60
    sget p1, Lcom/hozonauto/adas/R$drawable;->adas_tsr_traffic_light_bg:I

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    const/4 p1, 0x0

    .line 61
    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-void
.end method

.method private updateLayoutParams()V
    .registers 5

    .line 150
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 151
    iget v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 152
    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->getInstance()Lcom/hozonauto/maplibs/navi/manager/CardShowManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->isSmallCard()Z

    move-result v2

    if-eqz v2, :cond_2f

    int-to-float v1, v1

    .line 153
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozonauto/adas/R$dimen;->px_21:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    cmpl-float v1, v1, v2

    if-eqz v1, :cond_4b

    .line 154
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/adas/R$dimen;->px_21:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    float-to-int v1, v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    goto :goto_4b

    .line 157
    :cond_2f
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->getInstance()Lcom/hozonauto/maplibs/navi/manager/CardShowManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->isTbtShow()Z

    move-result v3

    if-eqz v3, :cond_40

    sget v3, Lcom/hozonauto/adas/R$dimen;->px_98:I

    goto :goto_42

    :cond_40
    sget v3, Lcom/hozonauto/adas/R$dimen;->px_21:I

    :goto_42
    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    float-to-int v2, v2

    if-eq v1, v2, :cond_4b

    .line 159
    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    :cond_4b
    :goto_4b
    return-void
.end method

.method private updateShowHide()V
    .registers 4

    .line 130
    iget v0, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mLeftSignal:I

    const/4 v1, 0x0

    if-nez v0, :cond_10

    iget v0, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mStraightSignal:I

    if-nez v0, :cond_10

    iget v0, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mRightSignal:I

    if-eqz v0, :cond_e

    goto :goto_10

    :cond_e
    move v0, v1

    goto :goto_11

    :cond_10
    :goto_10
    const/4 v0, 0x1

    :goto_11
    iput-boolean v0, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mTsrLightShow:Z

    .line 132
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    const/16 v2, 0x8

    if-eqz v0, :cond_36

    .line 133
    iget-boolean v0, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mTsrLightShow:Z

    if-eqz v0, :cond_4e

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-ne v0, v2, :cond_4e

    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->getInstance()Lcom/hozonauto/maplibs/navi/manager/CardShowManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->isTrafficLightNeedShow()Z

    move-result v0

    if-eqz v0, :cond_4e

    .line 134
    invoke-direct {p0}, Lcom/hozonauto/adas/view/TsrTrafficLightView;->updateLayoutParams()V

    .line 135
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void

    .line 139
    :cond_36
    iget-boolean v0, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mTsrLightShow:Z

    if-eqz v0, :cond_4e

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-ne v0, v2, :cond_4e

    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->getInstance()Lcom/hozonauto/maplibs/navi/manager/CardShowManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->isTrafficLightNeedShow()Z

    move-result v0

    if-eqz v0, :cond_4e

    .line 140
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void

    .line 144
    :cond_4e
    iget-boolean v0, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mTsrLightShow:Z

    if-nez v0, :cond_5b

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_5b

    .line 145
    invoke-virtual {p0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_5b
    return-void
.end method

.method private updateTrafficLight()V
    .registers 5

    .line 109
    sget-object v0, Lcom/hozonauto/adas/IntelliUtils;->TRAFFIC_LIGHT_RES:[[I

    iget v1, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mTyp:I

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    aget-object v0, v0, v1

    iget v1, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mColor:I

    aget v0, v0, v1

    .line 110
    invoke-static {}, Lcom/hozonauto/commonbase/utils/ResUtil;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 111
    iget v1, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mTyp:I

    const/4 v3, 0x2

    if-ne v1, v3, :cond_28

    .line 113
    iget v3, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mColor:I

    iput v3, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mLeftSignal:I

    sub-int/2addr v1, v2

    .line 114
    iput v1, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mLeftType:I

    .line 115
    iget-object v1, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mBinding:Lcom/hozonauto/adas/databinding/MapLayoutTsrLightBinding;

    iget-object v1, v1, Lcom/hozonauto/adas/databinding/MapLayoutTsrLightBinding;->tsrLightLeft:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_47

    :cond_28
    if-ne v1, v2, :cond_39

    .line 118
    iget v3, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mColor:I

    iput v3, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mStraightSignal:I

    sub-int/2addr v1, v2

    .line 119
    iput v1, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mStraightType:I

    .line 120
    iget-object v1, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mBinding:Lcom/hozonauto/adas/databinding/MapLayoutTsrLightBinding;

    iget-object v1, v1, Lcom/hozonauto/adas/databinding/MapLayoutTsrLightBinding;->tsrLightStraight:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_47

    .line 123
    :cond_39
    iget v3, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mColor:I

    iput v3, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mRightSignal:I

    sub-int/2addr v1, v2

    .line 124
    iput v1, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mRightType:I

    .line 125
    iget-object v1, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mBinding:Lcom/hozonauto/adas/databinding/MapLayoutTsrLightBinding;

    iget-object v1, v1, Lcom/hozonauto/adas/databinding/MapLayoutTsrLightBinding;->tsrLightRight:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_47
    return-void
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

.method public isTsrLightShow()Z
    .registers 2

    .line 166
    iget-boolean v0, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mTsrLightShow:Z

    return v0
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 5

    .line 171
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 172
    invoke-static {}, Lcom/hozonauto/commonbase/utils/ResUtil;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozonauto/adas/R$drawable;->adas_tsr_traffic_light_bg:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 174
    iget-object p1, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mBinding:Lcom/hozonauto/adas/databinding/MapLayoutTsrLightBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/MapLayoutTsrLightBinding;->tsrLightLeft:Landroid/widget/ImageView;

    invoke-static {}, Lcom/hozonauto/commonbase/utils/ResUtil;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget-object v1, Lcom/hozonauto/adas/IntelliUtils;->TRAFFIC_LIGHT_RES:[[I

    iget v2, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mLeftType:I

    aget-object v1, v1, v2

    iget v2, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mLeftSignal:I

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 175
    iget-object p1, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mBinding:Lcom/hozonauto/adas/databinding/MapLayoutTsrLightBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/MapLayoutTsrLightBinding;->tsrLightStraight:Landroid/widget/ImageView;

    invoke-static {}, Lcom/hozonauto/commonbase/utils/ResUtil;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget-object v1, Lcom/hozonauto/adas/IntelliUtils;->TRAFFIC_LIGHT_RES:[[I

    iget v2, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mStraightType:I

    aget-object v1, v1, v2

    iget v2, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mStraightSignal:I

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 176
    iget-object p1, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mBinding:Lcom/hozonauto/adas/databinding/MapLayoutTsrLightBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/MapLayoutTsrLightBinding;->tsrLightRight:Landroid/widget/ImageView;

    invoke-static {}, Lcom/hozonauto/commonbase/utils/ResUtil;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget-object v1, Lcom/hozonauto/adas/IntelliUtils;->TRAFFIC_LIGHT_RES:[[I

    iget v2, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mRightType:I

    aget-object v1, v1, v2

    iget v2, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mRightSignal:I

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public onNavAlarmEvent(Lcom/hozonauto/adas/AlarmBean;)V
    .registers 3

    .line 65
    new-instance v0, Lcom/hozonauto/adas/view/TsrTrafficLightView$LightRunnable;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/adas/view/TsrTrafficLightView$LightRunnable;-><init>(Lcom/hozonauto/adas/view/TsrTrafficLightView;Lcom/hozonauto/adas/AlarmBean;)V

    invoke-static {v0}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setData(II)V
    .registers 5

    const/4 v0, 0x1

    if-lt p1, v0, :cond_16

    const/4 v0, 0x3

    if-gt p1, v0, :cond_16

    if-ltz p2, :cond_16

    if-le p2, v0, :cond_b

    goto :goto_16

    .line 102
    :cond_b
    iput p1, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mTyp:I

    .line 103
    iput p2, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mColor:I

    .line 104
    invoke-direct {p0}, Lcom/hozonauto/adas/view/TsrTrafficLightView;->updateTrafficLight()V

    .line 105
    invoke-direct {p0}, Lcom/hozonauto/adas/view/TsrTrafficLightView;->updateShowHide()V

    return-void

    .line 99
    :cond_16
    :goto_16
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setData error type = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "   color = "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "TsrTrafficLightView"

    invoke-static {p2, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
