.class public Lcom/hozonauto/adas/view/AdasDialogView;
.super Landroidx/constraintlayout/widget/ConstraintLayout;
.source "AdasDialogView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/adas/view/AdasDialogView$INegativeClickListener;,
        Lcom/hozonauto/adas/view/AdasDialogView$IPositiveClickListener;,
        Lcom/hozonauto/adas/view/AdasDialogView$IDialogListener;
    }
.end annotation


# instance fields
.field private layout:Landroid/view/View;

.field private mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

.field private mBtnNegative:Landroid/widget/TextView;

.field private mContent:Landroid/widget/TextView;

.field private mCounter:I

.field private mDialog:Landroidx/constraintlayout/widget/ConstraintLayout;

.field private mHandler:Lcom/hozonauto/commonbase/utils/WeakHandler;

.field private mListener:Lcom/hozonauto/adas/view/AdasDialogView$IDialogListener;

.field private mNegativeClickListener:Lcom/hozonauto/adas/view/AdasDialogView$INegativeClickListener;

.field private mPositiveBtn:Landroid/widget/TextView;

.field private mPositiveClickListener:Lcom/hozonauto/adas/view/AdasDialogView$IPositiveClickListener;

.field private mSingleBtn:Landroid/widget/TextView;

.field private mTitle:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 73
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/adas/view/AdasDialogView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 77
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/adas/view/AdasDialogView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 81
    invoke-direct {p0, p1, p2, p3}, Landroidx/constraintlayout/widget/ConstraintLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x5

    .line 44
    iput p2, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mCounter:I

    .line 53
    new-instance p2, Lcom/hozonauto/adas/view/AdasDialogView$1;

    invoke-direct {p2, p0}, Lcom/hozonauto/adas/view/AdasDialogView$1;-><init>(Lcom/hozonauto/adas/view/AdasDialogView;)V

    iput-object p2, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mHandler:Lcom/hozonauto/commonbase/utils/WeakHandler;

    .line 82
    invoke-virtual {p0, p1}, Lcom/hozonauto/adas/view/AdasDialogView;->initView(Landroid/content/Context;)V

    .line 83
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasDialogView;->setRootTouchListener()V

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/adas/view/AdasDialogView;)I
    .registers 1

    .line 41
    iget p0, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mCounter:I

    return p0
.end method

.method static synthetic access$010(Lcom/hozonauto/adas/view/AdasDialogView;)I
    .registers 3

    .line 41
    iget v0, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mCounter:I

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mCounter:I

    return v0
.end method

.method static synthetic access$100(Lcom/hozonauto/adas/view/AdasDialogView;)Landroid/widget/TextView;
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mSingleBtn:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$200(Lcom/hozonauto/adas/view/AdasDialogView;)Lcom/hozonauto/commonbase/utils/WeakHandler;
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mHandler:Lcom/hozonauto/commonbase/utils/WeakHandler;

    return-object p0
.end method

.method static synthetic access$300(Lcom/hozonauto/adas/view/AdasDialogView;)Landroidx/constraintlayout/widget/ConstraintLayout;
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mDialog:Landroidx/constraintlayout/widget/ConstraintLayout;

    return-object p0
.end method

.method static synthetic access$400(Lcom/hozonauto/adas/view/AdasDialogView;)Landroid/widget/TextView;
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mBtnNegative:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$500(Lcom/hozonauto/adas/view/AdasDialogView;)V
    .registers 1

    .line 41
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasDialogView;->onClickOutRegion()V

    return-void
.end method

.method private initDialogView()V
    .registers 4

    .line 167
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasDialogView;->isNnpSelfCalibrationFail()Z

    move-result v0

    if-eqz v0, :cond_25

    .line 168
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mPositiveBtn:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/adas/R$string;->adas_calibration_again:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 169
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mBtnNegative:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/adas/R$string;->adas_calibration_retry_later:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3d

    .line 170
    :cond_25
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasDialogView;->isNnpSelfCalibrationOtherFail()Z

    move-result v0

    if-eqz v0, :cond_3d

    .line 171
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mPositiveBtn:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 172
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mBtnNegative:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 173
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mSingleBtn:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_3d
    :goto_3d
    return-void
