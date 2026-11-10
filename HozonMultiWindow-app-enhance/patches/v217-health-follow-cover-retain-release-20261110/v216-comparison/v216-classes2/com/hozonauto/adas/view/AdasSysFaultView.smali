.class public Lcom/hozonauto/adas/view/AdasSysFaultView;
.super Landroidx/constraintlayout/widget/ConstraintLayout;
.source "AdasSysFaultView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/adas/view/AdasSysFaultView$IDialogListener;
    }
.end annotation


# instance fields
.field private handler:Lcom/hozonauto/commonbase/utils/WeakHandler;

.field private layout:Landroid/view/View;

.field private mAdasFaultList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/hozonauto/adas/adasfault/AdasSysFaultInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mAdasSystemFaultCon:Landroidx/constraintlayout/widget/ConstraintLayout;

.field private mBtnNegative:Landroid/widget/TextView;

.field private mCarBg:Landroid/widget/ImageView;

.field private mContext:Landroid/content/Context;

.field private mCounter:I

.field private mFaultDetailsDialogCar:Landroidx/constraintlayout/widget/ConstraintLayout;

.field private mFaultDialog:Landroidx/constraintlayout/widget/ConstraintLayout;

.field private mHelper:Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;

.field private mListener:Lcom/hozonauto/adas/view/AdasSysFaultView$IDialogListener;

.field private mOneLevelContent:Landroid/widget/TextView;

.field private mOneLevelTitle:Landroid/widget/TextView;

.field private mPositive:Landroid/widget/TextView;

.field private mSensorFaultContainer:Landroid/widget/RelativeLayout;

.field private mSensorFaultList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/hozonauto/adas/adasfault/AdasSysFaultInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mSingleBtn:Landroid/widget/TextView;

.field private mTvFaultContent:Landroid/widget/TextView;

.field private mTvFaultDetailsSubTitle:Landroid/widget/TextView;

.field private mTvFaultDetailsTitle:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 88
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/adas/view/AdasSysFaultView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 89
    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mContext:Landroid/content/Context;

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

    .line 93
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/adas/view/AdasSysFaultView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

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

    .line 97
    invoke-direct {p0, p1, p2, p3}, Landroidx/constraintlayout/widget/ConstraintLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x5

    .line 52
    iput p2, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mCounter:I

    .line 60
    new-instance p2, Lcom/hozonauto/adas/view/AdasSysFaultView$1;

    invoke-direct {p2, p0}, Lcom/hozonauto/adas/view/AdasSysFaultView$1;-><init>(Lcom/hozonauto/adas/view/AdasSysFaultView;)V

    iput-object p2, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->handler:Lcom/hozonauto/commonbase/utils/WeakHandler;

    .line 98
    invoke-virtual {p0, p1}, Lcom/hozonauto/adas/view/AdasSysFaultView;->initView(Landroid/content/Context;)V

    .line 99
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasSysFaultView;->setRootTouchListener()V

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/adas/view/AdasSysFaultView;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mCounter:I

    return p0
.end method

.method static synthetic access$010(Lcom/hozonauto/adas/view/AdasSysFaultView;)I
    .registers 3

    .line 49
    iget v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mCounter:I

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mCounter:I

    return v0
.end method

.method static synthetic access$100(Lcom/hozonauto/adas/view/AdasSysFaultView;)Landroid/widget/TextView;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mBtnNegative:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$200(Lcom/hozonauto/adas/view/AdasSysFaultView;)Lcom/hozonauto/commonbase/utils/WeakHandler;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->handler:Lcom/hozonauto/commonbase/utils/WeakHandler;

    return-object p0
.end method

.method static synthetic access$300(Lcom/hozonauto/adas/view/AdasSysFaultView;)Landroidx/constraintlayout/widget/ConstraintLayout;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mFaultDialog:Landroidx/constraintlayout/widget/ConstraintLayout;

    return-object p0
.end method

.method static synthetic access$400(Lcom/hozonauto/adas/view/AdasSysFaultView;)Landroidx/constraintlayout/widget/ConstraintLayout;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mFaultDetailsDialogCar:Landroidx/constraintlayout/widget/ConstraintLayout;

    return-object p0
.end method

