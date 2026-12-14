.class public Lcom/hozonauto/adas/view/TsrTrafficLightView;
.super Lskin/support/widget/SkinCompatLinearLayout;
.source "TsrTrafficLightView.java"

.implements Lcom/hozonauto/multiwindow/fresh/IntersectionStrip$Display;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/adas/view/TsrTrafficLightView$LightRunnable;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "TsrTrafficLightView"


# instance fields
.field private mBinding:Lcom/hozonauto/adas/databinding/MapLayoutTsrLightBinding;

.field private mLeftSignal:I

.field private mRightSignal:I

.field private mStraightSignal:I

.field private mTsrLightShow:Z

.field private intersection:Lcom/hozonauto/multiwindow/fresh/IntersectionStrip;

.field private hasReturn:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 37
    invoke-direct {p0, p1}, Lskin/support/widget/SkinCompatLinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 38
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/adas/view/TsrTrafficLightView;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 42
    invoke-direct {p0, p1, p2}, Lskin/support/widget/SkinCompatLinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 43
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/adas/view/TsrTrafficLightView;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 47
    invoke-direct {p0, p1, p2, p3}, Lskin/support/widget/SkinCompatLinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 48
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/adas/view/TsrTrafficLightView;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private initView(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 52
    sget p2, Lcom/hozonauto/adas/R$layout;->map_layout_tsr_light:I

    invoke-static {p1, p2, p0}, Landroid/widget/LinearLayout;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 53
    invoke-static {p1}, Lcom/hozonauto/adas/databinding/MapLayoutTsrLightBinding;->bind(Landroid/view/View;)Lcom/hozonauto/adas/databinding/MapLayoutTsrLightBinding;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mBinding:Lcom/hozonauto/adas/databinding/MapLayoutTsrLightBinding;

    .line 54
    sget p1, Lcom/hozonauto/adas/R$drawable;->adas_tsr_traffic_light_bg:I

    invoke-virtual {p0, p1}, Lskin/support/widget/SkinCompatLinearLayout;->setBackgroundResource(I)V

    const/4 p1, 0x0

    .line 55
    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance p1, Lcom/hozonauto/multiwindow/fresh/IntersectionStrip;

    invoke-direct {p1, p0}, Lcom/hozonauto/multiwindow/fresh/IntersectionStrip;-><init>(Landroid/widget/LinearLayout;)V

    iput-object p1, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->intersection:Lcom/hozonauto/multiwindow/fresh/IntersectionStrip;

    return-void
.end method

.method private updateLayoutParams()V
    .locals 4

    .line 133
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 134
    iget v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 135
    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->getInstance()Lcom/hozonauto/maplibs/navi/manager/CardShowManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->isSmallCard()Z

    move-result v2

    if-eqz v2, :cond_0

    int-to-float v1, v1

    .line 136
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozonauto/adas/R$dimen;->px_21:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    cmpl-float v1, v1, v2

    if-eqz v1, :cond_2

    .line 137
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/adas/R$dimen;->px_21:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    float-to-int v1, v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    goto :goto_1

    .line 140
    :cond_0
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->getInstance()Lcom/hozonauto/maplibs/navi/manager/CardShowManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->isTbtShow()Z

    move-result v3

    if-eqz v3, :cond_1

    sget v3, Lcom/hozonauto/adas/R$dimen;->px_98:I

    goto :goto_0

    :cond_1
    sget v3, Lcom/hozonauto/adas/R$dimen;->px_21:I

    :goto_0
    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    float-to-int v2, v2

    if-eq v1, v2, :cond_2

    .line 142
    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    :cond_2
    :goto_1
    return-void
.end method

.method private updateShowHide()V
    .locals 3

    .line 113
    iget v0, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mLeftSignal:I

    const/4 v1, 0x0

    if-nez v0, :cond_1

    iget v0, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mStraightSignal:I

    if-nez v0, :cond_1

    iget v0, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mRightSignal:I

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    iget-boolean v2, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->hasReturn:Z

    or-int/2addr v0, v2

    iput-boolean v0, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mTsrLightShow:Z

    .line 115
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    const/16 v2, 0x8

    if-eqz v0, :cond_2

    .line 116
    iget-boolean v0, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mTsrLightShow:Z

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-ne v0, v2, :cond_3

    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->getInstance()Lcom/hozonauto/maplibs/navi/manager/CardShowManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->isTrafficLightNeedShow()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 117
    invoke-direct {p0}, Lcom/hozonauto/adas/view/TsrTrafficLightView;->updateLayoutParams()V

    .line 118
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void

    .line 122
    :cond_2
    iget-boolean v0, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mTsrLightShow:Z

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-ne v0, v2, :cond_3

    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->getInstance()Lcom/hozonauto/maplibs/navi/manager/CardShowManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->isTrafficLightNeedShow()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 123
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void

    .line 127
    :cond_3
    iget-boolean v0, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mTsrLightShow:Z

    if-nez v0, :cond_4

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_4

    .line 128
    invoke-virtual {p0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_4
    return-void
.end method


# virtual methods
.method public isTsrLightShow()Z
    .locals 1

    .line 149
    iget-boolean v0, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mTsrLightShow:Z

    return v0
.end method

.method public onNavAlarmEvent(Lcom/hozonauto/adas/AlarmBean;)V
    .locals 1

    .line 59
    new-instance v0, Lcom/hozonauto/adas/view/TsrTrafficLightView$LightRunnable;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/adas/view/TsrTrafficLightView$LightRunnable;-><init>(Lcom/hozonauto/adas/view/TsrTrafficLightView;Lcom/hozonauto/adas/AlarmBean;)V

    invoke-static {v0}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setData(II)V
    .locals 1

    iget-object v0, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->intersection:Lcom/hozonauto/multiwindow/fresh/IntersectionStrip;

    invoke-virtual {v0, p1, p2}, Lcom/hozonauto/multiwindow/fresh/IntersectionStrip;->alarm(II)V

    return-void
.end method

.method public showSignals(IIIZ)V
    .locals 1

    iput-boolean p4, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->hasReturn:Z

    const/4 v0, 0x2

    invoke-direct {p0, v0, p1}, Lcom/hozonauto/adas/view/TsrTrafficLightView;->renderSignal(II)V

    const/4 v0, 0x1

    invoke-direct {p0, v0, p2}, Lcom/hozonauto/adas/view/TsrTrafficLightView;->renderSignal(II)V

    const/4 v0, 0x3

    invoke-direct {p0, v0, p3}, Lcom/hozonauto/adas/view/TsrTrafficLightView;->renderSignal(II)V

    invoke-direct {p0}, Lcom/hozonauto/adas/view/TsrTrafficLightView;->updateShowHide()V

    return-void
.end method

.method private renderSignal(II)V
    .locals 3

    const/4 v0, 0x1

    if-lt p1, v0, :cond_3

    const/4 v1, 0x3

    if-gt p1, v1, :cond_3

    if-ltz p2, :cond_3

    if-le p2, v1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x2

    if-ne p1, v1, :cond_1

    .line 98
    iput p2, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mLeftSignal:I

    .line 99
    iget-object v1, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mBinding:Lcom/hozonauto/adas/databinding/MapLayoutTsrLightBinding;

    iget-object v1, v1, Lcom/hozonauto/adas/databinding/MapLayoutTsrLightBinding;->tsrLightLeft:Landroid/widget/ImageView;

    sget-object v2, Lcom/hozonauto/adas/IntelliUtils;->TRAFFIC_LIGHT_RES:[[I

    sub-int/2addr p1, v0

    aget-object p1, v2, p1

    aget p1, p1, p2

    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    :cond_1
    if-ne p1, v0, :cond_2

    .line 102
    iput p2, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mStraightSignal:I

    .line 103
    iget-object v1, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mBinding:Lcom/hozonauto/adas/databinding/MapLayoutTsrLightBinding;

    iget-object v1, v1, Lcom/hozonauto/adas/databinding/MapLayoutTsrLightBinding;->tsrLightStraight:Landroid/widget/ImageView;

    sget-object v2, Lcom/hozonauto/adas/IntelliUtils;->TRAFFIC_LIGHT_RES:[[I

    sub-int/2addr p1, v0

    aget-object p1, v2, p1

    aget p1, p1, p2

    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 106
    :cond_2
    iput p2, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mRightSignal:I

    .line 107
    iget-object v1, p0, Lcom/hozonauto/adas/view/TsrTrafficLightView;->mBinding:Lcom/hozonauto/adas/databinding/MapLayoutTsrLightBinding;

    iget-object v1, v1, Lcom/hozonauto/adas/databinding/MapLayoutTsrLightBinding;->tsrLightRight:Landroid/widget/ImageView;

    sget-object v2, Lcom/hozonauto/adas/IntelliUtils;->TRAFFIC_LIGHT_RES:[[I

    sub-int/2addr p1, v0

    aget-object p1, v2, p1

    aget p1, p1, p2

    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 109
    :goto_0
    return-void

    .line 93
    :cond_3
    :goto_1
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