.end method

.method private isNnpSelfCalibrationFail()Z
    .registers 4

    .line 294
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_d

    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp41()Z

    move-result v0

    if-eqz v0, :cond_1a

    :cond_d
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    iget v0, v0, Lcom/hozonauto/adas/AlarmBean;->id:I

    const/16 v2, 0xaa

    if-lt v0, v2, :cond_1a

    const/16 v2, 0xb5

    if-gt v0, v2, :cond_1a

    return v1

    .line 296
    :cond_1a
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp36()Z

    move-result v0

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    iget v0, v0, Lcom/hozonauto/adas/AlarmBean;->id:I

    const/16 v2, 0x122

    if-lt v0, v2, :cond_2d

    const/16 v2, 0x12d

    if-gt v0, v2, :cond_2d

    return v1

    :cond_2d
    const/4 v0, 0x0

    return v0
.end method

.method private isNnpSelfCalibrationOtherFail()Z
    .registers 3

    .line 309
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40()Z

    move-result v0

    if-nez v0, :cond_c

    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp41()Z

    move-result v0

    if-eqz v0, :cond_14

    :cond_c
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    iget v0, v0, Lcom/hozonauto/adas/AlarmBean;->id:I

    const/16 v1, 0xb6

    if-eq v0, v1, :cond_25

    :cond_14
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp36()Z

    move-result v0

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    iget v0, v0, Lcom/hozonauto/adas/AlarmBean;->id:I

    const/16 v1, 0x12e

    if-ne v0, v1, :cond_23

    goto :goto_25

    :cond_23
    const/4 v0, 0x0

    return v0

    :cond_25
    :goto_25
    const/4 v0, 0x1

    return v0
.end method

.method private onClickOutRegion()V
    .registers 2

    .line 237
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mDialog:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getVisibility()I

    move-result v0

    if-nez v0, :cond_f

    .line 238
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mBtnNegative:Landroid/widget/TextView;

    if-eqz v0, :cond_f

    .line 239
    invoke-virtual {v0}, Landroid/widget/TextView;->performClick()Z

    :cond_f
    return-void
.end method

