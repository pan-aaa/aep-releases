.class public Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;
.super Landroidx/constraintlayout/widget/ConstraintLayout;
.source "FullScreenSeatBeltView.java"


# instance fields
.field private flag:I

.field private final handler:Landroid/os/Handler;

.field private mBinding:Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

.field private seatTimer:Ljava/util/Timer;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    .line 44
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 48
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 52
    invoke-direct {p0, p1, p2, p3}, Landroidx/constraintlayout/widget/ConstraintLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    .line 39
    iput p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->flag:I

    .line 71
    new-instance p2, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$2;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p3

    invoke-direct {p2, p0, p3}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$2;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;Landroid/os/Looper;)V

    iput-object p2, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->handler:Landroid/os/Handler;

    .line 53
    new-instance p2, Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p3

    invoke-direct {p2, p3}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;-><init>(Landroid/content/res/Configuration;)V

    const p2, 0x7f0f0278

    .line 54
    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 55
    new-instance p1, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f060f64

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p2

    const/4 p3, -0x2

    invoke-direct {p1, p3, p2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 56
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->onCreateView()V

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;
    .registers 1

    .line 31
    iget-object p0, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->mBinding:Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    return-object p0
.end method

.method static synthetic access$100(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)I
    .registers 1

    .line 31
    iget p0, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->flag:I

    return p0
.end method

.method static synthetic access$102(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;I)I
    .registers 2

    .line 31
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->flag:I

    return p1
.end method

.method static synthetic access$200(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)Landroid/os/Handler;
    .registers 1

    .line 31
    iget-object p0, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method private onCreateView()V
    .registers 3

    .line 60
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->mBinding:Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    .line 61
    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatBackLayout:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$1;

    invoke-direct {v1, p0}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$1;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private seatFlicker(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 10

    .line 178
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLFSeated()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-eq v0, v3, :cond_24

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRFSeated()I

    move-result v0

    if-eq v0, v3, :cond_24

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLBSeated()I

    move-result v0

    if-eq v0, v3, :cond_24

    .line 179
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getMBSeated()I

    move-result v0

    if-eq v0, v3, :cond_24

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRBSeated()I

    move-result v0

    if-ne v0, v3, :cond_22

    goto :goto_24

    :cond_22
    move v0, v1

    goto :goto_25

    :cond_24
    :goto_24
    move v0, v2

    .line 180
    :goto_25
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "seatFlicker--> isFlicker:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " seatTimer:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->seatTimer:Ljava/util/Timer;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "FullScreenSeatBeltView"

    invoke-static {v4, v3}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_61

    .line 182
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->seatTimer:Ljava/util/Timer;

    if-nez v0, :cond_75

    .line 183
    iput v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->flag:I

    .line 184
    new-instance v2, Ljava/util/Timer;

    invoke-direct {v2}, Ljava/util/Timer;-><init>()V

    iput-object v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->seatTimer:Ljava/util/Timer;

    .line 185
    new-instance v3, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$3;

    invoke-direct {v3, p0, p1}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView$3;-><init>(Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x1f4

    invoke-virtual/range {v2 .. v7}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    goto :goto_75

    .line 198
    :cond_61
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->seatTimer:Ljava/util/Timer;

    if-eqz p1, :cond_70

    .line 199
    invoke-virtual {p1}, Ljava/util/Timer;->cancel()V

    .line 200
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->seatTimer:Ljava/util/Timer;

    invoke-virtual {p1}, Ljava/util/Timer;->purge()I

    const/4 p1, 0x0

    .line 201
    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->seatTimer:Ljava/util/Timer;

    .line 203
    :cond_70
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->handler:Landroid/os/Handler;

    invoke-virtual {p1, v2}, Landroid/os/Handler;->removeMessages(I)V

    :cond_75
    :goto_75
    return-void
.end method


# virtual methods
.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
    .registers 2

    .line 31
    invoke-super {p0}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    return-object v0
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 4

    .line 209
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 210
    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p1, p1, 0x30

    const/16 v0, 0x20

    if-ne p1, v0, :cond_d

    const/4 p1, 0x1

    goto :goto_e

    :cond_d
    const/4 p1, 0x0

    .line 211
    :goto_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onConfigurationChanged "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "FullScreenSeatBeltView"

    invoke-static {v0, p1}, Lcom/hozonauto/commonbase/utils/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 212
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->mBinding:Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatFrontLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f07025e

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 213
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->mBinding:Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatBackLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 214
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->mBinding:Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->frontText:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f050221

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 215
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->mBinding:Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->backText:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method public updateSeatBeltState(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V
    .registers 12

    if-nez p1, :cond_3

    return-void

    .line 125
    :cond_3
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLFSeated()I

    move-result v0

    .line 127
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRFSeated()I

    move-result v1

    .line 129
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getLBSeated()I

    move-result v2

    .line 131
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getMBSeated()I

    move-result v3

    .line 133
    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;->getRBSeated()I

    move-result v4

    const/16 v5, 0x8

    const/4 v6, 0x0

    const/4 v7, 0x2

    const/4 v8, 0x1

    if-eq v0, v8, :cond_2d

    if-eq v0, v7, :cond_2d

    if-eq v1, v8, :cond_2d

    if-ne v1, v7, :cond_25

    goto :goto_2d

    .line 138
    :cond_25
    iget-object v9, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->mBinding:Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    iget-object v9, v9, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatFrontLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_34

    .line 136
    :cond_2d
    :goto_2d
    iget-object v9, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->mBinding:Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    iget-object v9, v9, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatFrontLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 140
    :goto_34
    iget-object v9, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->mBinding:Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    iget-object v9, v9, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatFrontLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v9}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    check-cast v9, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    if-eq v2, v8, :cond_53

    if-eq v2, v7, :cond_53

    if-eq v3, v8, :cond_53

    if-eq v3, v7, :cond_53

    if-eq v4, v8, :cond_53

    if-ne v4, v7, :cond_4b

    goto :goto_53

    .line 145
    :cond_4b
    iget-object v9, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->mBinding:Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    iget-object v9, v9, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatBackLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_5a

    .line 143
    :cond_53
    :goto_53
    iget-object v5, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->mBinding:Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    iget-object v5, v5, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatBackLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 148
    :goto_5a
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->seatFlicker(Lcom/hozonauto/multiwindow/map/nav/bean/CarStatusInfo;)V

    const p1, 0x7f070192

    const v5, 0x7f070193

    if-eq v0, v7, :cond_78

    .line 151
    iget-object v9, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->mBinding:Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    iget-object v9, v9, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatLf:Landroid/widget/ImageView;

    invoke-virtual {v9, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 152
    iget-object v9, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->mBinding:Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    iget-object v9, v9, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatLf:Landroid/widget/ImageView;

    if-ne v0, v8, :cond_74

    move v0, p1

    goto :goto_75

    :cond_74
    move v0, v5

    :goto_75
    invoke-virtual {v9, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_78
    if-eq v1, v7, :cond_8d

    .line 155
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->mBinding:Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatRf:Landroid/widget/ImageView;

    invoke-virtual {v0, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 156
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->mBinding:Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatRf:Landroid/widget/ImageView;

    if-ne v1, v8, :cond_89

    move v1, p1

    goto :goto_8a

    :cond_89
    move v1, v5

    :goto_8a
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_8d
    if-eq v2, v7, :cond_a2

    .line 159
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->mBinding:Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatLb:Landroid/widget/ImageView;

    invoke-virtual {v0, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 160
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->mBinding:Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatLb:Landroid/widget/ImageView;

    if-ne v2, v8, :cond_9e

    move v1, p1

    goto :goto_9f

    :cond_9e
    move v1, v5

    :goto_9f
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_a2
    if-eq v3, v7, :cond_b7

    .line 163
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->mBinding:Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatMb:Landroid/widget/ImageView;

    invoke-virtual {v0, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 164
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->mBinding:Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatMb:Landroid/widget/ImageView;

    if-ne v3, v8, :cond_b3

    move v1, p1

    goto :goto_b4

    :cond_b3
    move v1, v5

    :goto_b4
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_b7
    if-eq v4, v7, :cond_cb

    .line 167
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->mBinding:Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatRb:Landroid/widget/ImageView;

    invoke-virtual {v0, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 168
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->mBinding:Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatRb:Landroid/widget/ImageView;

    if-ne v4, v8, :cond_c7

    goto :goto_c8

    :cond_c7
    move p1, v5

    :goto_c8
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 170
    :cond_cb
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->mBinding:Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatFrontLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f07025e

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 171
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->mBinding:Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->seatBackLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 172
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->mBinding:Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->frontText:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f050221

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 173
    iget-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/FullScreenSeatBeltView;->mBinding:Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/databinding/FullScreenSeatBeltLayoutBinding;->backText:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method
