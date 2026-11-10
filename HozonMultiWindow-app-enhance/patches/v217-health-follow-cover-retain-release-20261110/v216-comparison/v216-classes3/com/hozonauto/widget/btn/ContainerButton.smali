.class public Lcom/hozonauto/widget/btn/ContainerButton;
.super Landroid/widget/LinearLayout;
.source "ContainerButton.java"


# annotations
.annotation build Landroidx/annotation/Keep;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/widget/btn/ContainerButton$ICountDownCallBack;
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field public static TAG:Ljava/lang/String; = "ContainerButton"


# instance fields
.field bgEndColor:I

.field bgStartColor:I

.field private configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

.field private contentPadding:I

.field private context:Landroid/content/Context;

.field cornerRadius:I

.field private countDownTimer:Landroid/os/CountDownTimer;

.field private fontSize:F

.field private isSingleLine:Z

.field private lRPadding:I

.field private mBackgroudLayout:Landroid/widget/LinearLayout;

.field private mBgColorId:I

.field private mBgResId:I

.field private mBtnStyle:I

.field private mBtnText:Ljava/lang/String;

.field private mBtnTextSize:F

.field private mBtnType:I

.field private mClickable:Z

.field private mContentDescription:Ljava/lang/String;

.field private mContentLayout:Landroid/widget/LinearLayout;

.field private mContentRootLayout:Landroid/widget/FrameLayout;

.field private mCountDownCallback:Lcom/hozonauto/widget/btn/ContainerButton$ICountDownCallBack;

.field private mCountDownText:Landroid/widget/TextView;

.field private mCountDownTime:I

.field public mIsInDialog:Z

.field private mLeftBtnIcon:Landroid/widget/ImageView;

.field private mLeftIcon:I

.field private mLoadingIcon:Lcom/hozonauto/widget/btn/CircleLoadingIcon;

.field private mLrPadding:I

.field private mShadowBotHeight:I

.field private mShadowColor:I

.field private mShadowLayout:Landroid/widget/LinearLayout;

.field private mShadowLeftHeight:I

.field private mShadowRightHeight:I

.field private mShowLoading:Z

.field private mStatus:I

.field private mTvBtnText:Landroid/widget/TextView;

.field private mTypeface:Landroid/graphics/Typeface;

.field private maxWidth:I

.field private maxlineNum:I

.field private minWidth:I

.field private moveRefreshed:Z

.field strokeColor:I

.field strokeWidth:I

.field textColor:I


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    const/4 v0, 0x0

    .line 101
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/btn/ContainerButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "context",
            "attrs"
        }
    .end annotation

    const/4 v0, 0x0

    .line 105
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/widget/btn/ContainerButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 6
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "attrs",
            "defStyleAttr"
        }
    .end annotation

    .line 109
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, 0x1

    .line 84
    iput-boolean p3, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mClickable:Z

    .line 85
    iput p3, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mStatus:I

    const-string v0, ""

    .line 86
    iput-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mContentDescription:Ljava/lang/String;

    const/4 v0, 0x0

    .line 88
    iput-boolean v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mIsInDialog:Z

    .line 91
    iput p3, p0, Lcom/hozonauto/widget/btn/ContainerButton;->maxlineNum:I

    .line 92
    iput v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->maxWidth:I

    const/4 v1, -0x1

    .line 94
    iput v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBgResId:I

    .line 96
    iput v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBgColorId:I

    .line 398
    iput v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mLrPadding:I

    .line 711
    iput-boolean p3, p0, Lcom/hozonauto/widget/btn/ContainerButton;->isSingleLine:Z

    .line 1079
    iput v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->bgStartColor:I

    .line 1080
    iput v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->bgEndColor:I

    .line 1081
    iput v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->cornerRadius:I

    .line 1082
    iput v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->strokeWidth:I

    .line 1083
    iput v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->strokeColor:I

    .line 1084
    iput v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->textColor:I

    .line 1188
    iput-boolean v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->moveRefreshed:Z

    .line 110
    iput-object p1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->context:Landroid/content/Context;

    .line 111
    new-instance p1, Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p3

    invoke-direct {p1, p3}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;-><init>(Landroid/content/res/Configuration;)V

    iput-object p1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    .line 112
    invoke-direct {p0, p2}, Lcom/hozonauto/widget/btn/ContainerButton;->initAttrs(Landroid/util/AttributeSet;)V

    .line 113
    invoke-direct {p0}, Lcom/hozonauto/widget/btn/ContainerButton;->initView()V

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/widget/btn/ContainerButton;)Landroid/widget/TextView;
    .registers 1

    .line 57
    iget-object p0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mCountDownText:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/hozonauto/widget/btn/ContainerButton;)V
    .registers 1

    .line 57
    invoke-direct {p0}, Lcom/hozonauto/widget/btn/ContainerButton;->setBtnAppearance()V

    return-void
.end method

.method static synthetic access$200(Lcom/hozonauto/widget/btn/ContainerButton;)Lcom/hozonauto/widget/btn/ContainerButton$ICountDownCallBack;
    .registers 1

    .line 57
    iget-object p0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mCountDownCallback:Lcom/hozonauto/widget/btn/ContainerButton$ICountDownCallBack;

    return-object p0
.end method

.method static synthetic access$300(Lcom/hozonauto/widget/btn/ContainerButton;)Landroid/content/Context;
    .registers 1

    .line 57
    iget-object p0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->context:Landroid/content/Context;

    return-object p0
.end method

