.class public Lcom/hozonauto/adas/view/AlarmView;
.super Landroid/widget/RelativeLayout;
.source "AlarmView.java"

# interfaces
.implements Lcom/hozonauto/commonbase/split/SplitUtil$ISRCarCardListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/adas/view/AlarmView$AlarmRunnable;
    }
.end annotation


# instance fields
.field private mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

.field private mAlarmHelper:Lcom/hozonauto/adas/AlarmHelper;

.field private mAlarmRunnable:Lcom/hozonauto/adas/view/AlarmView$AlarmRunnable;

.field private mAnimatorAlpha:Landroid/animation/ObjectAnimator;

.field private mBackgroundType:I

.field private mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

.field private final mCountHandler:Lcom/hozonauto/commonbase/utils/WeakHandler;

.field private mCounter:I

.field private mDrawables:[Lcom/github/penfeizhou/animation/webp/WebPDrawable;

.field private mIsExpand:Z

.field private final mOnClickListener:Lcom/hozonauto/commonbase/utils/NeOnClickListener;

.field private mSrCarCardShow:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 80
    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/github/penfeizhou/animation/webp/WebPDrawable;

    .line 68
    iput-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mDrawables:[Lcom/github/penfeizhou/animation/webp/WebPDrawable;

    const/4 v0, 0x5

    .line 71
    iput v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mCounter:I

    const/4 v0, 0x1

    .line 73
    iput-boolean v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mSrCarCardShow:Z

    .line 280
    new-instance v0, Lcom/hozonauto/adas/view/AlarmView$2;

    invoke-direct {v0, p0}, Lcom/hozonauto/adas/view/AlarmView$2;-><init>(Lcom/hozonauto/adas/view/AlarmView;)V

    iput-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mCountHandler:Lcom/hozonauto/commonbase/utils/WeakHandler;

    .line 308
    new-instance v0, Lcom/hozonauto/adas/view/AlarmView$3;

    invoke-direct {v0, p0}, Lcom/hozonauto/adas/view/AlarmView$3;-><init>(Lcom/hozonauto/adas/view/AlarmView;)V

    iput-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mOnClickListener:Lcom/hozonauto/commonbase/utils/NeOnClickListener;

    const/4 v0, 0x0

    .line 81
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/adas/view/AlarmView;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    .line 85
    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/github/penfeizhou/animation/webp/WebPDrawable;

    .line 68
    iput-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mDrawables:[Lcom/github/penfeizhou/animation/webp/WebPDrawable;

    const/4 v0, 0x5

    .line 71
    iput v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mCounter:I

    const/4 v0, 0x1

    .line 73
    iput-boolean v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mSrCarCardShow:Z

    .line 280
    new-instance v0, Lcom/hozonauto/adas/view/AlarmView$2;

    invoke-direct {v0, p0}, Lcom/hozonauto/adas/view/AlarmView$2;-><init>(Lcom/hozonauto/adas/view/AlarmView;)V

    iput-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mCountHandler:Lcom/hozonauto/commonbase/utils/WeakHandler;

    .line 308
    new-instance v0, Lcom/hozonauto/adas/view/AlarmView$3;

    invoke-direct {v0, p0}, Lcom/hozonauto/adas/view/AlarmView$3;-><init>(Lcom/hozonauto/adas/view/AlarmView;)V

    iput-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mOnClickListener:Lcom/hozonauto/commonbase/utils/NeOnClickListener;

    .line 86
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/adas/view/AlarmView;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 90
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, 0x4

    new-array p3, p3, [Lcom/github/penfeizhou/animation/webp/WebPDrawable;

    .line 68
    iput-object p3, p0, Lcom/hozonauto/adas/view/AlarmView;->mDrawables:[Lcom/github/penfeizhou/animation/webp/WebPDrawable;

    const/4 p3, 0x5

    .line 71
    iput p3, p0, Lcom/hozonauto/adas/view/AlarmView;->mCounter:I

    const/4 p3, 0x1

    .line 73
    iput-boolean p3, p0, Lcom/hozonauto/adas/view/AlarmView;->mSrCarCardShow:Z

    .line 280
    new-instance p3, Lcom/hozonauto/adas/view/AlarmView$2;

    invoke-direct {p3, p0}, Lcom/hozonauto/adas/view/AlarmView$2;-><init>(Lcom/hozonauto/adas/view/AlarmView;)V

    iput-object p3, p0, Lcom/hozonauto/adas/view/AlarmView;->mCountHandler:Lcom/hozonauto/commonbase/utils/WeakHandler;

    .line 308
    new-instance p3, Lcom/hozonauto/adas/view/AlarmView$3;

    invoke-direct {p3, p0}, Lcom/hozonauto/adas/view/AlarmView$3;-><init>(Lcom/hozonauto/adas/view/AlarmView;)V

    iput-object p3, p0, Lcom/hozonauto/adas/view/AlarmView;->mOnClickListener:Lcom/hozonauto/commonbase/utils/NeOnClickListener;

    .line 91
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/adas/view/AlarmView;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method static synthetic access$100(Lcom/hozonauto/adas/view/AlarmView;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AlarmView;->updateShow()V

    return-void
.end method

.method static synthetic access$200(Lcom/hozonauto/adas/view/AlarmView;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AlarmView;->showMapFullScreenAlarmView()V

    return-void
.end method

.method static synthetic access$300(Lcom/hozonauto/adas/view/AlarmView;)I
    .registers 1

    .line 58
    iget p0, p0, Lcom/hozonauto/adas/view/AlarmView;->mCounter:I

    return p0
.end method

.method static synthetic access$310(Lcom/hozonauto/adas/view/AlarmView;)I
    .registers 3

    .line 58
    iget v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mCounter:I

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Lcom/hozonauto/adas/view/AlarmView;->mCounter:I

    return v0
.end method

.method static synthetic access$400(Lcom/hozonauto/adas/view/AlarmView;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AlarmView;->hideAlarmView()V

    return-void
.end method

.method static synthetic access$500(Lcom/hozonauto/adas/view/AlarmView;)Lcom/hozonauto/adas/AlarmBean;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    return-object p0
.end method

.method static synthetic access$600(Lcom/hozonauto/adas/view/AlarmView;)Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    return-object p0
.end method

.method static synthetic access$700(Lcom/hozonauto/adas/view/AlarmView;)Lcom/hozonauto/commonbase/utils/WeakHandler;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/hozonauto/adas/view/AlarmView;->mCountHandler:Lcom/hozonauto/commonbase/utils/WeakHandler;

    return-object p0
.end method

.method private bottomViewShow()V
    .registers 6

    .line 355
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmCenterRl:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 356
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmBottomRl:Landroid/widget/RelativeLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 357
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    iget-object v0, v0, Lcom/hozonauto/adas/AlarmBean;->text:Ljava/lang/String;

    invoke-static {v0}, Lcom/hozonauto/commonbase/res/utils/StringUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 358
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmText:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    iget-object v2, v2, Lcom/hozonauto/adas/AlarmBean;->text:Ljava/lang/String;

    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "string"

    invoke-virtual {v1, v2, v4, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 360
    :cond_3c
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    invoke-direct {p0, v0}, Lcom/hozonauto/adas/view/AlarmView;->updateIcon(Lcom/hozonauto/adas/AlarmBean;)V

    .line 361
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "bottomViewShow  mSrCarCardShow"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/hozonauto/adas/view/AlarmView;->mSrCarCardShow:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "  isMapFullScreenEnable"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isMapFullScreenEnable()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " expand"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->getInstance()Lcom/hozonauto/maplibs/navi/manager/CardShowManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->isNeedShowIconInStatusBarWhenExpand()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Intelli_AlarmView"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 362
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isMapFullScreenEnable()Z

    move-result v0

    if-eqz v0, :cond_7f

    iget-boolean v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mSrCarCardShow:Z

    if-eqz v0, :cond_89

    :cond_7f
    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->getInstance()Lcom/hozonauto/maplibs/navi/manager/CardShowManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->isNeedShowIconInStatusBarWhenExpand()Z

    move-result v0

    if-eqz v0, :cond_8c

    .line 363
    :cond_89
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AlarmView;->sendToStatusBar()V

    :cond_8c
    return-void
.end method

.method private centerViewShow()V
    .registers 8

    .line 336
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmBottomRl:Landroid/widget/RelativeLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 337
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmCenterRl:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 338
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v3, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    iget-object v3, v3, Lcom/hozonauto/adas/AlarmBean;->img:Ljava/lang/String;

    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "drawable"

    invoke-virtual {v0, v3, v5, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 339
    iget-object v3, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object v3, v3, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmCenterImage:Landroid/widget/ImageView;

    invoke-virtual {v3, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 340
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    iget-object v0, v0, Lcom/hozonauto/adas/AlarmBean;->title:Ljava/lang/String;

    invoke-static {v0}, Lcom/hozonauto/commonbase/res/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const-string v3, "string"

    if-eqz v0, :cond_46

    .line 341
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmCenterTitle:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_6c

    .line 343
    :cond_46
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmCenterTitle:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 344
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmCenterTitle:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    iget-object v5, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    iget-object v5, v5, Lcom/hozonauto/adas/AlarmBean;->title:Ljava/lang/String;

    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v6

    invoke-virtual {v6}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v3, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(I)V

    .line 346
    :goto_6c
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmCenterText:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    iget-object v5, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    iget-object v5, v5, Lcom/hozonauto/adas/AlarmBean;->text:Ljava/lang/String;

    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v6

    invoke-virtual {v6}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v3, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(I)V

    .line 347
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmMask:Landroid/view/View;

    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v3

    if-eqz v3, :cond_96

    goto :goto_97

    :cond_96
    move v1, v2

    :goto_97
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 348
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "centerViewShow  mSrCarCardShow"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/hozonauto/adas/view/AlarmView;->mSrCarCardShow:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "  isMapFullScreenEnable"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isMapFullScreenEnable()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " expand"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->getInstance()Lcom/hozonauto/maplibs/navi/manager/CardShowManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->isNeedShowIconInStatusBarWhenExpand()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Intelli_AlarmView"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 349
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isMapFullScreenEnable()Z

    move-result v0

    if-eqz v0, :cond_d8

    iget-boolean v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mSrCarCardShow:Z

    if-eqz v0, :cond_e2

    :cond_d8
    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->getInstance()Lcom/hozonauto/maplibs/navi/manager/CardShowManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->isNeedShowIconInStatusBarWhenExpand()Z

    move-result v0

    if-eqz v0, :cond_e5

    .line 350
    :cond_e2
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AlarmView;->sendToStatusBar()V

    :cond_e5
    return-void
.end method

.method private clearDirectionSignalAnimate()V
    .registers 3

    .line 449
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AlarmView;->stopDrawable()V

    .line 450
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmImage:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method private countDownShow()V
    .registers 3

    .line 270
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    iget v0, v0, Lcom/hozonauto/adas/AlarmBean;->time:I

    if-nez v0, :cond_7

    return-void

    .line 273
    :cond_7
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 274
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->adasAlarmRightBtn:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 276
    :cond_15
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    iget v0, v0, Lcom/hozonauto/adas/AlarmBean;->time:I

    iput v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mCounter:I

    .line 277
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mCountHandler:Lcom/hozonauto/commonbase/utils/WeakHandler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/utils/WeakHandler;->sendEmptyMessage(I)Z

    return-void
.end method

.method private delayedShowMapFull()V
    .registers 4

    .line 238
    new-instance v0, Lcom/hozonauto/adas/view/AlarmView$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/adas/view/AlarmView$1;-><init>(Lcom/hozonauto/adas/view/AlarmView;)V

    const-wide/16 v1, 0x12c

    invoke-static {v0, v1, v2}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;J)V

    return-void
.end method

.method private desktopAction()V
    .registers 5

    .line 150
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, 0x1

    const-string v2, "primaryShowing"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 151
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "secondaryShowing"

    invoke-static {v2, v3, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    .line 153
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "desktopAction--primaryShowing\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " secondaryShowing\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Intelli_AlarmView"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v0, :cond_50

    if-nez v1, :cond_50

    .line 155
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "com.hozonauto.primaryshow"

    .line 156
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 157
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    :cond_50
    return-void
.end method

.method private hideAlarmView()V
    .registers 3

    .line 454
    invoke-virtual {p0}, Lcom/hozonauto/adas/view/AlarmView;->cancelAnimator()V

    const/16 v0, 0x8

    .line 455
    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 456
    iget-object v1, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object v1, v1, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmMask:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 457
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmHelper:Lcom/hozonauto/adas/AlarmHelper;

    if-eqz v0, :cond_16

    .line 458
    invoke-virtual {v0}, Lcom/hozonauto/adas/AlarmHelper;->hideView()V

    .line 460
    :cond_16
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mCountHandler:Lcom/hozonauto/commonbase/utils/WeakHandler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/utils/WeakHandler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method

.method public static hideWarnTips(Landroid/content/Context;)V
    .registers 3

    const-string v0, "Intelli_AlarmView"

    const-string v1, "hideWarnTips--"

    .line 405
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 406
    invoke-static {p0}, Lcom/hozonauto/widget/tips/HzSystemTips;->hideWarnTips(Landroid/content/Context;)V

    return-void
.end method

.method private initView(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const-string p2, "layout_inflater"

    .line 96
    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    .line 97
    sget p2, Lcom/hozonauto/adas/R$layout;->adas_alrm_view:I

    const/4 v0, 0x1

    invoke-virtual {p1, p2, p0, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 98
    invoke-static {p0}, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->bind(Landroid/view/View;)Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    .line 99
    new-instance p1, Landroid/view/ViewGroup$LayoutParams;

    const/4 p2, -0x1

    invoke-direct {p1, p2, p2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 100
    new-instance p1, Lcom/hozonauto/adas/AlarmHelper;

    invoke-direct {p1}, Lcom/hozonauto/adas/AlarmHelper;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmHelper:Lcom/hozonauto/adas/AlarmHelper;

    .line 101
    invoke-static {}, Lcom/hozonauto/commonbase/split/SplitUtil;->isSrCarCardStatus()Z

    move-result p1

    .line 102
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "initView mIsMapFullScreen"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "Intelli_AlarmView"

    invoke-static {v0, p2}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    iput-boolean p1, p0, Lcom/hozonauto/adas/view/AlarmView;->mSrCarCardShow:Z

    .line 104
    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->getInstance()Lcom/hozonauto/maplibs/navi/manager/CardShowManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->ismIsExpandStatus()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/hozonauto/adas/view/AlarmView;->updateAlarmViewWithExpandStatus(Z)V

    return-void
.end method

.method private isShowCurView()Z
    .registers 3

    .line 227
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    iget v0, v0, Lcom/hozonauto/adas/AlarmBean;->buttonType:I

    const/16 v1, 0x8

    if-eq v0, v1, :cond_12

    const/16 v1, 0xb

    if-eq v0, v1, :cond_12

    const/16 v1, 0xd

    if-eq v0, v1, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    return v0
.end method

.method private rightBtnShow()V
    .registers 6

    .line 256
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    if-eqz v0, :cond_68

    iget-object v0, v0, Lcom/hozonauto/adas/AlarmBean;->textSpan:Lcom/hozonauto/adas/AlarmTextBean;

    if-nez v0, :cond_9

    goto :goto_68

    .line 259
    :cond_9
    iget-object v0, v0, Lcom/hozonauto/adas/AlarmTextBean;->text:Ljava/lang/String;

    invoke-static {v0}, Lcom/hozonauto/commonbase/res/utils/StringUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_34

    .line 260
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->adasAlarmRightBtn:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    iget-object v2, v2, Lcom/hozonauto/adas/AlarmBean;->textSpan:Lcom/hozonauto/adas/AlarmTextBean;

    iget-object v2, v2, Lcom/hozonauto/adas/AlarmTextBean;->text:Ljava/lang/String;

    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "string"

    invoke-virtual {v1, v2, v4, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 262
    :cond_34
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    iget-object v1, v1, Lcom/hozonauto/adas/AlarmBean;->textSpan:Lcom/hozonauto/adas/AlarmTextBean;

    iget-object v1, v1, Lcom/hozonauto/adas/AlarmTextBean;->backgroundColor:Ljava/lang/String;

    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "drawable"

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 263
    iget-object v1, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object v1, v1, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->adasAlarmRightBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 264
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    iget-object v0, v0, Lcom/hozonauto/adas/AlarmBean;->textSpan:Lcom/hozonauto/adas/AlarmTextBean;

    iget-boolean v0, v0, Lcom/hozonauto/adas/AlarmTextBean;->clickable:Z

    if-eqz v0, :cond_68

    .line 265
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->adasAlarmRightBtn:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AlarmView;->mOnClickListener:Lcom/hozonauto/commonbase/utils/NeOnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_68
    :goto_68
    return-void
.end method

.method private sendToStatusBar()V
    .registers 9

    .line 369
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    iget-object v0, v0, Lcom/hozonauto/adas/AlarmBean;->text:Ljava/lang/String;

    invoke-static {v0}, Lcom/hozonauto/commonbase/res/utils/StringUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6b

    .line 370
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    iget-object v1, v1, Lcom/hozonauto/adas/AlarmBean;->text:Ljava/lang/String;

    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "string"

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 371
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 372
    iget-object v1, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    iget-object v1, v1, Lcom/hozonauto/adas/AlarmBean;->title:Ljava/lang/String;

    invoke-static {v1}, Lcom/hozonauto/commonbase/res/utils/StringUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6d

    .line 373
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    iget-object v2, v2, Lcom/hozonauto/adas/AlarmBean;->title:Ljava/lang/String;

    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 374
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 375
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_6d

    :cond_6b
    const-string v0, ""

    .line 379
    :cond_6d
    :goto_6d
    iget-object v1, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    iget-object v1, v1, Lcom/hozonauto/adas/AlarmBean;->img:Ljava/lang/String;

    .line 380
    invoke-static {}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->getInstance()Lcom/hozonauto/adas/IntelligenceDrivingManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->getNNPStatus()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_8a

    iget-object v2, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    iget-object v2, v2, Lcom/hozonauto/adas/AlarmBean;->imgNnp:Ljava/lang/String;

    invoke-static {v2}, Lcom/hozonauto/commonbase/res/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_8a

    .line 381
    iget-object v1, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    iget-object v1, v1, Lcom/hozonauto/adas/AlarmBean;->imgNnp:Ljava/lang/String;

    :cond_8a
    const-string v2, "icon_pop_take_over_the_vehicle_big_red"

    .line 383
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_94

    const-string v1, "icon_pop_take_over_the_vehicle_big_red_small"

    .line 386
    :cond_94
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "drawable"

    invoke-virtual {v2, v1, v5, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 387
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "_comfort_night"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v7

    invoke-virtual {v7}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v6, v5, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    .line 388
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "updateIcon:resID="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " nightResID="

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " imageUrl="

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "Intelli_AlarmView"

    invoke-static {v4, v2}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 389
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v4, -0x1

    invoke-static {v2, v1, v0, v4, v3}, Lcom/hozonauto/adas/view/AlarmView;->showStatusWarnTips(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;II)V

    return-void
.end method

.method public static setTextSizeBodySmall(Landroid/widget/TextView;)V
    .registers 4

    if-nez p0, :cond_3

    return-void

    :cond_3
    const/4 v0, 0x0

    .line 571
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozonauto/adas/R$dimen;->body_small:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    invoke-virtual {p0, v0, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    return-void
.end method

.method private showMapFullScreenAlarmView()V
    .registers 3

    .line 231
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isMapFullScreenEnable()Z

    move-result v0

    if-eqz v0, :cond_18

    iget-boolean v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mSrCarCardShow:Z

    if-nez v0, :cond_18

    .line 232
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmHelper:Lcom/hozonauto/adas/AlarmHelper;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    invoke-virtual {v0, v1}, Lcom/hozonauto/adas/AlarmHelper;->showMapFullScreenAlarmView(Lcom/hozonauto/adas/AlarmBean;)V

    const-string v0, "Intelli_AlarmView"

    const-string v1, "showMapFullScreenAlarmView"

    .line 233
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_18
    return-void
.end method

.method private showMapFullScreenBgAlarmView()V
    .registers 3

    .line 248
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmHelper:Lcom/hozonauto/adas/AlarmHelper;

    iget-object v1, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    invoke-virtual {v0, v1}, Lcom/hozonauto/adas/AlarmHelper;->showMapFullScreenBgAlarmView(Lcom/hozonauto/adas/AlarmBean;)V

    const-string v0, "Intelli_AlarmView"

    const-string v1, "showMapFullScreenBgAlarmView"

    .line 249
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static showStatusWarnTips(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;II)V
    .registers 7

    .line 400
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "showWarnTips--imageUrl:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " message:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " duration:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " type:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Intelli_AlarmView"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 401
    invoke-static {p0, p1, p2, p3, p4}, Lcom/hozonauto/widget/tips/HzSystemTips;->showWarnTips(Landroid/content/Context;Ljava/lang/Object;Ljava/lang/String;II)V

    return-void
.end method

.method private stopDrawable()V
    .registers 6

    .line 491
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mDrawables:[Lcom/github/penfeizhou/animation/webp/WebPDrawable;

    if-nez v0, :cond_5

    return-void

    .line 494
    :cond_5
    array-length v1, v0

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_19

    aget-object v3, v0, v2

    if-eqz v3, :cond_16

    .line 495
    invoke-virtual {v3}, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->isRunning()Z

    move-result v4

    if-eqz v4, :cond_16

    .line 496
    invoke-virtual {v3}, Lcom/github/penfeizhou/animation/FrameAnimationDrawable;->stop()V

    :cond_16
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_19
    return-void
.end method

.method private updateAlarmFullBg()V
    .registers 5

    .line 219
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    if-eqz v0, :cond_2d

    iget v1, p0, Lcom/hozonauto/adas/view/AlarmView;->mBackgroundType:I

    if-eqz v1, :cond_2d

    .line 220
    iget-object v0, v0, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmFullBg:Landroid/widget/ImageView;

    invoke-static {}, Lcom/hozonauto/commonbase/utils/ResUtil;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/adas/view/AlarmView;->mBackgroundType:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_1d

    iget-boolean v2, p0, Lcom/hozonauto/adas/view/AlarmView;->mIsExpand:Z

    if-eqz v2, :cond_1a

    sget v2, Lcom/hozonauto/adas/R$drawable;->battery_thermal_diffusion_bg_round:I

    goto :goto_26

    :cond_1a
    sget v2, Lcom/hozonauto/adas/R$drawable;->battery_thermal_diffusion_bg_round_small:I

    goto :goto_26

    :cond_1d
    iget-boolean v2, p0, Lcom/hozonauto/adas/view/AlarmView;->mIsExpand:Z

    if-eqz v2, :cond_24

    sget v2, Lcom/hozonauto/adas/R$drawable;->adas_alarm_blue_bg:I

    goto :goto_26

    :cond_24
    sget v2, Lcom/hozonauto/adas/R$drawable;->adas_alarm_blue_bg_small:I

    :goto_26
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_2d
    return-void
.end method

.method private updateIcon(Lcom/hozonauto/adas/AlarmBean;)V
    .registers 6

    if-nez p1, :cond_3

    return-void

    .line 413
    :cond_3
    iget-object v0, p1, Lcom/hozonauto/adas/AlarmBean;->img:Ljava/lang/String;

    invoke-static {v0}, Lcom/hozonauto/commonbase/res/utils/StringUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4d

    .line 414
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AlarmView;->clearDirectionSignalAnimate()V

    .line 415
    iget v0, p1, Lcom/hozonauto/adas/AlarmBean;->id:I

    .line 431
    iget-object v0, p1, Lcom/hozonauto/adas/AlarmBean;->img:Ljava/lang/String;

    .line 432
    invoke-static {}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->getInstance()Lcom/hozonauto/adas/IntelligenceDrivingManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->getNNPStatus()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_27

    iget-object v1, p1, Lcom/hozonauto/adas/AlarmBean;->imgNnp:Ljava/lang/String;

    invoke-static {v1}, Lcom/hozonauto/commonbase/res/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_27

    .line 433
    iget-object v0, p1, Lcom/hozonauto/adas/AlarmBean;->imgNnp:Ljava/lang/String;

    .line 435
    :cond_27
    iget-object p1, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmImage:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 436
    iget-object p1, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmImage:Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 437
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "drawable"

    .line 436
    invoke-virtual {v1, v0, v3, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_56

    .line 441
    :cond_4d
    iget-object p1, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmImage:Landroid/widget/ImageView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_56
    return-void
.end method

.method private updateShow()V
    .registers 6

    .line 162
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AlarmView;->hideAlarmView()V

    .line 163
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    iget v0, v0, Lcom/hozonauto/adas/AlarmBean;->id:I

    const/16 v1, 0xff

    if-ne v0, v1, :cond_19

    .line 164
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isMapFullScreenEnable()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 165
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/adas/view/AlarmView;->hideWarnTips(Landroid/content/Context;)V

    :cond_18
    return-void

    .line 169
    :cond_19
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AlarmView;->isShowCurView()Z

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz v0, :cond_24

    move v0, v1

    goto :goto_25

    :cond_24
    move v0, v2

    :goto_25
    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 170
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    iget v0, v0, Lcom/hozonauto/adas/AlarmBean;->backgroundType:I

    const/4 v3, 0x2

    if-eq v0, v3, :cond_3e

    const/4 v3, 0x4

    if-ne v0, v3, :cond_33

    goto :goto_3e

    .line 190
    :cond_33
    invoke-virtual {p0}, Lcom/hozonauto/adas/view/AlarmView;->cancelAnimator()V

    .line 191
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmFullBg:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_8c

    .line 171
    :cond_3e
    :goto_3e
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AlarmView;->desktopAction()V

    .line 172
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    if-eqz v0, :cond_4b

    .line 173
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AlarmView;->showMapFullScreenBgAlarmView()V

    goto :goto_8c

    .line 175
    :cond_4b
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmFullBg:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 176
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    iget v0, v0, Lcom/hozonauto/adas/AlarmBean;->backgroundType:I

    iput v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mBackgroundType:I

    .line 177
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AlarmView;->updateAlarmFullBg()V

    .line 178
    invoke-virtual {p0}, Lcom/hozonauto/adas/view/AlarmView;->getBgAnimation()Landroid/animation/ObjectAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 180
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isMapFullScreenEnable()Z

    move-result v0

    if-eqz v0, :cond_89

    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->getInstance()Lcom/hozonauto/maplibs/navi/manager/CardShowManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->isNeedShowIconInStatusBarWhenExpand()Z

    move-result v0

    if-eqz v0, :cond_89

    .line 181
    new-instance v0, Lcom/hozonauto/commonbase/bean/SwitchPosBean;

    invoke-direct {v0, v1}, Lcom/hozonauto/commonbase/bean/SwitchPosBean;-><init>(I)V

    .line 182
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v3

    invoke-virtual {v3, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    const-string v0, "Intelli_AlarmView"

    const-string v3, "onSRCarCardShow SwitchPos"

    .line 183
    invoke-static {v0, v3}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 184
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AlarmView;->delayedShowMapFull()V

    goto :goto_8c

    .line 186
    :cond_89
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AlarmView;->delayedShowMapFull()V

    .line 193
    :goto_8c
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    iget v3, v0, Lcom/hozonauto/adas/AlarmBean;->buttonType:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_97

    .line 195
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AlarmView;->centerViewShow()V

    goto :goto_d3

    :cond_97
    if-ne v3, v2, :cond_9f

    .line 198
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmHelper:Lcom/hozonauto/adas/AlarmHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/AlarmHelper;->showDialogAlarmView()V

    goto :goto_d3

    :cond_9f
    const/16 v4, 0xb

    if-ne v3, v4, :cond_a9

    .line 201
    iget-object v1, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmHelper:Lcom/hozonauto/adas/AlarmHelper;

    invoke-virtual {v1, v0}, Lcom/hozonauto/adas/AlarmHelper;->showFullScreenAlarmView(Lcom/hozonauto/adas/AlarmBean;)V

    goto :goto_d3

    :cond_a9
    const/16 v4, 0xd

    if-ne v3, v4, :cond_b3

    .line 204
    iget-object v1, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmHelper:Lcom/hozonauto/adas/AlarmHelper;

    invoke-virtual {v1, v0}, Lcom/hozonauto/adas/AlarmHelper;->showAdasDialogView(Lcom/hozonauto/adas/AlarmBean;)V

    goto :goto_d3

    .line 207
    :cond_b3
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AlarmView;->bottomViewShow()V

    .line 208
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    iget v0, v0, Lcom/hozonauto/adas/AlarmBean;->buttonType:I

    const/16 v3, 0xa

    if-ne v0, v3, :cond_cc

    .line 209
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->adasAlarmRightBtn:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 210
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AlarmView;->rightBtnShow()V

    .line 211
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AlarmView;->countDownShow()V

    goto :goto_d3

    .line 213
    :cond_cc
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->adasAlarmRightBtn:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_d3
    return-void
.end method


# virtual methods
.method public cancelAnimator()V
    .registers 2

    .line 482
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mAnimatorAlpha:Landroid/animation/ObjectAnimator;

    if-eqz v0, :cond_12

    .line 483
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 484
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mAnimatorAlpha:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->cancel()V

    :cond_f
    const/4 v0, 0x0

    .line 486
    iput-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mAnimatorAlpha:Landroid/animation/ObjectAnimator;

    :cond_12
    return-void
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 58
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/RelativeLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public getBgAnimation()Landroid/animation/ObjectAnimator;
    .registers 4

    .line 472
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mAnimatorAlpha:Landroid/animation/ObjectAnimator;

    if-nez v0, :cond_21

    const/4 v0, 0x3

    new-array v0, v0, [F

    .line 473
    fill-array-data v0, :array_24

    .line 474
    iget-object v1, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object v1, v1, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmFullBg:Landroid/widget/ImageView;

    const-string v2, "alpha"

    invoke-static {v1, v2, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mAnimatorAlpha:Landroid/animation/ObjectAnimator;

    const-wide/16 v1, 0x4b0

    .line 475
    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 476
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mAnimatorAlpha:Landroid/animation/ObjectAnimator;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    .line 478
    :cond_21
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mAnimatorAlpha:Landroid/animation/ObjectAnimator;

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

    .line 58
    invoke-super {p0}, Landroid/widget/RelativeLayout;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    return-object v0
.end method

.method protected onAttachedToWindow()V
    .registers 1

    .line 516
    invoke-super {p0}, Landroid/widget/RelativeLayout;->onAttachedToWindow()V

    .line 517
    invoke-static {p0}, Lcom/hozonauto/commonbase/split/SplitUtil;->addSrCarStateListener(Lcom/hozonauto/commonbase/split/SplitUtil$ISRCarCardListener;)V

    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 6

    .line 536
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 537
    iget-object p1, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    if-nez p1, :cond_8

    return-void

    .line 540
    :cond_8
    iget-object p1, p1, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmMask:Landroid/view/View;

    invoke-static {}, Lcom/hozonauto/commonbase/utils/ResUtil;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozonauto/adas/R$drawable;->adas_alarm_mask_bg:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 541
    iget-object p1, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmBottomRl:Landroid/widget/RelativeLayout;

    invoke-static {}, Lcom/hozonauto/commonbase/utils/ResUtil;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozonauto/adas/R$drawable;->adas_bottom_alarm_bg:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 542
    iget-object p1, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmCenterRl:Landroid/widget/LinearLayout;

    invoke-static {}, Lcom/hozonauto/commonbase/utils/ResUtil;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozonauto/adas/R$drawable;->adas_center_alarm_bg:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 544
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result p1

    if-eqz p1, :cond_6a

    .line 545
    iget-object p1, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmBottomRl:Landroid/widget/RelativeLayout;

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozonauto/adas/R$dimen;->px_16:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iget-object v1, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object v1, v1, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmBottomRl:Landroid/widget/RelativeLayout;

    invoke-virtual {v1}, Landroid/widget/RelativeLayout;->getPaddingTop()I

    move-result v1

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozonauto/adas/R$dimen;->dp_18:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iget-object v3, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object v3, v3, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmBottomRl:Landroid/widget/RelativeLayout;

    invoke-virtual {v3}, Landroid/widget/RelativeLayout;->getPaddingBottom()I

    move-result v3

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/widget/RelativeLayout;->setPadding(IIII)V

    .line 548
    :cond_6a
    iget-object p1, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmCenterTitle:Landroid/widget/TextView;

    sget v0, Lcom/hozonauto/adas/R$color;->function_color_error_text_default:I

    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ResUtil;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 549
    iget-object p1, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmCenterText:Landroid/widget/TextView;

    sget v0, Lcom/hozonauto/adas/R$color;->neutral_color_text_primary:I

    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ResUtil;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 550
    iget-object p1, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmText:Landroid/widget/TextView;

    sget v0, Lcom/hozonauto/adas/R$color;->neutral_color_text_primary:I

    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/ResUtil;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 553
    iget-object p1, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmBottomRl:Landroid/widget/RelativeLayout;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result p1

    if-nez p1, :cond_a0

    .line 554
    iget-object p1, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    invoke-direct {p0, p1}, Lcom/hozonauto/adas/view/AlarmView;->updateIcon(Lcom/hozonauto/adas/AlarmBean;)V

    .line 556
    :cond_a0
    iget-object p1, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmCenterRl:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p1

    if-nez p1, :cond_d3

    iget-object p1, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    if-eqz p1, :cond_d3

    iget-object p1, p1, Lcom/hozonauto/adas/AlarmBean;->img:Ljava/lang/String;

    if-eqz p1, :cond_d3

    .line 557
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    iget-object v0, v0, Lcom/hozonauto/adas/AlarmBean;->img:Ljava/lang/String;

    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "drawable"

    invoke-virtual {p1, v0, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 558
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmCenterImage:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 561
    :cond_d3
    iget-object p1, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmCenterTitle:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AlarmView;->setTextSizeBodySmall(Landroid/widget/TextView;)V

    .line 562
    iget-object p1, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmCenterText:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AlarmView;->setTextSizeBodySmall(Landroid/widget/TextView;)V

    .line 563
    iget-object p1, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmText:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AlarmView;->setTextSizeBodySmall(Landroid/widget/TextView;)V

    .line 564
    iget-object p1, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->adasAlarmRightBtn:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/hozonauto/adas/view/AlarmView;->setTextSizeBodySmall(Landroid/widget/TextView;)V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 1

    .line 503
    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    .line 504
    invoke-virtual {p0}, Lcom/hozonauto/adas/view/AlarmView;->cancelAnimator()V

    .line 505
    invoke-static {p0}, Lcom/hozonauto/commonbase/split/SplitUtil;->removeSrCarStateListener(Lcom/hozonauto/commonbase/split/SplitUtil$ISRCarCardListener;)V

    return-void
.end method

.method public onSRCarCardShow(Z)V
    .registers 4

    .line 123
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isMapFullScreenEnable()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 126
    :cond_7
    iget-boolean v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mSrCarCardShow:Z

    if-eq v0, p1, :cond_3f

    if-nez p1, :cond_20

    .line 128
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    if-eqz v0, :cond_1a

    iget v0, v0, Lcom/hozonauto/adas/AlarmBean;->id:I

    const/16 v1, 0xff

    if-eq v0, v1, :cond_1a

    .line 129
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AlarmView;->sendToStatusBar()V

    .line 131
    :cond_1a
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmHelper:Lcom/hozonauto/adas/AlarmHelper;

    invoke-virtual {v0}, Lcom/hozonauto/adas/AlarmHelper;->hideFaultDialogView()V

    goto :goto_27

    .line 133
    :cond_20
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/adas/view/AlarmView;->hideWarnTips(Landroid/content/Context;)V

    .line 135
    :goto_27
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onSRCarCardShow mSrCarCardShow"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Intelli_AlarmView"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 136
    iput-boolean p1, p0, Lcom/hozonauto/adas/view/AlarmView;->mSrCarCardShow:Z

    :cond_3f
    return-void
.end method

.method public showAdasFaultDetailDialog()V
    .registers 2

    .line 509
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmHelper:Lcom/hozonauto/adas/AlarmHelper;

    if-eqz v0, :cond_7

    .line 510
    invoke-virtual {v0}, Lcom/hozonauto/adas/AlarmHelper;->showDetailDialogAlarmView()V

    :cond_7
    return-void
.end method

.method public showAlarmView(Lcom/hozonauto/adas/AlarmBean;)V
    .registers 4

    const-string v0, "Intelli_AlarmView"

    if-nez p1, :cond_a

    const-string p1, "alarmBean is null"

    .line 109
    invoke-static {v0, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 112
    :cond_a
    invoke-virtual {p1}, Lcom/hozonauto/adas/AlarmBean;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 113
    iput-object p1, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmBean:Lcom/hozonauto/adas/AlarmBean;

    .line 114
    iget-object p1, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmRunnable:Lcom/hozonauto/adas/view/AlarmView$AlarmRunnable;

    if-nez p1, :cond_1f

    .line 115
    new-instance p1, Lcom/hozonauto/adas/view/AlarmView$AlarmRunnable;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/hozonauto/adas/view/AlarmView$AlarmRunnable;-><init>(Lcom/hozonauto/adas/view/AlarmView;Lcom/hozonauto/adas/view/AlarmView$1;)V

    iput-object p1, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmRunnable:Lcom/hozonauto/adas/view/AlarmView$AlarmRunnable;

    .line 117
    :cond_1f
    iget-object p1, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmRunnable:Lcom/hozonauto/adas/view/AlarmView$AlarmRunnable;

    invoke-static {p1}, Lcom/hozonauto/commonbase/task/TaskProxy;->cancel(Ljava/lang/Runnable;)V

    .line 118
    iget-object p1, p0, Lcom/hozonauto/adas/view/AlarmView;->mAlarmRunnable:Lcom/hozonauto/adas/view/AlarmView$AlarmRunnable;

    invoke-static {p1}, Lcom/hozonauto/commonbase/task/TaskProxy;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method public updateAlarmViewWithExpandStatus(Z)V
    .registers 4

    .line 524
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 527
    :cond_7
    iput-boolean p1, p0, Lcom/hozonauto/adas/view/AlarmView;->mIsExpand:Z

    .line 528
    iget-object v0, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object v0, v0, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmBottomRl:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 529
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    if-eqz p1, :cond_1c

    sget p1, Lcom/hozonauto/adas/R$dimen;->adas_fault_public_0:I

    goto :goto_1e

    :cond_1c
    sget p1, Lcom/hozonauto/adas/R$dimen;->px_58:I

    :goto_1e
    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    float-to-int p1, p1

    iput p1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 530
    iget-object p1, p0, Lcom/hozonauto/adas/view/AlarmView;->mBinding:Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;

    iget-object p1, p1, Lcom/hozonauto/adas/databinding/AdasAlrmViewBinding;->alarmBottomRl:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 531
    invoke-direct {p0}, Lcom/hozonauto/adas/view/AlarmView;->updateAlarmFullBg()V

    return-void
.end method