.method private setRootTouchListener()V
    .registers 3

    .line 205
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasDialogView;->layout:Landroid/view/View;

    if-eqz v0, :cond_c

    .line 206
    new-instance v1, Lcom/hozonauto/adas/view/AdasDialogView$2;

    invoke-direct {v1, p0}, Lcom/hozonauto/adas/view/AdasDialogView$2;-><init>(Lcom/hozonauto/adas/view/AdasDialogView;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    :cond_c
    return-void
.end method


# virtual methods
.method public dismissDialog()V
    .registers 2

    .line 140
    invoke-virtual {p0}, Lcom/hozonauto/adas/view/AdasDialogView;->removeMessages()V

    const/4 v0, 0x5

    .line 141
    iput v0, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mCounter:I

    return-void
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
    .registers 2

    .line 41
    invoke-super {p0}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    return-object v0
.end method

.method public initView(Landroid/content/Context;)V
    .registers 3

    const-string v0, "layout_inflater"

    .line 87
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    .line 88
    sget v0, Lcom/hozonauto/adas/R$layout;->adas_common_dialog:I

    invoke-virtual {p1, v0, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasDialogView;->layout:Landroid/view/View;

    .line 89
    sget v0, Lcom/hozonauto/adas/R$id;->adas_dialog:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/constraintlayout/widget/ConstraintLayout;

    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mDialog:Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 90
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasDialogView;->layout:Landroid/view/View;

    sget v0, Lcom/hozonauto/adas/R$id;->title:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mTitle:Landroid/widget/TextView;

    .line 91
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasDialogView;->layout:Landroid/view/View;

    sget v0, Lcom/hozonauto/adas/R$id;->content:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mContent:Landroid/widget/TextView;

    .line 92
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasDialogView;->layout:Landroid/view/View;

    sget v0, Lcom/hozonauto/adas/R$id;->positive:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mPositiveBtn:Landroid/widget/TextView;

    .line 93
    new-instance v0, Lcom/hozonauto/adas/view/-$$Lambda$AdasDialogView$AW6D179QXobKnR7Cz2TcaO2fv2s;

    invoke-direct {v0, p0}, Lcom/hozonauto/adas/view/-$$Lambda$AdasDialogView$AW6D179QXobKnR7Cz2TcaO2fv2s;-><init>(Lcom/hozonauto/adas/view/AdasDialogView;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 108
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasDialogView;->layout:Landroid/view/View;

    sget v0, Lcom/hozonauto/adas/R$id;->single_btn:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mSingleBtn:Landroid/widget/TextView;

    .line 109
    new-instance v0, Lcom/hozonauto/adas/view/-$$Lambda$AdasDialogView$ri3_JQm54CF7YAV-K6QfmU8tAq8;

    invoke-direct {v0, p0}, Lcom/hozonauto/adas/view/-$$Lambda$AdasDialogView$ri3_JQm54CF7YAV-K6QfmU8tAq8;-><init>(Lcom/hozonauto/adas/view/AdasDialogView;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 114
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasDialogView;->layout:Landroid/view/View;

    sget v0, Lcom/hozonauto/adas/R$id;->negative:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mBtnNegative:Landroid/widget/TextView;

    .line 115
    new-instance v0, Lcom/hozonauto/adas/view/-$$Lambda$AdasDialogView$zCfkOdwKBtc-tZrHhyt3POl5IMw;

    invoke-direct {v0, p0}, Lcom/hozonauto/adas/view/-$$Lambda$AdasDialogView$zCfkOdwKBtc-tZrHhyt3POl5IMw;-><init>(Lcom/hozonauto/adas/view/AdasDialogView;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public synthetic lambda$initView$0$AdasDialogView(Landroid/view/View;)V
    .registers 5

    .line 94
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasDialogView;->isNnpSelfCalibrationFail()Z

    move-result p1

    if-eqz p1, :cond_1f

    .line 95
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getCarPropertyManager()Landroid/car/hardware/property/CarPropertyManager;

    move-result-object p1

    if-eqz p1, :cond_1f

    const-string v0, "AdasSysFaultView"

    const-string v1, "setIntProperty:HzVehiclePropertyIds.HZ_SELF_CALIBRATION_TRIGGER=1"

    .line 97
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const v0, 0x21400c7a

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 98
    invoke-virtual {p1, v0, v1, v2}, Landroid/car/hardware/property/CarPropertyManager;->setIntProperty(III)V

    .line 101
    :cond_1f
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mPositiveClickListener:Lcom/hozonauto/adas/view/AdasDialogView$IPositiveClickListener;

    if-eqz p1, :cond_26

    .line 102
    invoke-interface {p1}, Lcom/hozonauto/adas/view/AdasDialogView$IPositiveClickListener;->onClick()V

    .line 104
    :cond_26
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mListener:Lcom/hozonauto/adas/view/AdasDialogView$IDialogListener;

    if-eqz p1, :cond_2d

    .line 105
    invoke-interface {p1}, Lcom/hozonauto/adas/view/AdasDialogView$IDialogListener;->onDismiss()V

    :cond_2d
    return-void
.end method

.method public synthetic lambda$initView$1$AdasDialogView(Landroid/view/View;)V
    .registers 2

    .line 110
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mListener:Lcom/hozonauto/adas/view/AdasDialogView$IDialogListener;

    if-eqz p1, :cond_7

    .line 111
    invoke-interface {p1}, Lcom/hozonauto/adas/view/AdasDialogView$IDialogListener;->onDismiss()V

    :cond_7
    return-void
.end method

.method public synthetic lambda$initView$2$AdasDialogView(Landroid/view/View;)V
    .registers 2

    .line 116
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mNegativeClickListener:Lcom/hozonauto/adas/view/AdasDialogView$INegativeClickListener;

    if-eqz p1, :cond_7

    .line 117
    invoke-interface {p1}, Lcom/hozonauto/adas/view/AdasDialogView$INegativeClickListener;->onClick()V

    .line 119
    :cond_7
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mListener:Lcom/hozonauto/adas/view/AdasDialogView$IDialogListener;

    if-eqz p1, :cond_e

    .line 120
    invoke-interface {p1}, Lcom/hozonauto/adas/view/AdasDialogView$IDialogListener;->onDismiss()V

    :cond_e
    return-void
.end method

.method public removeMessages()V
    .registers 3

    .line 127
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mHandler:Lcom/hozonauto/commonbase/utils/WeakHandler;

    if-eqz v0, :cond_8

    const/4 v1, 0x0

    .line 128
    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/utils/WeakHandler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    :cond_8
    return-void
.end method

.method public setContent(Ljava/lang/String;)V
    .registers 3

    .line 252
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mContent:Landroid/widget/TextView;

    if-eqz v0, :cond_7

    .line 253
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_7
    return-void
.end method

.method public setData(Lcom/hozonauto/adas/AlarmBean;)V
    .registers 6

    .line 150
    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    .line 151
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mTitle:Landroid/widget/TextView;

    const-string v1, "string"

    if-eqz v0, :cond_2d

    .line 152
    iget-object p1, p1, Lcom/hozonauto/adas/AlarmBean;->title:Ljava/lang/String;

    invoke-static {p1}, Lcom/hozonauto/commonbase/res/utils/StringUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2d

    .line 153
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mTitle:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v2, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    iget-object v2, v2, Lcom/hozonauto/adas/AlarmBean;->title:Ljava/lang/String;

    .line 154
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 153
    invoke-virtual {v0, v2, v1, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 157
    :cond_2d
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mContent:Landroid/widget/TextView;

    if-eqz p1, :cond_58

    .line 158
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    iget-object p1, p1, Lcom/hozonauto/adas/AlarmBean;->text:Ljava/lang/String;

    invoke-static {p1}, Lcom/hozonauto/commonbase/res/utils/StringUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_58

    .line 159
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mContent:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v2, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    iget-object v2, v2, Lcom/hozonauto/adas/AlarmBean;->text:Ljava/lang/String;

    .line 160
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 159
    invoke-virtual {v0, v2, v1, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 163
    :cond_58
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasDialogView;->initDialogView()V

    return-void
.end method

.method public setNegativeClickListener(Lcom/hozonauto/adas/view/AdasDialogView$INegativeClickListener;)V
    .registers 2

    .line 198
    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mNegativeClickListener:Lcom/hozonauto/adas/view/AdasDialogView$INegativeClickListener;

    return-void
.end method

.method public setNegativeText(Ljava/lang/String;)V
    .registers 3

    .line 264
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mBtnNegative:Landroid/widget/TextView;

    if-eqz v0, :cond_7

    .line 265
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_7
    return-void
.end method

.method public setOnDialogListener(Lcom/hozonauto/adas/view/AdasDialogView$IDialogListener;)V
    .registers 2

    .line 182
    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mListener:Lcom/hozonauto/adas/view/AdasDialogView$IDialogListener;

    return-void
.end method

.method public setPositiveClickListener(Lcom/hozonauto/adas/view/AdasDialogView$IPositiveClickListener;)V
    .registers 2

    .line 190
    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mPositiveClickListener:Lcom/hozonauto/adas/view/AdasDialogView$IPositiveClickListener;

    return-void
.end method

.method public setPositiveText(Ljava/lang/String;)V
    .registers 3

    .line 258
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mPositiveBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_7

    .line 259
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_7
    return-void
.end method

.method public setSingleText(Ljava/lang/String;)V
    .registers 3

    .line 270
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mSingleBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_7

    .line 271
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_7
    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .registers 3

    .line 246
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasDialogView;->mTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_7

    .line 247
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_7
    return-void
.end method