.method private addBtnIcon()V
    .registers 6

    .line 635
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mLeftBtnIcon:Landroid/widget/ImageView;

    const/4 v1, 0x0

    if-nez v0, :cond_46

    .line 636
    new-instance v0, Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->context:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mLeftBtnIcon:Landroid/widget/ImageView;

    .line 637
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$dimen;->px_12:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v2

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/hozon/R$dimen;->px_12:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v3

    invoke-direct {v0, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 639
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$dimen;->px_4:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 641
    iget-object v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mLeftBtnIcon:Landroid/widget/ImageView;

    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 642
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mLeftBtnIcon:Landroid/widget/ImageView;

    sget-object v2, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 643
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mContentLayout:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mLeftBtnIcon:Landroid/widget/ImageView;

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    .line 646
    :cond_46
    iget v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mLeftIcon:I

    if-eqz v0, :cond_5e

    .line 647
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mLeftBtnIcon:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 648
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mLeftBtnIcon:Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mLeftIcon:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_5e
    return-void
.end method

.method private addBtnText()V
    .registers 5

    .line 714
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    .line 715
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 716
    iget-object v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 717
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBtnText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 718
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTypeface:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 719
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    sget v1, Lcom/hozon/R$style;->HozonTheme_TextAppearance_Button_Medium_Regular:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextAppearance(I)V

    .line 720
    sget v0, Lcom/hozon/R$color;->shadow_color_on_brand:I

    const/4 v1, 0x2

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/widget/btn/ContainerButton;->setBtnTextShadow(II)V

    .line 721
    invoke-direct {p0}, Lcom/hozonauto/widget/btn/ContainerButton;->setBtnTextColor()V

    .line 722
    iget v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBtnTextSize:F

    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    const/4 v2, 0x0

    if-lez v1, :cond_48

    .line 723
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->fontScale:F

    mul-float/2addr v0, v1

    invoke-direct {p0, v2, v0}, Lcom/hozonauto/widget/btn/ContainerButton;->setBtnAndCountDownTextSize(IF)V

    .line 725
    :cond_48
    invoke-virtual {p0, v2}, Lcom/hozonauto/widget/btn/ContainerButton;->setSingleLine(Z)V

    .line 726
    iget v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->maxlineNum:I

    const/4 v1, 0x1

    if-le v0, v1, :cond_53

    .line 727
    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/btn/ContainerButton;->setMaxLines(I)V

    .line 729
    :cond_53
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 730
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/hozon/utils/ScreenUtils;->isPortProduct(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_6f

    .line 731
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 732
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    goto :goto_74

    .line 734
    :cond_6f
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 736
    :goto_74
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mContentLayout:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private addCircleLoadingIcon(III)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "startColor",
            "endColor",
            "backCircleColor"
        }
    .end annotation

    return-void
.end method

.method private addContainerLayout()V
    .registers 5

    .line 431
    sget v0, Lcom/hozon/R$dimen;->px_24:I

    .line 432
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    .line 436
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 437
    new-instance v2, Landroid/widget/FrameLayout;

    iget-object v3, p0, Lcom/hozonauto/widget/btn/ContainerButton;->context:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mContentRootLayout:Landroid/widget/FrameLayout;

    .line 438
    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 441
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->context:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBackgroudLayout:Landroid/widget/LinearLayout;

    .line 442
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->context:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mContentLayout:Landroid/widget/LinearLayout;

    .line 444
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 445
    iget-object v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBackgroudLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 446
    iget-object v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mContentRootLayout:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBackgroudLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 448
    iget-object v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mContentLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 449
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mContentLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 450
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mContentLayout:Landroid/widget/LinearLayout;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 452
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mContentRootLayout:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mContentLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 454
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBackgroudLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$dimen;->px_4:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    invoke-static {v0, v1}, Lcom/hozonauto/widget/utils/LibUtils;->setRadius(Landroid/view/View;F)V

    .line 456
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mContentRootLayout:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private addCountDownFunction()V
    .registers 7

    .line 547
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mCountDownText:Landroid/widget/TextView;

    .line 548
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v1, 0x7

    .line 549
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 550
    iget-object v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mCountDownText:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 551
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mCountDownText:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTypeface:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 552
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mCountDownText:Landroid/widget/TextView;

    sget v1, Lcom/hozon/R$style;->HozonTheme_TextAppearance_Button_Medium_Regular:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextAppearance(I)V

    .line 553
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mCountDownText:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->context:Landroid/content/Context;

    sget v2, Lcom/hozon/R$string;->container_btn_count_down:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    iget v4, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mCountDownTime:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-static {v1, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 554
    iget v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBtnTextSize:F

    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-lez v1, :cond_57

    .line 555
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->fontScale:F

    mul-float/2addr v0, v1

    invoke-direct {p0, v5, v0}, Lcom/hozonauto/widget/btn/ContainerButton;->setBtnAndCountDownTextSize(IF)V

    .line 557
    :cond_57
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mCountDownText:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 558
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/hozon/utils/ScreenUtils;->isPortProduct(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_71

    .line 559
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mCountDownText:Landroid/widget/TextView;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 560
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mCountDownText:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    goto :goto_76

    .line 562
    :cond_71
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mCountDownText:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 564
    :goto_76
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mContentLayout:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mCountDownText:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private addShadow(Landroid/graphics/Canvas;)V
    .registers 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "canvas"
        }
    .end annotation

    .line 1360
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    const v1, -0xffff01

    .line 1361
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1362
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v1, 0x1

    .line 1363
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 1364
    iget v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mShadowLeftHeight:I

    int-to-float v2, v2

    .line 1366
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v3

    iget v4, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mShadowRightHeight:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    .line 1367
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v4

    iget v5, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mShadowBotHeight:I

    sub-int/2addr v4, v5

    int-to-float v4, v4

    .line 1368
    iget v5, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mShadowColor:I

    const/4 v6, 0x0

    const/high16 v7, 0x40800000    # 4.0f

    const/high16 v8, 0x40a00000    # 5.0f

    invoke-virtual {v0, v7, v6, v8, v5}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 1369
    iget v5, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBtnStyle:I

    if-ne v5, v1, :cond_3b

    const/16 v1, 0xa

    .line 1370
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    goto :goto_40

    :cond_3b
    const/16 v1, 0x28

    .line 1372
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1374
    :goto_40
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1, v2, v6, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1375
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$dimen;->px_4:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/hozon/R$dimen;->px_4:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {p1, v1, v2, v3, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1376
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    return-void
.end method

.method private handleBtnIconNightMode()V
    .registers 4

    .line 1287
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mLeftBtnIcon:Landroid/widget/ImageView;

    if-eqz v0, :cond_11

    .line 1288
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mLeftIcon:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_11
    return-void
.end method

.method private handleBtnText()V
    .registers 3

    .line 536
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    if-nez v0, :cond_8

    .line 537
    invoke-direct {p0}, Lcom/hozonauto/widget/btn/ContainerButton;->addBtnText()V

    goto :goto_d

    .line 539
    :cond_8
    iget-object v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBtnText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_d
    return-void
.end method

.method private handleContentView()V
    .registers 2

    .line 465
    iget v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mLeftIcon:I

    if-eqz v0, :cond_7

    .line 466
    invoke-direct {p0}, Lcom/hozonauto/widget/btn/ContainerButton;->addBtnIcon()V

    .line 469
    :cond_7
    invoke-direct {p0}, Lcom/hozonauto/widget/btn/ContainerButton;->handleBtnText()V

    return-void
.end method

.method private handleCountDown()V
    .registers 6

    .line 526
    iget v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mCountDownTime:I

    if-lez v0, :cond_27

    .line 527
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mCountDownText:Landroid/widget/TextView;

    if-nez v0, :cond_c

    .line 528
    invoke-direct {p0}, Lcom/hozonauto/widget/btn/ContainerButton;->addCountDownFunction()V

    goto :goto_27

    .line 530
    :cond_c
    iget-object v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->context:Landroid/content/Context;

    sget v2, Lcom/hozon/R$string;->container_btn_count_down:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget v4, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mCountDownTime:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_27
    :goto_27
    return-void
.end method

.method private initAttrs(Landroid/util/AttributeSet;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "attrs"
        }
    .end annotation

    const/4 v0, 0x1

    .line 230
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 231
    iget-object v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->context:Landroid/content/Context;

    sget-object v2, Lcom/hozon/R$styleable;->ContainerBtnStyle:[I

    invoke-virtual {v1, p1, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 233
    sget v1, Lcom/hozon/R$styleable;->ContainerBtnStyle_hz_btnStyle:I

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v1

    iput v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBtnStyle:I

    .line 235
    sget v1, Lcom/hozon/R$styleable;->ContainerBtnStyle_hz_countDownSeconds:I

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v1

    iput v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mCountDownTime:I

    .line 238
    sget v1, Lcom/hozon/R$styleable;->ContainerBtnStyle_hz_textSize:I

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v1

    iput v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBtnTextSize:F

    .line 239
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->fontScale:F

    .line 240
    iget v3, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBtnTextSize:F

    div-float/2addr v3, v1

    iput v3, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBtnTextSize:F

    .line 242
    sget v1, Lcom/hozon/R$styleable;->ContainerBtnStyle_hz_bgDrawable:I

    const/4 v3, -0x1

    invoke-virtual {p1, v1, v3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v1

    iput v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBgResId:I

    .line 243
    sget v1, Lcom/hozon/R$styleable;->ContainerBtnStyle_hz_bgColor:I

    invoke-virtual {p1, v1, v3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v1

    iput v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBgColorId:I

    .line 245
    sget v1, Lcom/hozon/R$styleable;->ContainerBtnStyle_hz_btnText:I

    invoke-virtual {p1, v1}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBtnText:Ljava/lang/String;

    .line 248
    sget v1, Lcom/hozon/R$styleable;->ContainerBtnStyle_hz_btnIcon:I

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v1

    iput v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mLeftIcon:I

    .line 249
    sget v1, Lcom/hozon/R$styleable;->ContainerBtnStyle_android_clickable:I

    invoke-virtual {p1, v1, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v1

    iput-boolean v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mClickable:Z

    .line 250
    sget v1, Lcom/hozon/R$styleable;->ContainerBtnStyle_hz_minWidth:I

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v1

    iput v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->minWidth:I

    .line 251
    sget v1, Lcom/hozon/R$styleable;->ContainerBtnStyle_hz_maxWidth:I

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v1

    iput v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->maxWidth:I

    .line 252
    sget v1, Lcom/hozon/R$styleable;->ContainerBtnStyle_hz_singleLine:I

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v1

    iput-boolean v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->isSingleLine:Z

    .line 253
    sget v1, Lcom/hozon/R$styleable;->ContainerBtnStyle_hz_maxlines:I

    invoke-virtual {p1, v1, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->maxlineNum:I

    .line 254
    sget-object v0, Lcom/hozonauto/widget/btn/ContainerButton;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "minWidth"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->minWidth:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " maxWidth:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->maxWidth:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 256
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 257
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozon/R$font;->fzlt_black_simple:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getFont(I)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTypeface:Landroid/graphics/Typeface;

    .line 258
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p1

    if-eqz p1, :cond_bf

    .line 259
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mContentDescription:Ljava/lang/String;

    .line 261
    :cond_bf
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mContentDescription:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "$HozonWidget_ContainerButton"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private initView()V
    .registers 1

    .line 173
    invoke-direct {p0}, Lcom/hozonauto/widget/btn/ContainerButton;->addContainerLayout()V

    .line 174
    invoke-direct {p0}, Lcom/hozonauto/widget/btn/ContainerButton;->handleContentView()V

    .line 175
    invoke-direct {p0}, Lcom/hozonauto/widget/btn/ContainerButton;->setDefaultClickable()V

    .line 176
    invoke-direct {p0}, Lcom/hozonauto/widget/btn/ContainerButton;->setBtnAppearance()V

    return-void
.end method

.method private refresh()V
    .registers 1

    .line 121
    invoke-direct {p0}, Lcom/hozonauto/widget/btn/ContainerButton;->setBtnTextColor()V

    .line 122
    invoke-direct {p0}, Lcom/hozonauto/widget/btn/ContainerButton;->setBtnAppearance()V

    .line 123
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V

    return-void
.end method

.method private setBtnAndCountDownTextSize(F)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "size"
        }
    .end annotation

    const/4 v0, 0x2

    .line 138
    invoke-direct {p0, v0, p1}, Lcom/hozonauto/widget/btn/ContainerButton;->setBtnAndCountDownTextSize(IF)V

    return-void
.end method

.method private setBtnAndCountDownTextSize(IF)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "unit",
            "size"
        }
    .end annotation

    .line 142
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    if-eqz v0, :cond_7

    .line 143
    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 145
    :cond_7
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mCountDownText:Landroid/widget/TextView;

    if-eqz v0, :cond_e

    .line 146
    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_e
    return-void
.end method

.method private setBtnAppearance()V
    .registers 4

    .line 194
    iget v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBtnType:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_9

    .line 195
    invoke-direct {p0, v1}, Lcom/hozonauto/widget/btn/ContainerButton;->setBtnAppearanceByStyle(I)V

    goto :goto_2c

    .line 197
    :cond_9
    iget-boolean v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mClickable:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_10

    move v0, v2

    goto :goto_11

    :cond_10
    move v0, v1

    :goto_11
    if-ne v0, v1, :cond_1f

    const/4 v1, 0x0

    .line 200
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->setEnabled(Z)V

    .line 201
    iget-object v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mLeftBtnIcon:Landroid/widget/ImageView;

    if-eqz v2, :cond_29

    .line 202
    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setEnabled(Z)V

    goto :goto_29

    .line 205
    :cond_1f
    invoke-virtual {p0, v2}, Landroid/widget/LinearLayout;->setEnabled(Z)V

    .line 206
    iget-object v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mLeftBtnIcon:Landroid/widget/ImageView;

    if-eqz v1, :cond_29

    .line 207
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setEnabled(Z)V

    .line 212
    :cond_29
    :goto_29
    invoke-direct {p0, v0}, Lcom/hozonauto/widget/btn/ContainerButton;->setBtnAppearanceByStyle(I)V

    .line 215
    :goto_2c
    iget v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBgResId:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_34

    .line 216
    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/btn/ContainerButton;->setBgDrawableRes(I)V

    .line 218
    :cond_34
    iget v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBgColorId:I

    if-eq v0, v1, :cond_3b

    .line 219
    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/btn/ContainerButton;->setBgColorRes(I)V

    :cond_3b
    return-void
.end method

.method private setBtnAppearanceByStyle(I)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "status"
        }
    .end annotation

    .line 922
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    .line 925
    :cond_5
    iget v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBtnStyle:I

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v0, :cond_49

    if-eq v0, v3, :cond_37

    if-eq v0, v2, :cond_25

    if-eq v0, v1, :cond_13

    goto :goto_5a

    :cond_13
    if-ne p1, v3, :cond_19

    .line 946
    invoke-direct {p0}, Lcom/hozonauto/widget/btn/ContainerButton;->setWeakBtnNormalStatus()V

    goto :goto_5a

    :cond_19
    if-ne p1, v2, :cond_1f

    .line 948
    invoke-direct {p0}, Lcom/hozonauto/widget/btn/ContainerButton;->setWeakBtnPressedStatus()V

    goto :goto_5a

    :cond_1f
    if-ne p1, v1, :cond_5a

    .line 950
    invoke-direct {p0}, Lcom/hozonauto/widget/btn/ContainerButton;->setWeakBtnDisabledStatus()V

    goto :goto_5a

    :cond_25
    if-ne p1, v3, :cond_2b

    .line 955
    invoke-direct {p0}, Lcom/hozonauto/widget/btn/ContainerButton;->setWarnBtnNormalStatus()V

    goto :goto_5a

    :cond_2b
    if-ne p1, v2, :cond_31

    .line 957
    invoke-direct {p0}, Lcom/hozonauto/widget/btn/ContainerButton;->setWarnBtnPressedStatus()V

    goto :goto_5a

    :cond_31
    if-ne p1, v1, :cond_5a

    .line 959
    invoke-direct {p0}, Lcom/hozonauto/widget/btn/ContainerButton;->setWarnBtnDisabledStatus()V

    goto :goto_5a

    :cond_37
    if-ne p1, v3, :cond_3d

    .line 937
    invoke-direct {p0}, Lcom/hozonauto/widget/btn/ContainerButton;->setSecondaryBtnNormalStatus()V

    goto :goto_5a

    :cond_3d
    if-ne p1, v2, :cond_43

    .line 939
    invoke-direct {p0}, Lcom/hozonauto/widget/btn/ContainerButton;->setSecondaryBtnPressedStatus()V

    goto :goto_5a

    :cond_43
    if-ne p1, v1, :cond_5a

    .line 941
    invoke-direct {p0}, Lcom/hozonauto/widget/btn/ContainerButton;->setSecondaryBtnDisabledStatus()V

    goto :goto_5a

    :cond_49
    if-ne p1, v3, :cond_4f

    .line 928
    invoke-direct {p0}, Lcom/hozonauto/widget/btn/ContainerButton;->setMainBtnNormalStatus()V

    goto :goto_5a

    :cond_4f
    if-ne p1, v2, :cond_55

    .line 930
    invoke-direct {p0}, Lcom/hozonauto/widget/btn/ContainerButton;->setMainBtnPressedStatus()V

    goto :goto_5a

    :cond_55
    if-ne p1, v1, :cond_5a

    .line 932
    invoke-direct {p0}, Lcom/hozonauto/widget/btn/ContainerButton;->setMainBtnDisabledStatus()V

    :cond_5a
    :goto_5a
    return-void
.end method

.method private setBtnTextColor()V
    .registers 4

    .line 773
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    .line 776
    :cond_5
    iget v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBtnStyle:I

    if-nez v1, :cond_17

    .line 777
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->color_primary_button_text:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_35

    :cond_17
    const/4 v2, 0x2

    if-ne v1, v2, :cond_28

    .line 779
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->color_warn_button_text:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_35

    .line 781
    :cond_28
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->color_button_text_only:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :goto_35
    return-void
.end method

.method private setBtnTextShadow(II)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "color",
            "radius"
        }
    .end annotation

    return-void
.end method

.method private setDefaultClickable()V
    .registers 3

    .line 183
    iget v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBtnType:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_a

    const/4 v0, 0x0

    .line 184
    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/btn/ContainerButton;->setCanClick(Z)V

    goto :goto_f

    .line 186
    :cond_a
    iget-boolean v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mClickable:Z

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/btn/ContainerButton;->setCanClick(Z)V

    :goto_f
    return-void
.end method

.method private setMainBtnDisabledStatus()V
    .registers 4

    .line 1127
    sget v0, Lcom/hozon/R$color;->brand_color_on_brand_tertiary:I

    iput v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->textColor:I

    .line 1128
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->context:Landroid/content/Context;

    sget v1, Lcom/hozon/R$drawable;->brand_color_brand_disable:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 1129
    iget v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBgResId:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_1a

    iget v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBgColorId:I

    if-ne v1, v2, :cond_1a

    .line 1130
    iget-object v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBackgroudLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1132
    :cond_1a
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->textColor:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1133
    sget v0, Lcom/hozon/R$color;->shadow_color_on_brand:I

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/widget/btn/ContainerButton;->setBtnTextShadow(II)V

    .line 1134
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mCountDownText:Landroid/widget/TextView;

    if-eqz v0, :cond_40

    .line 1135
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->textColor:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_40
    return-void
.end method

.method private setMainBtnNormalStatus()V
    .registers 4

    .line 1092
    sget v0, Lcom/hozon/R$color;->white_common:I

    iput v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->textColor:I

    .line 1093
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->context:Landroid/content/Context;

    sget v1, Lcom/hozon/R$drawable;->brand_color_brand_default:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 1094
    iget v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBgResId:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_1a

    iget v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBgColorId:I

    if-ne v1, v2, :cond_1a

    .line 1095
    iget-object v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBackgroudLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1097
    :cond_1a
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->textColor:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1098
    sget v0, Lcom/hozon/R$color;->shadow_color_on_brand:I

    const/4 v1, 0x2

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/widget/btn/ContainerButton;->setBtnTextShadow(II)V

    .line 1099
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mCountDownText:Landroid/widget/TextView;

    if-eqz v0, :cond_40

    .line 1100
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->textColor:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_40
    return-void
.end method

.method private setMainBtnPressedStatus()V
    .registers 5

    .line 1110
    sget v0, Lcom/hozon/R$color;->brand_color_on_brand_secondary:I

    iput v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->textColor:I

    .line 1111
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->context:Landroid/content/Context;

    sget v1, Lcom/hozon/R$drawable;->brand_color_brand_press:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 1112
    iget-object v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    iget v3, p0, Lcom/hozonauto/widget/btn/ContainerButton;->textColor:I

    invoke-static {v2, v3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1113
    sget v1, Lcom/hozon/R$color;->shadow_color_on_brand:I

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2}, Lcom/hozonauto/widget/btn/ContainerButton;->setBtnTextShadow(II)V

    .line 1114
    iget v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBgResId:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_2f

    iget v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBgColorId:I

    if-ne v1, v2, :cond_2f

    .line 1115
    iget-object v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBackgroudLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_2f
    return-void
.end method

.method private setSecondaryBtnDisabledStatus()V
    .registers 4

    .line 1036
    sget v0, Lcom/hozon/R$color;->neutral_color_text_tertiary:I

    iput v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->textColor:I

    .line 1037
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->context:Landroid/content/Context;

    sget v1, Lcom/hozon/R$drawable;->neutral_color_background_surface_secondary:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 1038
    iget v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBgResId:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_1a

    iget v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBgColorId:I

    if-ne v1, v2, :cond_1a

    .line 1039
    iget-object v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBackgroudLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1041
    :cond_1a
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->textColor:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1042
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mCountDownText:Landroid/widget/TextView;

    if-eqz v0, :cond_3a

    .line 1043
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->textColor:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_3a
    return-void
.end method

.method private setSecondaryBtnNormalStatus()V
    .registers 4

    .line 1068
    sget v0, Lcom/hozon/R$color;->neutral_color_text_primary:I

    iput v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->textColor:I

    .line 1069
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->context:Landroid/content/Context;

    sget v1, Lcom/hozon/R$drawable;->neutral_color_background_surface_secondary:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 1070
    iget v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBgResId:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_1a

    iget v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBgColorId:I

    if-ne v1, v2, :cond_1a

    .line 1071
    iget-object v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBackgroudLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1073
    :cond_1a
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->textColor:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1074
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mCountDownText:Landroid/widget/TextView;

    if-eqz v0, :cond_3a

    .line 1075
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->textColor:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_3a
    return-void
.end method

.method private setSecondaryBtnPressedStatus()V
    .registers 4

    .line 1052
    sget v0, Lcom/hozon/R$color;->neutral_color_text_secondary:I

    iput v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->textColor:I

    .line 1053
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->context:Landroid/content/Context;

    sget v1, Lcom/hozon/R$drawable;->neutral_color_background_surface_primary:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 1054
    iget v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBgResId:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_1a

    iget v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBgColorId:I

    if-ne v1, v2, :cond_1a

    .line 1055
    iget-object v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBackgroudLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1057
    :cond_1a
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mCountDownText:Landroid/widget/TextView;

    if-eqz v0, :cond_2b

    .line 1058
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->textColor:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1060
    :cond_2b
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->textColor:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private setWarnBtnDisabledStatus()V
    .registers 4

    .line 1145
    sget v0, Lcom/hozon/R$color;->brand_color_on_brand_tertiary:I

    iput v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->textColor:I

    .line 1146
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->context:Landroid/content/Context;

    sget v1, Lcom/hozon/R$drawable;->function_color_error_disable:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 1147
    iget v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBgResId:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_1a

    iget v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBgColorId:I

    if-ne v1, v2, :cond_1a

    .line 1148
    iget-object v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBackgroudLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1150
    :cond_1a
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->textColor:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1151
    sget v0, Lcom/hozon/R$color;->shadow_color_on_brand:I

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/widget/btn/ContainerButton;->setBtnTextShadow(II)V

    .line 1152
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mCountDownText:Landroid/widget/TextView;

    if-eqz v0, :cond_40

    .line 1153
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->textColor:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_40
    return-void
.end method

.method private setWarnBtnNormalStatus()V
    .registers 4

    .line 1176
    sget v0, Lcom/hozon/R$color;->brand_color_on_brand_primary:I

    iput v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->textColor:I

    .line 1177
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->context:Landroid/content/Context;

    sget v1, Lcom/hozon/R$drawable;->function_color_error_default:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 1178
    iget v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBgResId:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_1a

    iget v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBgColorId:I

    if-ne v1, v2, :cond_1a

    .line 1179
    iget-object v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBackgroudLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1181
    :cond_1a
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->textColor:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1182
    sget v0, Lcom/hozon/R$color;->shadow_color_on_brand:I

    const/4 v1, 0x2

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/widget/btn/ContainerButton;->setBtnTextShadow(II)V

    .line 1183
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mCountDownText:Landroid/widget/TextView;

    if-eqz v0, :cond_40

    .line 1184
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->textColor:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_40
    return-void
.end method

.method private setWarnBtnPressedStatus()V
    .registers 4

    .line 1162
    sget v0, Lcom/hozon/R$color;->brand_color_on_brand_secondary:I

    iput v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->textColor:I

    .line 1163
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->context:Landroid/content/Context;

    sget v1, Lcom/hozon/R$drawable;->function_color_error_press:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 1164
    iget v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBgResId:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_1a

    iget v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBgColorId:I

    if-ne v1, v2, :cond_1a

    .line 1165
    iget-object v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBackgroudLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1167
    :cond_1a
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->textColor:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1168
    sget v0, Lcom/hozon/R$color;->shadow_color_on_brand:I

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/widget/btn/ContainerButton;->setBtnTextShadow(II)V

    return-void
.end method

.method private setWeakBtnDisabledStatus()V
    .registers 9

    .line 971
    sget v0, Lcom/hozon/R$color;->transparent:I

    iput v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->bgStartColor:I

    .line 972
    iput v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->bgEndColor:I

    .line 973
    sget v0, Lcom/hozon/R$dimen;->px_4:I

    iput v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->cornerRadius:I

    .line 974
    sget v0, Lcom/hozon/R$dimen;->px_0_4:I

    iput v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->strokeWidth:I

    .line 975
    sget v0, Lcom/hozon/R$color;->neutral_color_stoke_tertiary:I

    iput v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->strokeColor:I

    .line 976
    sget v0, Lcom/hozon/R$color;->neutral_color_text_tertiary:I

    iput v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->textColor:I

    .line 977
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->cornerRadius:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v3

    iget v4, p0, Lcom/hozonauto/widget/btn/ContainerButton;->bgStartColor:I

    iget v5, p0, Lcom/hozonauto/widget/btn/ContainerButton;->bgEndColor:I

    iget v6, p0, Lcom/hozonauto/widget/btn/ContainerButton;->strokeWidth:I

    iget v7, p0, Lcom/hozonauto/widget/btn/ContainerButton;->strokeColor:I

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Lcom/hozonauto/widget/btn/ContainerButton;->getBtnBackgroundDrawable(IIIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    .line 980
    iget v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBgResId:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_3d

    iget v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBgColorId:I

    if-ne v1, v2, :cond_3d

    .line 981
    iget-object v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBackgroudLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 983
    :cond_3d
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->textColor:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 984
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mCountDownText:Landroid/widget/TextView;

    if-eqz v0, :cond_5d

    .line 986
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->textColor:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_5d
    return-void
.end method

.method private setWeakBtnNormalStatus()V
    .registers 9

    .line 1012
    sget v0, Lcom/hozon/R$color;->transparent:I

    iput v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->bgStartColor:I

    .line 1013
    iput v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->bgEndColor:I

    .line 1014
    sget v0, Lcom/hozon/R$dimen;->px_4:I

    iput v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->cornerRadius:I

    .line 1015
    sget v0, Lcom/hozon/R$color;->neutral_color_stoke_primary:I

    iput v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->strokeColor:I

    .line 1016
    sget v0, Lcom/hozon/R$color;->neutral_color_text_primary:I

    iput v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->textColor:I

    .line 1017
    sget v0, Lcom/hozon/R$dimen;->px_0_4:I

    iput v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->strokeWidth:I

    .line 1018
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->cornerRadius:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v3

    iget v4, p0, Lcom/hozonauto/widget/btn/ContainerButton;->bgStartColor:I

    iget v5, p0, Lcom/hozonauto/widget/btn/ContainerButton;->bgEndColor:I

    iget v6, p0, Lcom/hozonauto/widget/btn/ContainerButton;->strokeWidth:I

    iget v7, p0, Lcom/hozonauto/widget/btn/ContainerButton;->strokeColor:I

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Lcom/hozonauto/widget/btn/ContainerButton;->getBtnBackgroundDrawable(IIIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    .line 1021
    iget v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBgResId:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_3d

    iget v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBgColorId:I

    if-ne v1, v2, :cond_3d

    .line 1022
    iget-object v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBackgroudLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1024
    :cond_3d
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->textColor:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1025
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mCountDownText:Landroid/widget/TextView;

    if-eqz v0, :cond_5d

    .line 1026
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->textColor:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_5d
    return-void
.end method

.method private setWeakBtnPressedStatus()V
    .registers 4

    .line 995
    sget v0, Lcom/hozon/R$color;->stroke_primary:I

    iput v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->strokeColor:I

    .line 996
    sget v0, Lcom/hozon/R$color;->neutral_color_text_secondary:I

    iput v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->textColor:I

    .line 997
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->context:Landroid/content/Context;

    sget v1, Lcom/hozon/R$drawable;->bg_button_line:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 999
    iget v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBgResId:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_1e

    iget v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBgColorId:I

    if-ne v1, v2, :cond_1e

    .line 1000
    iget-object v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBackgroudLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1002
    :cond_1e
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mCountDownText:Landroid/widget/TextView;

    if-eqz v0, :cond_2f

    .line 1003
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->textColor:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1005
    :cond_2f
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->textColor:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method


# virtual methods
.method public cancelLoading()V
    .registers 1

    return-void
.end method

.method public getBtnBackgroundDrawable(IIIII)Landroid/graphics/drawable/GradientDrawable;
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "radius",
            "startColor",
            "endColor",
            "strokeWidth",
            "strokeColor"
        }
    .end annotation

    .line 856
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    int-to-float p1, p1

    .line 857
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 p1, 0x2

    new-array p1, p1, [I

    .line 858
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p2

    const/4 v1, 0x0

    aput p2, p1, v1

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2, p3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p2

    const/4 p3, 0x1

    aput p2, p1, p3

    .line 859
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setGradientType(I)V

    .line 860
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColors([I)V

    .line 863
    iget p1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBtnStyle:I

    const/4 p2, 0x3

    if-ne p1, p2, :cond_42

    .line 864
    iget-object p1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->context:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, p4}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2, p5}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p2

    invoke-virtual {v0, p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_42
    return-object v0
.end method

.method public getBtnStyle()I
    .registers 2

    .line 1381
    iget v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBtnStyle:I

    return v0
.end method

.method public getBtnTextView()Landroid/widget/TextView;
    .registers 2

    .line 740
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    return-object v0
.end method

.method public getShawdowDrawable(III)Landroid/graphics/drawable/GradientDrawable;
    .registers 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "radius",
            "startColor",
            "endColor"
        }
    .end annotation

    .line 879
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/16 v1, 0x8

    new-array v1, v1, [F

    const/4 v2, 0x0

    const/4 v3, 0x0

    aput v3, v1, v2

    const/4 v4, 0x1

    aput v3, v1, v4

    const/4 v5, 0x2

    aput v3, v1, v5

    const/4 v6, 0x3

    aput v3, v1, v6

    int-to-float p1, p1

    const/4 v3, 0x4

    aput p1, v1, v3

    const/4 v3, 0x5

    aput p1, v1, v3

    const/4 v3, 0x6

    aput p1, v1, v3

    const/4 v3, 0x7

    aput p1, v1, v3

    .line 880
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    const/16 p1, 0x5a

    .line 882
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setAlpha(I)V

    new-array p1, v5, [I

    .line 883
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {v1, p2, v3}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p2

    aput p2, p1, v2

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2, p3, v3}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p2

    aput p2, p1, v4

    .line 884
    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setGradientType(I)V

    .line 885
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColors([I)V

    return-object v0
.end method

.method public getText()Ljava/lang/String;
    .registers 2

    .line 1340
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBtnText:Ljava/lang/String;

    return-object v0
.end method

.method protected onAttachedToWindow()V
    .registers 2

    .line 745
    invoke-super {p0}, Landroid/widget/LinearLayout;->onAttachedToWindow()V

    .line 746
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/btn/ContainerButton;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newConfig"
        }
    .end annotation

    .line 751
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 752
    sget-object v0, Lcom/hozonauto/widget/btn/ContainerButton;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onConfigurationChanged config:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " btnText:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBtnText:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 753
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isThemeChanged(Landroid/content/res/Configuration;)Z

    move-result v0

    if-eqz v0, :cond_31

    .line 754
    invoke-direct {p0}, Lcom/hozonauto/widget/btn/ContainerButton;->handleBtnIconNightMode()V

    .line 755
    invoke-direct {p0}, Lcom/hozonauto/widget/btn/ContainerButton;->setBtnAppearance()V

    .line 757
    :cond_31
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isScaleChanged(Landroid/content/res/Configuration;)Z

    move-result p1

    if-eqz p1, :cond_63

    .line 758
    iget-object p1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    if-eqz p1, :cond_63

    .line 759
    iget p1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBtnTextSize:F

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    const/4 v1, 0x0

    if-lez v0, :cond_54

    .line 760
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->fontScale:F

    mul-float/2addr p1, v0

    invoke-direct {p0, v1, p1}, Lcom/hozonauto/widget/btn/ContainerButton;->setBtnAndCountDownTextSize(IF)V

    goto :goto_63

    .line 762
    :cond_54
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozon/R$dimen;->button_medium:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    iput p1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->fontSize:F

    .line 763
    invoke-direct {p0, v1, p1}, Lcom/hozonauto/widget/btn/ContainerButton;->setBtnAndCountDownTextSize(IF)V

    :cond_63
    :goto_63
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "ev"
        }
    .end annotation

    const/4 p1, 0x1

    return p1
.end method

.method protected onLayout(ZIIII)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "changed",
            "l",
            "t",
            "r",
            "b"
        }
    .end annotation

    .line 795
    invoke-super/range {p0 .. p5}, Landroid/widget/LinearLayout;->onLayout(ZIIII)V

    .line 798
    iget-object p1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getLineCount()I

    move-result p1

    const/4 p2, 0x1

    if-eq p1, p2, :cond_2e

    iget-boolean p1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->isSingleLine:Z

    if-eqz p1, :cond_11

    goto :goto_2e

    .line 802
    :cond_11
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x1c

    if-lt p1, p2, :cond_27

    .line 803
    iget-object p1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lcom/hozon/R$dimen;->px_12:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    float-to-int p2, p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setLineHeight(I)V

    .line 805
    :cond_27
    iget-object p1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    const/4 p2, 0x3

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    goto :goto_3c

    .line 799
    :cond_2e
    :goto_2e
    iget-object p1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    sget-object p2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 800
    iget-object p1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    const/16 p2, 0x11

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    :goto_3c
    return-void
.end method

.method protected onMeasure(II)V
    .registers 16
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "widthMeasureSpec",
            "heightMeasureSpec"
        }
    .end annotation

    .line 273
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    .line 274
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result p1

    const/high16 v1, 0x40000000    # 2.0f

    if-ne p1, v1, :cond_1a

    .line 277
    iget v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->maxWidth:I

    if-lez v2, :cond_13

    if-le v0, v2, :cond_13

    move v0, v2

    .line 280
    :cond_13
    iget v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->minWidth:I

    if-lez v2, :cond_1a

    if-ge v0, v2, :cond_1a

    move v0, v2

    .line 287
    :cond_1a
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    .line 331
    sget v3, Lcom/hozon/R$dimen;->px_4:I

    .line 335
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v3

    iput v3, p0, Lcom/hozonauto/widget/btn/ContainerButton;->lRPadding:I

    .line 337
    iget v3, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mLrPadding:I

    if-eqz v3, :cond_30

    .line 338
    iput v3, p0, Lcom/hozonauto/widget/btn/ContainerButton;->lRPadding:I

    .line 341
    :cond_30
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/hozon/R$dimen;->px_6:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v3

    .line 343
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcom/hozon/R$dimen;->px_24:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v4

    .line 345
    iget-object v5, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 346
    iget-object v5, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    invoke-virtual {v5}, Landroid/widget/TextView;->getMeasuredHeight()I

    move-result v5

    const/4 v6, 0x0

    if-gt v5, v4, :cond_53

    move v3, v6

    .line 351
    :cond_53
    iget-object v4, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mContentLayout:Landroid/widget/LinearLayout;

    iget v5, p0, Lcom/hozonauto/widget/btn/ContainerButton;->lRPadding:I

    invoke-virtual {v4, v5, v3, v5, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 352
    iget v3, p0, Lcom/hozonauto/widget/btn/ContainerButton;->minWidth:I

    const/4 v4, 0x2

    if-lez v3, :cond_68

    .line 353
    iget-object v5, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    iget v7, p0, Lcom/hozonauto/widget/btn/ContainerButton;->lRPadding:I

    mul-int/2addr v7, v4

    sub-int/2addr v3, v7

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 355
    :cond_68
    iget v3, p0, Lcom/hozonauto/widget/btn/ContainerButton;->maxWidth:I

    if-lez v3, :cond_75

    .line 356
    iget-object v5, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    iget v7, p0, Lcom/hozonauto/widget/btn/ContainerButton;->lRPadding:I

    mul-int/2addr v7, v4

    sub-int/2addr v3, v7

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 364
    :cond_75
    iget v3, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBtnType:I

    if-ne v3, v4, :cond_bb

    .line 366
    iget-object v3, p0, Lcom/hozonauto/widget/btn/ContainerButton;->context:Landroid/content/Context;

    invoke-static {v3}, Lcom/hozonauto/widget/utils/ScreenUtils;->getScreenWidth(Landroid/content/Context;)I

    move-result v3

    const/high16 v5, -0x80000000

    invoke-static {v3, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    move v5, v6

    :goto_86
    if-ge v5, v2, :cond_97

    .line 368
    invoke-virtual {p0, v5}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    const/4 v10, 0x0

    const/4 v12, 0x0

    move-object v7, p0

    move v9, v3

    move v11, p2

    .line 369
    invoke-virtual/range {v7 .. v12}, Landroid/widget/LinearLayout;->measureChildWithMargins(Landroid/view/View;IIII)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_86

    :cond_97
    if-ne p1, v1, :cond_bb

    .line 371
    iget-object v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getMeasuredWidth()I

    move-result v1

    iget v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->lRPadding:I

    mul-int/2addr v2, v4

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mCountDownText:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getMeasuredWidth()I

    move-result v2

    add-int/2addr v1, v2

    if-lt v1, v0, :cond_bb

    .line 373
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v6, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x3f800000    # 1.0f

    .line 374
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 375
    iget-object v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 378
    :cond_bb
    iget-object v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    if-eqz v1, :cond_ea

    .line 379
    iget v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBtnTextSize:F

    const/4 v2, 0x0

    cmpl-float v2, v1, v2

    if-lez v2, :cond_d9

    .line 380
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v2, v2, Landroid/content/res/Configuration;->fontScale:F

    mul-float/2addr v1, v2

    invoke-direct {p0, v6, v1}, Lcom/hozonauto/widget/btn/ContainerButton;->setBtnAndCountDownTextSize(IF)V

    goto :goto_ea

    .line 382
    :cond_d9
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$dimen;->button_medium:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    invoke-direct {p0, v6, v1}, Lcom/hozonauto/widget/btn/ContainerButton;->setBtnAndCountDownTextSize(IF)V

    .line 387
    :cond_ea
    :goto_ea
    invoke-static {v0, p1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    .line 395
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 1192
    iget-boolean v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mClickable:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_c

    .line 1193
    iget-boolean p1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mIsInDialog:Z

    if-eqz p1, :cond_b

    return v2

    :cond_b
    return v1

    .line 1199
    :cond_c
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v3, 0x2

    if-eqz v0, :cond_54

    if-eq v0, v2, :cond_50

    if-eq v0, v3, :cond_1b

    const/4 v1, 0x3

    if-eq v0, v1, :cond_50

    goto :goto_59

    .line 1205
    :cond_1b
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_46

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v3

    int-to-float v3, v3

    cmpl-float v0, v0, v3

    if-gtz v0, :cond_46

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v3

    int-to-float v3, v3

    cmpl-float v0, v0, v3

    if-gtz v0, :cond_46

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_59

    .line 1206
    :cond_46
    iget-boolean v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->moveRefreshed:Z

    if-nez v0, :cond_59

    .line 1207
    invoke-direct {p0, v2}, Lcom/hozonauto/widget/btn/ContainerButton;->setBtnAppearanceByStyle(I)V

    .line 1208
    iput-boolean v2, p0, Lcom/hozonauto/widget/btn/ContainerButton;->moveRefreshed:Z

    goto :goto_59

    .line 1214
    :cond_50
    invoke-direct {p0, v2}, Lcom/hozonauto/widget/btn/ContainerButton;->setBtnAppearanceByStyle(I)V

    goto :goto_59

    .line 1201
    :cond_54
    invoke-direct {p0, v3}, Lcom/hozonauto/widget/btn/ContainerButton;->setBtnAppearanceByStyle(I)V

    .line 1202
    iput-boolean v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->moveRefreshed:Z

    .line 1219
    :cond_59
    :goto_59
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public registerCountDownListener(Lcom/hozonauto/widget/btn/ContainerButton$ICountDownCallBack;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "callBack"
        }
    .end annotation

    .line 1280
    iput-object p1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mCountDownCallback:Lcom/hozonauto/widget/btn/ContainerButton$ICountDownCallBack;

    return-void
.end method

.method public setBgColorRes(I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bgColor"
        }
    .end annotation

    .line 162
    iput p1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBgResId:I

    .line 163
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBackgroudLayout:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_11

    .line 164
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    :cond_11
    return-void
.end method

.method public setBgDrawableRes(I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bgRes"
        }
    .end annotation

    .line 155
    iput p1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBgResId:I

    .line 156
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBackgroudLayout:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_11

    .line 157
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_11
    return-void
.end method

.method public setBtnStyle(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "btnStyle"
        }
    .end annotation

    const/4 v0, -0x1

    .line 1347
    iput v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBgResId:I

    .line 1348
    iput p1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBtnStyle:I

    .line 1350
    invoke-direct {p0}, Lcom/hozonauto/widget/btn/ContainerButton;->refresh()V

    return-void
.end method

.method public setBtnTextSize(I)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "size"
        }
    .end annotation

    int-to-float p1, p1

    .line 130
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/btn/ContainerButton;->setBtnAndCountDownTextSize(F)V

    return-void
.end method

.method public setBtnTextSize(II)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "unit",
            "size"
        }
    .end annotation

    int-to-float p1, p2

    .line 134
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/btn/ContainerButton;->setBtnAndCountDownTextSize(F)V

    return-void
.end method

.method public setCanClick(Z)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "clickable"
        }
    .end annotation

    .line 898
    iput-boolean p1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mClickable:Z

    .line 899
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 900
    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setEnabled(Z)V

    .line 901
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBackgroudLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setEnabled(Z)V

    .line 902
    invoke-direct {p0}, Lcom/hozonauto/widget/btn/ContainerButton;->refresh()V

    return-void
.end method

.method public setCountDownSec(I)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sec"
        }
    .end annotation

    .line 911
    iput p1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mCountDownTime:I

    return-void
.end method

.method protected setLeftIconGravity(I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "gravity"
        }
    .end annotation

    .line 680
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mLeftBtnIcon:Landroid/widget/ImageView;

    if-eqz v0, :cond_14

    .line 681
    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    .line 682
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 683
    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 684
    iget-object p1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mLeftBtnIcon:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_14
    return-void
.end method

.method public setLeftIconInVisible()V
    .registers 3

    .line 704
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mLeftBtnIcon:Landroid/widget/ImageView;

    if-eqz v0, :cond_9

    const/16 v1, 0x8

    .line 705
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_9
    return-void
.end method

.method public setLeftIconResId(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "iconResId"
        }
    .end annotation

    .line 659
    iput p1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mLeftIcon:I

    .line 660
    iget-object p1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mLoadingIcon:Lcom/hozonauto/widget/btn/CircleLoadingIcon;

    if-eqz p1, :cond_10

    .line 662
    invoke-virtual {p1}, Landroid/view/View;->clearAnimation()V

    .line 663
    iget-object p1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mContentLayout:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mLoadingIcon:Lcom/hozonauto/widget/btn/CircleLoadingIcon;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 667
    :cond_10
    iget p1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mLeftIcon:I

    if-eqz p1, :cond_1a

    .line 668
    invoke-direct {p0}, Lcom/hozonauto/widget/btn/ContainerButton;->addBtnIcon()V

    const/4 p1, 0x0

    .line 669
    iput-object p1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mLoadingIcon:Lcom/hozonauto/widget/btn/CircleLoadingIcon;

    :cond_1a
    return-void
.end method

.method protected setLeftIconSize(I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "size"
        }
    .end annotation

    .line 417
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mLeftBtnIcon:Landroid/widget/ImageView;

    if-eqz v0, :cond_2b

    .line 418
    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 419
    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 420
    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 421
    iget-object p1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mLeftBtnIcon:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 422
    sget-object p1, Lcom/hozonauto/widget/btn/ContainerButton;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setPadding: mLrPading="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mLrPadding:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2b
    return-void
.end method

.method protected setLrPadding(I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "padding"
        }
    .end annotation

    .line 406
    iput p1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mLrPadding:I

    .line 407
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mContentLayout:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_22

    const/4 v1, 0x0

    .line 408
    invoke-virtual {v0, p1, v1, p1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 409
    sget-object p1, Lcom/hozonauto/widget/btn/ContainerButton;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setPadding: mLrPading="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mLrPadding:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_22
    return-void
.end method

.method public setMaxLines(I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "lineNum"
        }
    .end annotation

    .line 828
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    if-eqz v0, :cond_2a

    const/4 v1, 0x1

    if-le p1, v1, :cond_27

    const/4 v1, 0x0

    .line 830
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 831
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 832
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1c

    if-lt p1, v0, :cond_2a

    .line 833
    iget-object p1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->px_12:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLineHeight(I)V

    goto :goto_2a

    .line 836
    :cond_27
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    :cond_2a
    :goto_2a
    return-void
.end method

.method public setMaxWidth(I)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "maxWidth"
        }
    .end annotation

    .line 695
    iput p1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->maxWidth:I

    .line 696
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->requestLayout()V

    return-void
.end method

.method public setMinWidth(I)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "minWidth"
        }
    .end annotation

    .line 690
    iput p1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->minWidth:I

    .line 691
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->requestLayout()V

    return-void
.end method

.method public setSingleLine(Z)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "isSingleLine"
        }
    .end annotation

    .line 817
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    if-eqz v0, :cond_7

    .line 818
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSingleLine(Z)V

    :cond_7
    return-void
.end method

.method public setText(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "text"
        }
    .end annotation

    .line 1330
    iput-object p1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mBtnText:Ljava/lang/String;

    .line 1331
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mTvBtnText:Landroid/widget/TextView;

    if-eqz v0, :cond_9

    .line 1332
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_9
    return-void
.end method

.method public showLoading()V
    .registers 1

    return-void
.end method

.method public startCountDown()V
    .registers 8

    .line 1239
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->countDownTimer:Landroid/os/CountDownTimer;

    if-eqz v0, :cond_7

    .line 1240
    invoke-virtual {v0}, Landroid/os/CountDownTimer;->cancel()V

    .line 1243
    :cond_7
    invoke-direct {p0}, Lcom/hozonauto/widget/btn/ContainerButton;->handleCountDown()V

    .line 1244
    invoke-direct {p0}, Lcom/hozonauto/widget/btn/ContainerButton;->setBtnAppearance()V

    .line 1246
    new-instance v0, Lcom/hozonauto/widget/btn/ContainerButton$1;

    iget v1, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mCountDownTime:I

    mul-int/lit16 v1, v1, 0x3e8

    add-int/lit8 v1, v1, 0x64

    int-to-long v3, v1

    const-wide/16 v5, 0x3e8

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/widget/btn/ContainerButton$1;-><init>(Lcom/hozonauto/widget/btn/ContainerButton;JJ)V

    iput-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->countDownTimer:Landroid/os/CountDownTimer;

    .line 1268
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mCountDownText:Landroid/widget/TextView;

    if-eqz v0, :cond_27

    const/4 v1, 0x0

    .line 1269
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1271
    :cond_27
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->countDownTimer:Landroid/os/CountDownTimer;

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->start()Landroid/os/CountDownTimer;

    return-void
.end method

.method public stopCountDown()V
    .registers 3

    .line 1226
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->countDownTimer:Landroid/os/CountDownTimer;

    if-eqz v0, :cond_7

    .line 1227
    invoke-virtual {v0}, Landroid/os/CountDownTimer;->cancel()V

    .line 1229
    :cond_7
    iget-object v0, p0, Lcom/hozonauto/widget/btn/ContainerButton;->mCountDownText:Landroid/widget/TextView;

    if-eqz v0, :cond_10

    const/16 v1, 0x8

    .line 1230
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_10
    return-void
.end method
