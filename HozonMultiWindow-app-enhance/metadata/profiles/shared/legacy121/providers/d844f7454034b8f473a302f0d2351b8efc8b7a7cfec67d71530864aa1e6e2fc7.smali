.class public Lcom/hozonauto/adas/view/AdasNnpView;
.super Lskin/support/widget/SkinCompatLinearLayout;
.source "AdasNnpView.java"

# interfaces
.implements Lskin/support/widget/SkinCompatSupportable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/adas/view/AdasNnpView$SelfCalibrationRunnable;,
        Lcom/hozonauto/adas/view/AdasNnpView$PilotNnpStateRunnable;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "Intelli_NnpView"


# instance fields
.field private static sInstance:Lcom/hozonauto/adas/view/AdasNnpView;

.field private mBinding:Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding;

.field private mCurNnpStatus:I

.field private mCurPilotStatus:I

.field private mSelfCalibrationRunnable:Lcom/hozonauto/adas/view/AdasNnpView$SelfCalibrationRunnable;

.field private mStateRunnable:Lcom/hozonauto/adas/view/AdasNnpView$PilotNnpStateRunnable;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 50
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/adas/view/AdasNnpView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 54
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/adas/view/AdasNnpView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 58
    invoke-direct {p0, p1, p2, p3}, Lskin/support/widget/SkinCompatLinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 59
    invoke-direct {p0, p1}, Lcom/hozonauto/adas/view/AdasNnpView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$100(Lcom/hozonauto/adas/view/AdasNnpView;)V
    .locals 0

    .line 39
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasNnpView;->updateStateShow()V

    return-void
.end method

.method static synthetic access$200(Lcom/hozonauto/adas/view/AdasNnpView;)I
    .locals 0

    .line 39
    iget p0, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mCurNnpStatus:I

    return p0
.end method

.method static synthetic access$400(Lcom/hozonauto/adas/view/AdasNnpView;)Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding;

    return-object p0
.end method

.method private initView(Landroid/content/Context;)V
    .locals 1

    sput-object p0, Lcom/hozonauto/adas/view/AdasNnpView;->sInstance:Lcom/hozonauto/adas/view/AdasNnpView;

    .line 63
    sget v0, Lcom/hozonauto/adas/R$layout;->nav_lane_nnp_view:I

    invoke-static {p1, v0, p0}, Landroid/widget/LinearLayout;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 64
    invoke-static {p1}, Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding;->bind(Landroid/view/View;)Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding;

    const/4 p1, 0x1

    .line 65
    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-void
.end method

.method private isPilotNnpAllClose()Z
    .locals 3

    .line 201
    iget v0, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mCurPilotStatus:I

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    const/4 v2, 0x4

    if-ne v0, v2, :cond_0

    iget v0, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mCurNnpStatus:I

    if-eqz v0, :cond_2

    if-eq v0, v2, :cond_2

    :cond_0
    iget v0, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mCurPilotStatus:I

    if-ne v0, v1, :cond_1

    iget v0, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mCurNnpStatus:I

    if-ne v0, v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :cond_2
    :goto_0
    return v1
.end method