.method static synthetic access$500(Lcom/hozonauto/adas/view/AdasSysFaultView;)Landroid/widget/TextView;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mSingleBtn:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$600(Lcom/hozonauto/adas/view/AdasSysFaultView;)V
    .registers 1

    .line 49
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasSysFaultView;->onClickOutRegion()V

    return-void
.end method

.method private addSensorItemView()V
    .registers 7

    .line 222
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mSensorFaultList:Ljava/util/ArrayList;

    if-eqz v0, :cond_26

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_26

    .line 223
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mSensorFaultList = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mSensorFaultList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AdasSysFaultView"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 225
    :cond_26
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mSensorFaultList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2c
    :goto_2c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_69

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/adas/adasfault/AdasSysFaultInfo;

    .line 226
    invoke-virtual {v1}, Lcom/hozonauto/adas/adasfault/AdasSysFaultInfo;->getValue()I

    move-result v2

    .line 227
    new-instance v3, Lcom/hozonauto/adas/adasfault/AdasSensorItemView;

    iget-object v4, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mContext:Landroid/content/Context;

    invoke-direct {v3, v4}, Lcom/hozonauto/adas/adasfault/AdasSensorItemView;-><init>(Landroid/content/Context;)V

    .line 228
    invoke-virtual {v3, v2}, Lcom/hozonauto/adas/adasfault/AdasSensorItemView;->createView(I)V

    .line 229
    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v2, v4, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 231
    invoke-virtual {v1}, Lcom/hozonauto/adas/adasfault/AdasSysFaultInfo;->getPosition()[I

    move-result-object v4

    const/4 v5, 0x0

    aget v4, v4, v5

    iput v4, v2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 232
    invoke-virtual {v1}, Lcom/hozonauto/adas/adasfault/AdasSysFaultInfo;->getPosition()[I

    move-result-object v1

    const/4 v4, 0x1

    aget v1, v1, v4

    iput v1, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 233
    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 234
    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mSensorFaultContainer:Landroid/widget/RelativeLayout;

    if-eqz v1, :cond_2c

    .line 235
    invoke-virtual {v1, v3}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    goto :goto_2c

    :cond_69
    return-void
.end method

.method private initCarLogo()V
    .registers 3

    .line 150
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40()Z

    move-result v0

    if-nez v0, :cond_2d

    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp41()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_2d

    .line 152
    :cond_d
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp36()Z

    move-result v0

    if-eqz v0, :cond_34

    .line 153
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mCarBg:Landroid/widget/ImageView;

    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isGTR()Z

    move-result v1

    if-eqz v1, :cond_1e

    sget v1, Lcom/hozonauto/adas/R$drawable;->adas_fault_36car_r:I

    goto :goto_29

    :cond_1e
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isHasEyebrows()Z

    move-result v1

    if-eqz v1, :cond_27

    sget v1, Lcom/hozonauto/adas/R$drawable;->adas_fault_36car:I

    goto :goto_29

    :cond_27
    sget v1, Lcom/hozonauto/adas/R$drawable;->adas_fault_36car_noeyes:I

    :goto_29
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_34

    .line 151
    :cond_2d
    :goto_2d
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mCarBg:Landroid/widget/ImageView;

    sget v1, Lcom/hozonauto/adas/R$drawable;->adas_fault_40car:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_34
    :goto_34
    return-void
.end method

.method private initDetailsContent()V
    .registers 4

    .line 241
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isFlcE2EEnable()Z

    move-result v0

    if-eqz v0, :cond_46

    .line 242
    invoke-static {}, Lcom/hozonauto/adas/adasfault/AdasSysFaultUtils;->isFLCMsgStatusInvalid()Z

    move-result v0

    if-nez v0, :cond_12

    invoke-static {}, Lcom/hozonauto/adas/adasfault/AdasSysFaultUtils;->isE2EStatusInvalid()Z

    move-result v0

    if-eqz v0, :cond_46

    .line 244
    :cond_12
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mTvFaultDetailsTitle:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/adas/R$string;->communication_loss:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 245
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mTvFaultDetailsSubTitle:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/adas/R$string;->adas_fault_two_level_contact:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 246
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mTvFaultContent:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/adas/R$string;->adas_fault_polit_useless:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 250
    :cond_46
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mHelper:Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->exitsPASensorFault()Z

    move-result v0

    if-nez v0, :cond_5e

    .line 253
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mHelper:Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->isOverTemperature()Z

    move-result v0

    if-eqz v0, :cond_5a

    .line 254
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasSysFaultView;->overTempPASensorNormal()V

    goto :goto_7e

    .line 256
    :cond_5a
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasSysFaultView;->sensorFaultPASensorNormal()V

    goto :goto_7e

    .line 261
    :cond_5e
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mHelper:Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->isOverTemperature()Z

    move-result v0

    if-eqz v0, :cond_6a

    .line 262
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasSysFaultView;->overTempPASensorFault()V

    goto :goto_6d

    .line 264
    :cond_6a
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasSysFaultView;->sensorFaultPASensorFault()V

    .line 266
    :goto_6d
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mTvFaultDetailsSubTitle:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/adas/R$string;->adas_fault_two_level_contact:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 269
    :goto_7e
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mHelper:Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->isOverTemperature()Z

    move-result v0

    if-nez v0, :cond_a4

    .line 270
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mAdasFaultList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_9c

    .line 271
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mHelper:Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mAdasFaultList:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->getDialogContent(Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object v0

    .line 272
    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mTvFaultContent:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_b5

    .line 274
    :cond_9c
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mTvFaultContent:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_b5

    .line 277
    :cond_a4
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mTvFaultContent:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/adas/R$string;->adas_fault_polit_useless:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_b5
    return-void
.end method

.method private initDetailsDialog()V
    .registers 2

    .line 195
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mHelper:Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->resetType()V

    .line 196
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasSysFaultView;->initDetailsLayout()V

    .line 197
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasSysFaultView;->initDetailsContent()V

    return-void
.end method

.method private initDetailsLayout()V
    .registers 5

    .line 201
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isFlcE2EEnable()Z

    move-result v0

    const/16 v1, 0x8

    if-eqz v0, :cond_1a

    .line 203
    invoke-static {}, Lcom/hozonauto/adas/adasfault/AdasSysFaultUtils;->isFLCMsgStatusInvalid()Z

    move-result v0

    if-nez v0, :cond_14

    invoke-static {}, Lcom/hozonauto/adas/adasfault/AdasSysFaultUtils;->isE2EStatusInvalid()Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 204
    :cond_14
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mCarBg:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void

    .line 209
    :cond_1a
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mHelper:Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->fetchSensorFaultList()Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mSensorFaultList:Ljava/util/ArrayList;

    .line 210
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mHelper:Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->fetchAdasFaultList()Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mAdasFaultList:Ljava/util/ArrayList;

    .line 211
    iget-object v2, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mHelper:Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;

    iget-object v3, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mSensorFaultList:Ljava/util/ArrayList;

    invoke-virtual {v2, v3, v0}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->getDialogType(Ljava/util/List;Ljava/util/List;)I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_3f

    .line 214
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mCarBg:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 215
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasSysFaultView;->addSensorItemView()V

    goto :goto_44

    .line 217
    :cond_3f
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mCarBg:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_44
    return-void
.end method

.method private onClickOutRegion()V
    .registers 2

    .line 434
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mFaultDialog:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getVisibility()I

    move-result v0

    if-nez v0, :cond_10

    .line 435
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mBtnNegative:Landroid/widget/TextView;

    if-eqz v0, :cond_1f

    .line 436
    invoke-virtual {v0}, Landroid/widget/TextView;->performClick()Z

    goto :goto_1f

    .line 438
    :cond_10
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mFaultDetailsDialogCar:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1f

    .line 439
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mSingleBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_1f

    .line 440
    invoke-virtual {v0}, Landroid/widget/TextView;->performClick()Z

    :cond_1f
    :goto_1f
    return-void
.end method

.method private overTempPASensorFault()V
    .registers 4

    .line 309
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mHelper:Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->isSensorFault()Z

    move-result v0

    if-nez v0, :cond_22

    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mHelper:Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->isSensorBlocked()Z

    move-result v0

    if-nez v0, :cond_22

    .line 311
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mTvFaultDetailsTitle:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/adas/R$string;->adas_wave_hot_limit:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_87

    .line 312
    :cond_22
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mHelper:Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->isSensorBlocked()Z

    move-result v0

    if-eqz v0, :cond_44

    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mHelper:Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->isSensorFault()Z

    move-result v0

    if-nez v0, :cond_44

    .line 314
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mTvFaultDetailsTitle:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/adas/R$string;->adas_wave_block_hot_limit:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_87

    .line 315
    :cond_44
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mHelper:Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->isSensorBlocked()Z

    move-result v0

    if-nez v0, :cond_66

    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mHelper:Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->isSensorFault()Z

    move-result v0

    if-eqz v0, :cond_66

    .line 317
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mTvFaultDetailsTitle:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/adas/R$string;->adas_wave_fault_hot_limit:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_87

    .line 318
    :cond_66
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mHelper:Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->isSensorBlocked()Z

    move-result v0

    if-eqz v0, :cond_87

    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mHelper:Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->isSensorFault()Z

    move-result v0

    if-eqz v0, :cond_87

    .line 320
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mTvFaultDetailsTitle:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/adas/R$string;->adas_wave_fault_block_hot_limit:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_87
    :goto_87
    return-void
.end method

.method private overTempPASensorNormal()V
    .registers 4

    .line 325
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mHelper:Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->isSensorBlocked()Z

    move-result v0

    if-nez v0, :cond_33

    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mHelper:Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->isSensorFault()Z

    move-result v0

    if-nez v0, :cond_33

    .line 327
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mTvFaultDetailsTitle:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/adas/R$string;->adas_fault_front_hot:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 328
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mTvFaultDetailsSubTitle:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/adas/R$string;->adas_hot_sub_tip:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_88

    .line 329
    :cond_33
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mHelper:Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->isSensorBlocked()Z

    move-result v0

    if-eqz v0, :cond_66

    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mHelper:Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->isSensorFault()Z

    move-result v0

    if-nez v0, :cond_66

    .line 331
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mTvFaultDetailsTitle:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/adas/R$string;->adas_block_hot_limit:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 332
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mTvFaultDetailsSubTitle:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/adas/R$string;->adas_fault_two_level_contact:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_88

    .line 335
    :cond_66
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mTvFaultDetailsTitle:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/adas/R$string;->adas_fault_block_fault_hot_limit:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 336
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mTvFaultDetailsSubTitle:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/adas/R$string;->adas_fault_two_level_contact:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_88
    return-void
.end method

.method private sensorFaultPASensorFault()V
    .registers 4

    .line 282
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mHelper:Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->isSensorBlocked()Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mHelper:Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->isSensorFault()Z

    move-result v0

    if-nez v0, :cond_23

    .line 283
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mTvFaultDetailsTitle:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/adas/R$string;->adas_fault_ul_sensor_limit:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_9a

    .line 284
    :cond_23
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mHelper:Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->isSensorBlocked()Z

    move-result v0

    if-eqz v0, :cond_45

    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mHelper:Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->isSensorFault()Z

    move-result v0

    if-nez v0, :cond_45

    .line 285
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mTvFaultDetailsTitle:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/adas/R$string;->adas_fault_sensor_block_ul_limit:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_9a

    .line 286
    :cond_45
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mHelper:Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->isSensorBlocked()Z

    move-result v0

    if-nez v0, :cond_67

    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mHelper:Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->isSensorFault()Z

    move-result v0

    if-eqz v0, :cond_67

    .line 287
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mTvFaultDetailsTitle:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/adas/R$string;->adas_fault_sensor_fault_ul_limit:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_9a

    .line 288
    :cond_67
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mHelper:Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->isSensorBlocked()Z

    move-result v0

    if-eqz v0, :cond_89

    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mHelper:Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->isSensorFault()Z

    move-result v0

    if-eqz v0, :cond_89

    .line 289
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mTvFaultDetailsTitle:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/adas/R$string;->adas_fault_sensor_block_fault_ul_limit:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_9a

    .line 291
    :cond_89
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mTvFaultDetailsTitle:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/adas/R$string;->adas_fault_two_level_sys_title:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_9a
    return-void
.end method

.method private sensorFaultPASensorNormal()V
    .registers 4

    .line 296
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mHelper:Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->isSensorFault()Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 297
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mTvFaultDetailsTitle:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/adas/R$string;->adas_fault_two_level_sys_title:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 298
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mTvFaultDetailsSubTitle:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/adas/R$string;->adas_fault_two_level_contact:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_80

    .line 299
    :cond_2b
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mHelper:Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->isSensorBlocked()Z

    move-result v0

    if-eqz v0, :cond_5e

    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mHelper:Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;->isSensorFault()Z

    move-result v0

    if-nez v0, :cond_5e

    .line 300
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mTvFaultDetailsTitle:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/adas/R$string;->adas_fault_two_level_sensor_title:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 301
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mTvFaultDetailsSubTitle:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/adas/R$string;->adas_fault_two_level_handle:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_80

    .line 303
    :cond_5e
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mTvFaultDetailsTitle:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/adas/R$string;->adas_fault_two_level_sys_title:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 304
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mTvFaultDetailsSubTitle:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/adas/R$string;->adas_fault_two_level_contact:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_80
    return-void
.end method

.method private setRootTouchListener()V
    .registers 3

    .line 393
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->layout:Landroid/view/View;

    if-eqz v0, :cond_c

    .line 394
    new-instance v1, Lcom/hozonauto/adas/view/AdasSysFaultView$2;

    invoke-direct {v1, p0}, Lcom/hozonauto/adas/view/AdasSysFaultView$2;-><init>(Lcom/hozonauto/adas/view/AdasSysFaultView;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    :cond_c
    return-void
.end method


# virtual methods
.method public dismissDialog()V
    .registers 2

    .line 370
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mSensorFaultContainer:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_7

    .line 371
    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->removeAllViews()V

    .line 373
    :cond_7
    invoke-virtual {p0}, Lcom/hozonauto/adas/view/AdasSysFaultView;->removeMessages()V

    const/4 v0, 0x5

    .line 374
    iput v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mCounter:I

    return-void
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
    .registers 2

    .line 49
    invoke-super {p0}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    return-object v0
.end method

.method public initView(Landroid/content/Context;)V
    .registers 3

    const-string v0, "layout_inflater"

    .line 103
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    .line 104
    sget v0, Lcom/hozonauto/adas/R$layout;->adas_system_fault_dialog:I

    invoke-virtual {p1, v0, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->layout:Landroid/view/View;

    .line 105
    sget v0, Lcom/hozonauto/adas/R$id;->one_level_dialog:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/constraintlayout/widget/ConstraintLayout;

    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mFaultDialog:Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 106
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->layout:Landroid/view/View;

    sget v0, Lcom/hozonauto/adas/R$id;->two_level_dialog_car:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/constraintlayout/widget/ConstraintLayout;

    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mFaultDetailsDialogCar:Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 107
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->layout:Landroid/view/View;

    sget v0, Lcom/hozonauto/adas/R$id;->two_level_title:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mTvFaultDetailsTitle:Landroid/widget/TextView;

    .line 108
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->layout:Landroid/view/View;

    sget v0, Lcom/hozonauto/adas/R$id;->two_level_sub_title:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mTvFaultDetailsSubTitle:Landroid/widget/TextView;

    .line 109
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->layout:Landroid/view/View;

    sget v0, Lcom/hozonauto/adas/R$id;->two_level_content:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mTvFaultContent:Landroid/widget/TextView;

    .line 110
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->layout:Landroid/view/View;

    sget v0, Lcom/hozonauto/adas/R$id;->sensor_fault_container:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mSensorFaultContainer:Landroid/widget/RelativeLayout;

    .line 111
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->layout:Landroid/view/View;

    sget v0, Lcom/hozonauto/adas/R$id;->iv_car:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mCarBg:Landroid/widget/ImageView;

    .line 112
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->layout:Landroid/view/View;

    sget v0, Lcom/hozonauto/adas/R$id;->adas_system_fault_con:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/constraintlayout/widget/ConstraintLayout;

    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mAdasSystemFaultCon:Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 113
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->layout:Landroid/view/View;

    sget v0, Lcom/hozonauto/adas/R$id;->one_level_title:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mOneLevelTitle:Landroid/widget/TextView;

    .line 114
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->layout:Landroid/view/View;

    sget v0, Lcom/hozonauto/adas/R$id;->one_level_content:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mOneLevelContent:Landroid/widget/TextView;

    .line 115
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasSysFaultView;->initCarLogo()V

    .line 116
    new-instance p1, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;

    invoke-direct {p1}, Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mHelper:Lcom/hozonauto/adas/adasfault/AdasSysFaultHelper;

    .line 117
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->layout:Landroid/view/View;

    sget v0, Lcom/hozonauto/adas/R$id;->positive:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mPositive:Landroid/widget/TextView;

    .line 118
    new-instance v0, Lcom/hozonauto/adas/view/-$$Lambda$AdasSysFaultView$rJsA9BFRfpJK3u0NiBt1rIn9Mao;

    invoke-direct {v0, p0}, Lcom/hozonauto/adas/view/-$$Lambda$AdasSysFaultView$rJsA9BFRfpJK3u0NiBt1rIn9Mao;-><init>(Lcom/hozonauto/adas/view/AdasSysFaultView;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 129
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->layout:Landroid/view/View;

    sget v0, Lcom/hozonauto/adas/R$id;->single_btn:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mSingleBtn:Landroid/widget/TextView;

    .line 130
    new-instance v0, Lcom/hozonauto/adas/view/-$$Lambda$AdasSysFaultView$WCf7wMKI2vgP0PYKYY-E42nhrpc;

    invoke-direct {v0, p0}, Lcom/hozonauto/adas/view/-$$Lambda$AdasSysFaultView$WCf7wMKI2vgP0PYKYY-E42nhrpc;-><init>(Lcom/hozonauto/adas/view/AdasSysFaultView;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 136
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->layout:Landroid/view/View;

    sget v0, Lcom/hozonauto/adas/R$id;->negative:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mBtnNegative:Landroid/widget/TextView;

    .line 137
    new-instance v0, Lcom/hozonauto/adas/view/-$$Lambda$AdasSysFaultView$_-fS7k9aOcHmRyjyazo6Et5DSzU;

    invoke-direct {v0, p0}, Lcom/hozonauto/adas/view/-$$Lambda$AdasSysFaultView$_-fS7k9aOcHmRyjyazo6Et5DSzU;-><init>(Lcom/hozonauto/adas/view/AdasSysFaultView;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public isFaultDialogShow()Z
    .registers 3

    .line 386
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mFaultDialog:Landroidx/constraintlayout/widget/ConstraintLayout;

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    .line 387
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getVisibility()I

    move-result v0

    if-nez v0, :cond_c

    const/4 v1, 0x1

    :cond_c
    return v1
.end method

.method public synthetic lambda$initView$0$AdasSysFaultView(Landroid/view/View;)V
    .registers 3

    .line 119
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mFaultDialog:Landroidx/constraintlayout/widget/ConstraintLayout;

    if-eqz p1, :cond_e

    .line 120
    invoke-virtual {p0}, Lcom/hozonauto/adas/view/AdasSysFaultView;->removeMessages()V

    .line 121
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mFaultDialog:Landroidx/constraintlayout/widget/ConstraintLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 123
    :cond_e
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mFaultDetailsDialogCar:Landroidx/constraintlayout/widget/ConstraintLayout;

    if-eqz p1, :cond_1e

    .line 124
    invoke-virtual {p0}, Lcom/hozonauto/adas/view/AdasSysFaultView;->showNotification()V

    .line 125
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasSysFaultView;->initDetailsDialog()V

    .line 126
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mFaultDetailsDialogCar:Landroidx/constraintlayout/widget/ConstraintLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setVisibility(I)V

    :cond_1e
    return-void
.end method

.method public synthetic lambda$initView$1$AdasSysFaultView(Landroid/view/View;)V
    .registers 2

    .line 131
    invoke-virtual {p0}, Lcom/hozonauto/adas/view/AdasSysFaultView;->dismissDialog()V

    .line 132
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mListener:Lcom/hozonauto/adas/view/AdasSysFaultView$IDialogListener;

    if-eqz p1, :cond_a

    .line 133
    invoke-interface {p1}, Lcom/hozonauto/adas/view/AdasSysFaultView$IDialogListener;->onDismiss()V

    :cond_a
    return-void
.end method

.method public synthetic lambda$initView$2$AdasSysFaultView(Landroid/view/View;)V
    .registers 3

    .line 138
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mFaultDialog:Landroidx/constraintlayout/widget/ConstraintLayout;

    if-eqz p1, :cond_16

    const/16 v0, 0x8

    .line 139
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 140
    invoke-virtual {p0}, Lcom/hozonauto/adas/view/AdasSysFaultView;->dismissDialog()V

    .line 141
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mListener:Lcom/hozonauto/adas/view/AdasSysFaultView$IDialogListener;

    if-eqz p1, :cond_13

    .line 142
    invoke-interface {p1}, Lcom/hozonauto/adas/view/AdasSysFaultView$IDialogListener;->onDismiss()V

    .line 144
    :cond_13
    invoke-virtual {p0}, Lcom/hozonauto/adas/view/AdasSysFaultView;->showNotification()V

    :cond_16
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 5

    .line 447
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 448
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mAdasSystemFaultCon:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/hozonauto/adas/R$drawable;->neutral_color_background_system_mask:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 449
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mFaultDialog:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/hozonauto/adas/R$drawable;->neutral_color_background_system_popup:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 452
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mOneLevelTitle:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/hozonauto/adas/R$color;->neutral_color_text_primary:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 453
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mOneLevelTitle:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozonauto/adas/R$dimen;->body_medium:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 455
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mOneLevelContent:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v2, Lcom/hozonauto/adas/R$color;->neutral_color_text_primary:I

    invoke-virtual {v0, v2}, Landroid/content/Context;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 456
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mOneLevelContent:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v2, Lcom/hozonauto/adas/R$dimen;->body_small:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    invoke-virtual {p1, v1, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 459
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mPositive:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v2, Lcom/hozonauto/adas/R$dimen;->button_medium:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    invoke-virtual {p1, v1, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 461
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mBtnNegative:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v2, Lcom/hozonauto/adas/R$drawable;->neutral_color_background_surface_secondary:I

    invoke-static {v0, v2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 462
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mBtnNegative:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v2, Lcom/hozonauto/adas/R$color;->neutral_color_text_primary:I

    invoke-virtual {v0, v2}, Landroid/content/Context;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 464
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mFaultDetailsDialogCar:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v2, Lcom/hozonauto/adas/R$drawable;->adas_fault_bg_dialog:I

    invoke-static {v0, v2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 466
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mTvFaultDetailsTitle:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v2, Lcom/hozonauto/adas/R$color;->neutral_color_text_primary:I

    invoke-virtual {v0, v2}, Landroid/content/Context;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 467
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mTvFaultDetailsTitle:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v2, Lcom/hozonauto/adas/R$dimen;->body_medium:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    invoke-virtual {p1, v1, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 469
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mTvFaultDetailsSubTitle:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v2, Lcom/hozonauto/adas/R$color;->neutral_color_text_secondary:I

    invoke-virtual {v0, v2}, Landroid/content/Context;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 470
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mTvFaultDetailsSubTitle:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v2, Lcom/hozonauto/adas/R$dimen;->body_small:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    invoke-virtual {p1, v1, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 473
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mTvFaultContent:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v2, Lcom/hozonauto/adas/R$color;->neutral_color_text_secondary:I

    invoke-virtual {v0, v2}, Landroid/content/Context;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 474
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mTvFaultContent:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v2, Lcom/hozonauto/adas/R$dimen;->body_small:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    invoke-virtual {p1, v1, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 476
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mSingleBtn:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v2, Lcom/hozonauto/adas/R$dimen;->button_medium:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    invoke-virtual {p1, v1, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    return-void
.end method

.method public removeMessages()V
    .registers 3

    .line 188
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->handler:Lcom/hozonauto/commonbase/utils/WeakHandler;

    if-eqz v0, :cond_8

    const/4 v1, 0x0

    .line 189
    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/utils/WeakHandler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    :cond_8
    return-void
.end method

.method public setOnDialogListener(Lcom/hozonauto/adas/view/AdasSysFaultView$IDialogListener;)V
    .registers 2

    .line 382
    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mListener:Lcom/hozonauto/adas/view/AdasSysFaultView$IDialogListener;

    return-void
.end method

.method public showFaultDetailDialog()V
    .registers 3

    .line 351
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mFaultDialog:Landroidx/constraintlayout/widget/ConstraintLayout;

    const/16 v1, 0x8

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getVisibility()I

    move-result v0

    if-nez v0, :cond_11

    .line 352
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mFaultDialog:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 354
    :cond_11
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mFaultDetailsDialogCar:Landroidx/constraintlayout/widget/ConstraintLayout;

    if-eqz v0, :cond_24

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getVisibility()I

    move-result v0

    if-ne v0, v1, :cond_24

    .line 355
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasSysFaultView;->initDetailsDialog()V

    .line 356
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mFaultDetailsDialogCar:Landroidx/constraintlayout/widget/ConstraintLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 358
    :cond_24
    invoke-virtual {p0}, Lcom/hozonauto/adas/view/AdasSysFaultView;->removeMessages()V

    const/4 v0, 0x5

    .line 359
    iput v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mCounter:I

    return-void
.end method

.method public showFaultDialog()V
    .registers 4

    .line 341
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mFaultDialog:Landroidx/constraintlayout/widget/ConstraintLayout;

    const/16 v1, 0x8

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getVisibility()I

    move-result v0

    if-ne v0, v1, :cond_12

    .line 342
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mFaultDialog:Landroidx/constraintlayout/widget/ConstraintLayout;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 344
    :cond_12
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mFaultDetailsDialogCar:Landroidx/constraintlayout/widget/ConstraintLayout;

    if-eqz v0, :cond_21

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getVisibility()I

    move-result v0

    if-nez v0, :cond_21

    .line 345
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mFaultDetailsDialogCar:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 347
    :cond_21
    invoke-virtual {p0}, Lcom/hozonauto/adas/view/AdasSysFaultView;->updateTimer()V

    return-void
.end method

.method public showNotification()V
    .registers 10

    .line 159
    invoke-static {}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getInstance()Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/carservice/connect/CarServiceConnection;->getCarPropertyManager()Landroid/car/hardware/property/CarPropertyManager;

    move-result-object v0

    if-nez v0, :cond_b

    return-void

    :cond_b
    const v1, 0x214009c9

    const/4 v2, 0x0

    .line 163
    invoke-virtual {v0, v1, v2}, Landroid/car/hardware/property/CarPropertyManager;->getProperty(II)Landroid/car/hardware/CarPropertyValue;

    move-result-object v0

    if-eqz v0, :cond_38

    .line 165
    invoke-virtual {v0}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 166
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isFlcE2EEnable()Z

    move-result v1

    const/4 v2, 0x2

    if-eqz v1, :cond_35

    .line 167
    invoke-static {}, Lcom/hozonauto/adas/adasfault/AdasSysFaultUtils;->isFLCMsgStatusInvalid()Z

    move-result v1

    if-nez v1, :cond_38

    .line 168
    invoke-static {}, Lcom/hozonauto/adas/adasfault/AdasSysFaultUtils;->isE2EStatusInvalid()Z

    move-result v1

    if-nez v1, :cond_38

    if-eq v2, v0, :cond_38

    return-void

    :cond_35
    if-eq v2, v0, :cond_38

    return-void

    .line 179
    :cond_38
    invoke-static {}, Lcom/hozonauto/commonbase/utils/NotificationUtils;->getInstance()Lcom/hozonauto/commonbase/utils/NotificationUtils;

    move-result-object v3

    .line 180
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozonauto/adas/R$string;->adas_fault_notify_title:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/16 v8, 0x2711

    const-string v5, ""

    const-string v6, "com.hozonauto.multi.adas_fault"

    const-string v7, "com.hozonauto.multiwindow.MainActivity"

    .line 179
    invoke-virtual/range {v3 .. v8}, Lcom/hozonauto/commonbase/utils/NotificationUtils;->showNotification(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public updateTimer()V
    .registers 4

    .line 363
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->handler:Lcom/hozonauto/commonbase/utils/WeakHandler;

    if-eqz v0, :cond_19

    .line 364
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->mBtnNegative:Landroid/widget/TextView;

    invoke-static {}, Lcom/hozonauto/commonbase/utils/ResUtil;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/adas/R$string;->adas_fault_lately_remind:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 365
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasSysFaultView;->handler:Lcom/hozonauto/commonbase/utils/WeakHandler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/utils/WeakHandler;->sendEmptyMessage(I)Z

    :cond_19
    return-void
.end method