.method private nnpIconClickEvent()V
    .locals 2

    .line 207
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "nnpIconClickEvent mCurNnpStatus = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mCurNnpStatus:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Intelli_NnpView"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 208
    iget v0, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mCurNnpStatus:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 226
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding;->nnpIcon:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->hasOnClickListeners()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 227
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding;->nnpIcon:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_1

    .line 209
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding;->nnpIcon:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->hasOnClickListeners()Z

    move-result v0

    if-nez v0, :cond_2

    .line 210
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding;->nnpIcon:Landroid/widget/ImageView;

    new-instance v1, Lcom/hozonauto/adas/view/AdasNnpView$1;

    invoke-direct {v1, p0}, Lcom/hozonauto/adas/view/AdasNnpView$1;-><init>(Lcom/hozonauto/adas/view/AdasNnpView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_2
    :goto_1
    return-void
.end method

.method private nnpIconSetImage(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 195
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding;->nnpIcon:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 p1, 0x0

    const-string v0, "type_pilot"

    .line 196
    invoke-static {v0, p1}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setIconVisible(Ljava/lang/String;Z)V

    const-string v0, "type_nnp"

    .line 197
    invoke-static {v0, p1}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setIconVisible(Ljava/lang/String;Z)V

    return-void
.end method

.method private nnpOffState()V
    .locals 5

    .line 170
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "nnpOffState mCurPilotStatus = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mCurPilotStatus:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Intelli_NnpView"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 171
    iget v0, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mCurPilotStatus:I

    const-string v1, "type_pilot"

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-ne v0, v3, :cond_0

    .line 172
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNamingMode:I
    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/hozonauto/adas/view/AdasNnpView;->ssPilotModeIcon(II)I
    move-result v3

    invoke-static {v0, v3}, Lskin/support/content/res/SkinCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/hozonauto/adas/view/AdasNnpView;->nnpIconSetImage(Landroid/graphics/drawable/Drawable;)V

    const-string v0, "pilot_on"

    .line 173
    invoke-static {v1, v0, v2}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setIconStatusAndVisible(Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_0

    :cond_0
    const/4 v3, 0x3

    if-ne v0, v3, :cond_1

    .line 175
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNamingMode:I
    const/4 v4, 0x2

    invoke-static {v3, v4}, Lcom/hozonauto/adas/view/AdasNnpView;->ssPilotModeIcon(II)I
    move-result v3

    invoke-static {v0, v3}, Lskin/support/content/res/SkinCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/hozonauto/adas/view/AdasNnpView;->nnpIconSetImage(Landroid/graphics/drawable/Drawable;)V

    const-string v0, "pilot_stop"

    .line 176
    invoke-static {v1, v0, v2}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setIconStatusAndVisible(Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_0

    :cond_1
    if-ne v0, v2, :cond_2

    .line 178
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNamingMode:I
    const/4 v4, 0x1

    invoke-static {v3, v4}, Lcom/hozonauto/adas/view/AdasNnpView;->ssPilotModeIcon(II)I
    move-result v3

    invoke-static {v0, v3}, Lskin/support/content/res/SkinCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/hozonauto/adas/view/AdasNnpView;->nnpIconSetImage(Landroid/graphics/drawable/Drawable;)V

    const-string v0, "pilot_off"

    .line 179
    invoke-static {v1, v0, v2}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setIconStatusAndVisible(Ljava/lang/String;Ljava/lang/String;Z)V

    :cond_2
    :goto_0
    return-void
.end method

.method private nnpOnState()V
    .locals 4

    .line 140
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "nnpOnState mCurPilotStatus = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mCurPilotStatus:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Intelli_NnpView"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 141
    iget v0, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mCurPilotStatus:I

    if-eqz v0, :cond_0

    .line 142
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNamingMode:I

    const/4 v1, 0x0

    invoke-static {v3, v1}, Lcom/hozonauto/adas/view/AdasNnpView;->ssModeIcon(II)I

    move-result v1

    invoke-static {v0, v1}, Lskin/support/content/res/SkinCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/hozonauto/adas/view/AdasNnpView;->nnpIconSetImage(Landroid/graphics/drawable/Drawable;)V

    const/4 v0, 0x1

    const-string v1, "type_nnp"

    const-string v2, "nnp_on"

    .line 143
    invoke-static {v1, v2, v0}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setIconStatusAndVisible(Ljava/lang/String;Ljava/lang/String;Z)V

    :cond_0
    return-void
.end method

.method private nnpPilotState()V
    .locals 5

    .line 184
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "nnpPilotState mCurPilotStatus = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mCurPilotStatus:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Intelli_NnpView"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 185
    iget v0, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mCurPilotStatus:I

    const/4 v1, 0x1

    const-string v2, "type_pilot"

    const/4 v3, 0x2

    if-ne v0, v3, :cond_0

    .line 186
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNamingMode:I
    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/hozonauto/adas/view/AdasNnpView;->ssPilotModeIcon(II)I
    move-result v3

    invoke-static {v0, v3}, Lskin/support/content/res/SkinCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/hozonauto/adas/view/AdasNnpView;->nnpIconSetImage(Landroid/graphics/drawable/Drawable;)V

    const-string v0, "pilot_on"

    .line 187
    invoke-static {v2, v0, v1}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setIconStatusAndVisible(Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_0

    :cond_0
    const/4 v3, 0x3

    if-ne v0, v3, :cond_1

    .line 189
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNamingMode:I
    const/4 v4, 0x2

    invoke-static {v3, v4}, Lcom/hozonauto/adas/view/AdasNnpView;->ssPilotModeIcon(II)I
    move-result v3

    invoke-static {v0, v3}, Lskin/support/content/res/SkinCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/hozonauto/adas/view/AdasNnpView;->nnpIconSetImage(Landroid/graphics/drawable/Drawable;)V

    const-string v0, "pilot_stop"

    .line 190
    invoke-static {v2, v0, v1}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setIconStatusAndVisible(Ljava/lang/String;Ljava/lang/String;Z)V

    :cond_1
    :goto_0
    return-void
.end method

.method private nnpStandbyState()V
    .locals 5

    .line 148
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "nnpStandbyState mCurPilotStatus = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mCurPilotStatus:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Intelli_NnpView"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 149
    iget v0, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mCurPilotStatus:I

    const-string v1, "type_pilot"

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-ne v0, v3, :cond_0

    .line 150
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNamingMode:I
    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/hozonauto/adas/view/AdasNnpView;->ssPilotModeIcon(II)I
    move-result v3

    invoke-static {v0, v3}, Lskin/support/content/res/SkinCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/hozonauto/adas/view/AdasNnpView;->nnpIconSetImage(Landroid/graphics/drawable/Drawable;)V

    const-string v0, "pilot_on"

    .line 151
    invoke-static {v1, v0, v2}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setIconStatusAndVisible(Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_0

    :cond_0
    const/4 v3, 0x3

    if-ne v0, v3, :cond_1

    .line 153
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNamingMode:I
    const/4 v4, 0x2

    invoke-static {v3, v4}, Lcom/hozonauto/adas/view/AdasNnpView;->ssPilotModeIcon(II)I
    move-result v3

    invoke-static {v0, v3}, Lskin/support/content/res/SkinCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/hozonauto/adas/view/AdasNnpView;->nnpIconSetImage(Landroid/graphics/drawable/Drawable;)V

    const-string v0, "pilot_stop"

    .line 154
    invoke-static {v1, v0, v2}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setIconStatusAndVisible(Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_0

    .line 156
    :cond_1
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNamingMode:I

    const/4 v1, 0x1

    invoke-static {v4, v1}, Lcom/hozonauto/adas/view/AdasNnpView;->ssModeIcon(II)I

    move-result v1

    invoke-static {v0, v1}, Lskin/support/content/res/SkinCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/hozonauto/adas/view/AdasNnpView;->nnpIconSetImage(Landroid/graphics/drawable/Drawable;)V

    const-string v0, "type_nnp"

    const-string v1, "nnp_off"

    .line 157
    invoke-static {v0, v1, v2}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setIconStatusAndVisible(Ljava/lang/String;Ljava/lang/String;Z)V

    :goto_0
    return-void
.end method

.method private nnpSuspendState()V
    .locals 4

    .line 162
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "nnpSuspendState mCurPilotStatus = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mCurPilotStatus:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Intelli_NnpView"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 163
    iget v0, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mCurPilotStatus:I

    if-eqz v0, :cond_0

    .line 164
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNamingMode:I

    const/4 v1, 0x2

    invoke-static {v3, v1}, Lcom/hozonauto/adas/view/AdasNnpView;->ssModeIcon(II)I

    move-result v1

    invoke-static {v0, v1}, Lskin/support/content/res/SkinCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/hozonauto/adas/view/AdasNnpView;->nnpIconSetImage(Landroid/graphics/drawable/Drawable;)V

    const/4 v0, 0x1

    const-string v1, "type_nnp"

    const-string v2, "nnp_stop"

    .line 165
    invoke-static {v1, v2, v0}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setIconStatusAndVisible(Ljava/lang/String;Ljava/lang/String;Z)V

    :cond_0
    return-void
.end method

.method private setCurrentStatus(II)V
    .locals 1

    const/16 v0, 0x7d0

    if-ne p1, v0, :cond_0

    .line 110
    iput p2, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mCurPilotStatus:I

    goto :goto_0

    :cond_0
    const/16 v0, 0xbb8

    if-ne p1, v0, :cond_1

    .line 112
    iput p2, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mCurNnpStatus:I

    :cond_1
    :goto_0
    return-void
.end method

.method private updateAdasFault(I)V
    .locals 1

    .line 258
    new-instance v0, Lcom/hozonauto/adas/view/-$$Lambda$AdasNnpView$oxV2NxxlJIJIL-qSJ_58ijDOq_A;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/adas/view/-$$Lambda$AdasNnpView$oxV2NxxlJIJIL-qSJ_58ijDOq_A;-><init>(Lcom/hozonauto/adas/view/AdasNnpView;I)V

    invoke-static {v0}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method private updateNnpSelfCalibration(I)V
    .locals 2

    .line 234
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mSelfCalibrationRunnable:Lcom/hozonauto/adas/view/AdasNnpView$SelfCalibrationRunnable;

    if-nez v0, :cond_0

    .line 235
    new-instance v0, Lcom/hozonauto/adas/view/AdasNnpView$SelfCalibrationRunnable;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/hozonauto/adas/view/AdasNnpView$SelfCalibrationRunnable;-><init>(Lcom/hozonauto/adas/view/AdasNnpView;Lcom/hozonauto/adas/view/AdasNnpView$1;)V

    iput-object v0, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mSelfCalibrationRunnable:Lcom/hozonauto/adas/view/AdasNnpView$SelfCalibrationRunnable;

    .line 237
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mSelfCalibrationRunnable:Lcom/hozonauto/adas/view/AdasNnpView$SelfCalibrationRunnable;

    invoke-static {v0}, Lcom/hozonauto/commonbase/task/TaskProxy;->cancel(Ljava/lang/Runnable;)V

    .line 238
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mSelfCalibrationRunnable:Lcom/hozonauto/adas/view/AdasNnpView$SelfCalibrationRunnable;

    invoke-virtual {v0, p1}, Lcom/hozonauto/adas/view/AdasNnpView$SelfCalibrationRunnable;->setProgress(I)V

    .line 239
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mSelfCalibrationRunnable:Lcom/hozonauto/adas/view/AdasNnpView$SelfCalibrationRunnable;

    invoke-static {p1}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method private updateStateShow()V
    .locals 4

    .line 117
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mCurPilotStatus = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mCurPilotStatus:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "  ,mCurNnpStatus = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mCurNnpStatus:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Intelli_NnpView"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasNnpView;->isPilotNnpAllClose()Z

    move-result v0

    .line 119
    iget-object v1, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding;

    iget-object v1, v1, Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding;->nnpIcon:Landroid/widget/ImageView;

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    const/16 v3, 0x8

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    if-eqz v0, :cond_1

    const-string v0, "type_pilot"

    .line 122
    invoke-static {v0, v2}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setIconVisible(Ljava/lang/String;Z)V

    const-string v0, "type_nnp"

    .line 123
    invoke-static {v0, v2}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setIconVisible(Ljava/lang/String;Z)V

    goto :goto_1

    .line 124
    :cond_1
    iget v0, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mCurNnpStatus:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    .line 126
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasNnpView;->nnpStandbyState()V

    goto :goto_1

    :cond_2
    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    .line 128
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasNnpView;->nnpOnState()V

    goto :goto_1

    :cond_3
    const/4 v1, 0x3

    if-ne v0, v1, :cond_4

    .line 130
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasNnpView;->nnpSuspendState()V

    goto :goto_1

    :cond_4
    if-nez v0, :cond_5

    .line 132
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasNnpView;->nnpOffState()V

    goto :goto_1

    :cond_5
    const/4 v1, 0x4

    if-ne v0, v1, :cond_6

    .line 134
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasNnpView;->nnpPilotState()V

    .line 136
    :cond_6
    :goto_1
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasNnpView;->nnpIconClickEvent()V

    sget v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNamingMode:I

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/NamingModeClickListener;->iconOfMode(I)I

    move-result v0

    const/4 v1, 0x2

    invoke-static {v1, v0}, Lcom/hozonauto/multiwindow/ui/ShortcutButtonIcons;->setIcon(II)V

    return-void
.end method


# virtual methods
.method public applySkin()V
    .locals 2

    .line 88
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "applySkin mBinding isAttach:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->isAttachedToWindow()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Intelli_NnpView"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 92
    :cond_0
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AdasNnpView;->updateStateShow()V

    :cond_1
    :goto_0
    return-void
.end method

.method public synthetic lambda$updateAdasFault$0$AdasNnpView(I)V
    .locals 4

    .line 259
    iget-object v0, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mBinding:Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/NavLaneNnpViewBinding;->adasFault:Landroid/widget/ImageView;

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-ne p1, v2, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    const/16 v3, 0x8

    :goto_0
    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    if-ne p1, v2, :cond_1

    const/4 v1, 0x1

    :cond_1
    const-string p1, "type_adas"

    .line 260
    invoke-static {p1, v1}, Lcom/hozonauto/adas/AdasToSysUIDispatcher;->setIconVisible(Ljava/lang/String;Z)V

    return-void
.end method

.method public onDrivingStateChange(II)V
    .locals 1

    const/16 v0, 0xfa2

    if-ne p1, v0, :cond_0

    .line 71
    invoke-direct {p0, p2}, Lcom/hozonauto/adas/view/AdasNnpView;->updateAdasFault(I)V

    return-void

    :cond_0
    const/16 v0, 0xfa3

    if-ne p1, v0, :cond_1

    .line 74
    invoke-direct {p0, p2}, Lcom/hozonauto/adas/view/AdasNnpView;->updateNnpSelfCalibration(I)V

    return-void

    .line 77
    :cond_1
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/adas/view/AdasNnpView;->setCurrentStatus(II)V

    .line 78
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mStateRunnable:Lcom/hozonauto/adas/view/AdasNnpView$PilotNnpStateRunnable;

    if-nez p1, :cond_2

    .line 79
    new-instance p1, Lcom/hozonauto/adas/view/AdasNnpView$PilotNnpStateRunnable;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/hozonauto/adas/view/AdasNnpView$PilotNnpStateRunnable;-><init>(Lcom/hozonauto/adas/view/AdasNnpView;Lcom/hozonauto/adas/view/AdasNnpView$1;)V

    iput-object p1, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mStateRunnable:Lcom/hozonauto/adas/view/AdasNnpView$PilotNnpStateRunnable;

    .line 81
    :cond_2
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mStateRunnable:Lcom/hozonauto/adas/view/AdasNnpView$PilotNnpStateRunnable;

    invoke-static {p1}, Lcom/hozonauto/commonbase/task/TaskProxy;->cancel(Ljava/lang/Runnable;)V

    .line 82
    iget-object p1, p0, Lcom/hozonauto/adas/view/AdasNnpView;->mStateRunnable:Lcom/hozonauto/adas/view/AdasNnpView$PilotNnpStateRunnable;

    invoke-static {p1}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static ssIsPilotBranch()Z
    .locals 3

    sget-object v0, Lcom/hozonauto/adas/view/AdasNnpView;->sInstance:Lcom/hozonauto/adas/view/AdasNnpView;

    if-eqz v0, :cond_false

    invoke-direct {v0}, Lcom/hozonauto/adas/view/AdasNnpView;->isPilotNnpAllClose()Z

    move-result v1

    if-nez v1, :cond_false

    iget v1, v0, Lcom/hozonauto/adas/view/AdasNnpView;->mCurNnpStatus:I

    iget v2, v0, Lcom/hozonauto/adas/view/AdasNnpView;->mCurPilotStatus:I

    if-nez v1, :cond_nnp_nonzero

    const/4 v0, 0x1

    if-eq v2, v0, :cond_true

    const/4 v0, 0x2

    if-eq v2, v0, :cond_true

    const/4 v0, 0x3

    if-eq v2, v0, :cond_true

    goto :cond_false

    :cond_nnp_nonzero
    const/4 v0, 0x1

    if-ne v1, v0, :cond_nnp_four

    goto :cond_pilot23

    :cond_nnp_four
    const/4 v0, 0x4

    if-ne v1, v0, :cond_false

    :cond_pilot23
    const/4 v0, 0x2

    if-eq v2, v0, :cond_true

    const/4 v0, 0x3

    if-eq v2, v0, :cond_true

    :cond_false
    const/4 v0, 0x0

    return v0

    :cond_true
    const/4 v0, 0x1

    return v0
.end method

.method private static ssPilotModeIcon(II)I
    .locals 1
    if-eqz p0, :cond_base_lcc
    invoke-static {p0, p1}, Lcom/hozonauto/adas/view/AdasNnpView;->ssModeIcon(II)I
    move-result v0
    return v0
    :cond_base_lcc
    if-eqz p1, :cond_active
    const/4 v0, 0x1
    if-eq p1, v0, :cond_standby
    const/4 v0, 0x2
    if-eq p1, v0, :cond_suspend
    sget v0, Lcom/hozonauto/adas/R$drawable;->adas_icon_pilot_active:I
    return v0
    :cond_active
    sget v0, Lcom/hozonauto/adas/R$drawable;->adas_icon_pilot_active:I
    return v0
    :cond_standby
    sget v0, Lcom/hozonauto/adas/R$drawable;->adas_icon_pilot_standby:I
    return v0
    :cond_suspend
    sget v0, Lcom/hozonauto/adas/R$drawable;->adas_icon_pilot_suspend:I
    return v0
.end method

.method public static ssRefresh()V
    .locals 1

    sget-object v0, Lcom/hozonauto/adas/view/AdasNnpView;->sInstance:Lcom/hozonauto/adas/view/AdasNnpView;

    if-eqz v0, :cond_0

    invoke-direct {v0}, Lcom/hozonauto/adas/view/AdasNnpView;->updateStateShow()V

    :cond_0
    return-void
.end method


.method private static ssModeIcon(II)I
    .locals 2

    const/4 v0, 0x4

    rem-int v0, p0, v0

    if-eqz p1, :cond_7

    const/4 v1, 0x1

    if-eq p1, v1, :cond_3

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    const v0, 0x7f070aa0

    return v0

    :cond_0
    const v0, 0x7f070a9e

    return v0

    :cond_1
    const v0, 0x7f070a9c

    return v0

    :cond_2
    const v0, 0x7f07010b

    return v0

    :cond_3
    if-eqz v0, :cond_6

    const/4 v1, 0x1

    if-eq v0, v1, :cond_5

    const/4 v1, 0x2

    if-eq v0, v1, :cond_4

    const v0, 0x7f070a9f

    return v0

    :cond_4
    const v0, 0x7f070a9d

    return v0

    :cond_5
    const v0, 0x7f070a9b

    return v0

    :cond_6
    const v0, 0x7f070109

    return v0

    :cond_7
    if-eqz v0, :cond_a

    const/4 v1, 0x1

    if-eq v0, v1, :cond_9

    const/4 v1, 0x2

    if-eq v0, v1, :cond_8

    const v0, 0x7f070a98

    return v0

    :cond_8
    const v0, 0x7f070a97

    return v0

    :cond_9
    const v0, 0x7f070a96

    return v0

    :cond_a
    const v0, 0x7f070105

    return v0
.end method

