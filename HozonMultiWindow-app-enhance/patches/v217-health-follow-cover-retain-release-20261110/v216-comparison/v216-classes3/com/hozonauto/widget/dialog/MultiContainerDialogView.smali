.class public Lcom/hozonauto/widget/dialog/MultiContainerDialogView;
.super Landroid/widget/LinearLayout;
.source "MultiContainerDialogView.java"


# annotations
.annotation build Landroidx/annotation/Keep;
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "MultiContainerDialogView"


# instance fields
.field private configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

.field private final context:Landroid/content/Context;

.field private hzNestScrollView:Lcom/hozonauto/widget/HzNestScrollView;

.field private mBackIconResId:I

.field private mBottomLayoutContainer:Landroid/widget/LinearLayout;

.field private mBtnContainer:Landroid/widget/LinearLayout;

.field private mContentGravity:I

.field private mContentLayout:Landroid/widget/LinearLayout;

.field private mContentTextGravity:I

.field private mFirstBtnListener:Landroid/view/View$OnClickListener;

.field private mHeight:I

.field private mIconBack:Landroid/widget/ImageView;

.field private mIsUsedInFragment:Z

.field private mMultiBtnListener:Lcom/hozonauto/widget/interfaces/IMultiBtnClickListener;

.field private mOnDismissListener:Landroid/content/DialogInterface$OnDismissListener;

.field private mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

.field private mSecondBtnListener:Landroid/view/View$OnClickListener;

.field private mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

.field private mTitleBelowContainer:Landroid/widget/LinearLayout;

.field private mTitleLeftContainer:Landroid/widget/LinearLayout;

.field private mTitleRightContainer:Landroid/widget/LinearLayout;

.field private mTvSubTitle:Landroid/widget/TextView;

.field private mTvTitle:Landroid/widget/TextView;

.field private mTypeface:Landroid/graphics/Typeface;

.field private mWidth:I

.field private maxTotalHeight:I

.field private maxWidth:I

.field private minTotalHeight:I

.field private minWidth:I

.field private tvContent:Landroid/widget/TextView;


# direct methods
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

    .line 79
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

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

    .line 83
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4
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

    .line 87
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, 0x3

    .line 65
    iput p3, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mContentGravity:I

    const/16 p3, 0x11

    .line 66
    iput p3, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mContentTextGravity:I

    .line 88
    iput-object p1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->context:Landroid/content/Context;

    .line 89
    new-instance p1, Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p3

    invoke-direct {p1, p3}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;-><init>(Landroid/content/res/Configuration;)V

    iput-object p1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    const/4 p1, 0x1

    .line 90
    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 91
    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 92
    invoke-direct {p0, p2}, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->init(Landroid/util/AttributeSet;)V

    .line 93
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    sget p2, Lcom/hozon/R$layout;->multi_container_common_dialog:I

    const/4 p3, 0x0

    invoke-static {p1, p2, p3}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 94
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->initView(Landroid/view/View;)V

    .line 95
    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/widget/dialog/MultiContainerDialogView;)I
    .registers 1

    .line 47
    iget p0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mBackIconResId:I

    return p0
.end method

.method private constraitHeightMeasureSpec(I)I
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "heightMeasureSpec"
        }
    .end annotation

    .line 593
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 594
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 595
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "constraitHeightMeasureSpec height="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "  minTotal height="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->minTotalHeight:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " maxHeight="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->maxTotalHeight:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MultiContainerDialogView"

    invoke-static {v2, v1}, Lcom/hozonauto/widget/utils/ULog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 596
    iget v1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->minTotalHeight:I

    if-ge p1, v1, :cond_38

    :goto_36
    move p1, v1

    goto :goto_3d

    .line 598
    :cond_38
    iget v1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->maxTotalHeight:I

    if-le p1, v1, :cond_3d

    goto :goto_36

    .line 601
    :cond_3d
    :goto_3d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "constraitHeightMeasureSpec last height="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/hozonauto/widget/utils/ULog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 602
    invoke-static {p1, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    return p1
.end method

.method private constraitWidthMeasureSpec(I)I
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "widthMeasureSpec"
        }
    .end annotation

    .line 606
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 607
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 608
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "constraitHeightMeasureSpec width="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " maxWidth="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->maxWidth:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "minWidth="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->minWidth:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MultiContainerDialogView"

    invoke-static {v2, v1}, Lcom/hozonauto/widget/utils/ULog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 609
    iget v1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->minWidth:I

    if-ge p1, v1, :cond_38

    :goto_36
    move p1, v1

    goto :goto_3d

    .line 611
    :cond_38
    iget v1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->maxWidth:I

    if-le p1, v1, :cond_3d

    goto :goto_36

    .line 615
    :cond_3d
    :goto_3d
    invoke-static {p1, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    return p1
.end method

.method private init(Landroid/util/AttributeSet;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "attrs"
        }
    .end annotation

    .line 528
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->context:Landroid/content/Context;

    sget-object v1, Lcom/hozon/R$styleable;->StandardDialogStyle:[I

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 531
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 532
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozon/R$font;->fzlt_black_simple:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getFont(I)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTypeface:Landroid/graphics/Typeface;

    .line 538
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/hozon/utils/ScreenUtils;->isLandProduct(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_52

    .line 539
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozon/R$dimen;->px_272:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->maxTotalHeight:I

    .line 540
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozon/R$dimen;->px_118:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->minTotalHeight:I

    .line 541
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozon/R$dimen;->px_208:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->minWidth:I

    .line 542
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozon/R$dimen;->px_416:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->maxWidth:I

    goto :goto_82

    .line 544
    :cond_52
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozon/R$dimen;->px_242:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->maxTotalHeight:I

    .line 545
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozon/R$dimen;->px_102:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->minTotalHeight:I

    .line 546
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozon/R$dimen;->px_192:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->minWidth:I

    .line 547
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozon/R$dimen;->px_336:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->maxWidth:I

    :goto_82
    return-void
.end method

.method private initFirstBtn(Ljava/lang/String;I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "primaryBtnText",
            "primaryBtnStyle"
        }
    .end annotation

    .line 502
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/btn/ContainerButton;->setText(Ljava/lang/String;)V

    .line 503
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p1, p2}, Lcom/hozonauto/widget/btn/ContainerButton;->setBtnStyle(I)V

    return-void
.end method

.method private initSecondBtn(Ljava/lang/String;I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "secondaryBtnText",
            "secondaryBtnStyle"
        }
    .end annotation

    .line 511
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/btn/ContainerButton;->setText(Ljava/lang/String;)V

    .line 512
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p1, p2}, Lcom/hozonauto/widget/btn/ContainerButton;->setBtnStyle(I)V

    return-void
.end method

.method private initView(Landroid/view/View;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 100
    sget v0, Lcom/hozon/R$id;->tv_title:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTvTitle:Landroid/widget/TextView;

    .line 101
    sget v0, Lcom/hozon/R$id;->tv_subTitle:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTvSubTitle:Landroid/widget/TextView;

    .line 102
    sget v0, Lcom/hozon/R$id;->layout_content:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mContentLayout:Landroid/widget/LinearLayout;

    .line 103
    sget v0, Lcom/hozon/R$id;->primary_btn:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/widget/btn/ContainerButton;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    .line 104
    sget v0, Lcom/hozon/R$id;->secondary_btn:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/widget/btn/ContainerButton;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    .line 105
    sget v0, Lcom/hozon/R$id;->dialog_btn_layout:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mBtnContainer:Landroid/widget/LinearLayout;

    .line 106
    sget v0, Lcom/hozon/R$id;->layout_title_left_container:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTitleLeftContainer:Landroid/widget/LinearLayout;

    .line 107
    sget v0, Lcom/hozon/R$id;->layout_title_right_container:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTitleRightContainer:Landroid/widget/LinearLayout;

    .line 108
    sget v0, Lcom/hozon/R$id;->layout_title_below_container:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTitleBelowContainer:Landroid/widget/LinearLayout;

    .line 109
    sget v0, Lcom/hozon/R$id;->layout_bottom_container:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mBottomLayoutContainer:Landroid/widget/LinearLayout;

    .line 110
    sget v0, Lcom/hozon/R$id;->dialog_scrollView:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/widget/HzNestScrollView;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->hzNestScrollView:Lcom/hozonauto/widget/HzNestScrollView;

    .line 111
    sget v0, Lcom/hozon/R$id;->iv_back:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mIconBack:Landroid/widget/ImageView;

    .line 112
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTvTitle:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->px_16:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLineHeight(I)V

    .line 113
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTvSubTitle:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->px_14:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLineHeight(I)V

    .line 114
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTvTitle:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setSingleLine(Z)V

    return-void
.end method

.method static synthetic lambda$setOnPrimaryBtnClickListener$0(Landroid/view/View$OnClickListener;Landroid/view/View;)V
    .registers 2

    .line 389
    invoke-interface {p0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    return-void
.end method

.method static synthetic lambda$setOnSecondaryBtnClickListener$1(Landroid/view/View$OnClickListener;Landroid/view/View;)V
    .registers 2

    .line 402
    invoke-interface {p0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    return-void
.end method

.method private setOtherContainerSize(Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "visibleViewGroup",
            "invisibleViewGroup"
        }
    .end annotation

    .line 638
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getMeasuredWidth()I

    move-result v0

    .line 639
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getMeasuredHeight()I

    move-result p1

    .line 642
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout$LayoutParams;

    .line 643
    iput v0, v1, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 644
    iput p1, v1, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 645
    invoke-virtual {p2, v1}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x4

    .line 646
    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->setVisibility(I)V

    return-void
.end method

.method private setScrollViewHeight(IIILandroidx/core/widget/NestedScrollView;)I
    .registers 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "heightMeasureSpec",
            "childTotalHeight",
            "actualScrollViewHeight",
            "scrollView"
        }
    .end annotation

    .line 660
    sget v0, Lcom/hozon/R$dimen;->px_52:I

    if-nez p4, :cond_5

    return p1

    .line 664
    :cond_5
    iget-object v1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mBottomLayoutContainer:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    if-eqz v1, :cond_11

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v1

    if-eq v1, v2, :cond_27

    :cond_11
    iget-object v1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTvTitle:Landroid/widget/TextView;

    if-eqz v1, :cond_29

    iget-object v3, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTvSubTitle:Landroid/widget/TextView;

    if-eqz v3, :cond_29

    .line 665
    invoke-virtual {v1}, Landroid/widget/TextView;->getVisibility()I

    move-result v1

    if-ne v1, v2, :cond_29

    iget-object v1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTvSubTitle:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getVisibility()I

    move-result v1

    if-ne v1, v2, :cond_29

    .line 666
    :cond_27
    sget v0, Lcom/hozon/R$dimen;->px_40:I

    .line 668
    :cond_29
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    .line 669
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "viewSpaceHeight = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "MultiContainerDialogView"

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    add-int/2addr p2, v0

    .line 671
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setScrollViewHeight actualTotalHeight="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "    maxTotalHeight="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->maxTotalHeight:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "  minTotalHeight ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->minTotalHeight:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 672
    invoke-virtual {p4}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 673
    iget-object v1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTvTitle:Landroid/widget/TextView;

    if-eqz v1, :cond_8f

    iget-object v4, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTvSubTitle:Landroid/widget/TextView;

    if-eqz v4, :cond_8f

    invoke-virtual {v1}, Landroid/widget/TextView;->getVisibility()I

    move-result v1

    if-ne v1, v2, :cond_8f

    iget-object v1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTvSubTitle:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getVisibility()I

    move-result v1

    if-ne v1, v2, :cond_8f

    const/4 v1, 0x0

    .line 674
    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 677
    :cond_8f
    iget v1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->maxTotalHeight:I

    const/high16 v2, 0x40000000    # 2.0f

    if-le p2, v1, :cond_c6

    sub-int/2addr p2, p3

    sub-int/2addr v1, p2

    .line 679
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/hozon/R$dimen;->px_8:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    add-int/2addr v1, p1

    .line 680
    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 681
    invoke-virtual {p4, v0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 683
    iget p1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->maxTotalHeight:I

    invoke-static {p1, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    .line 686
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    .line 687
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "setScrollViewHeight height1 ="

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v3, p2}, Lcom/hozonauto/widget/utils/ULog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_122

    .line 689
    :cond_c6
    iget v1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->minTotalHeight:I

    if-gt p2, v1, :cond_105

    sub-int/2addr p2, p3

    sub-int/2addr v1, p2

    .line 692
    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 693
    invoke-virtual {p4, v0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 694
    iget p1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mContentGravity:I

    const/16 p2, 0x11

    if-ne p1, p2, :cond_e6

    .line 695
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mContentLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout$LayoutParams;

    .line 696
    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 697
    iget-object p2, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mContentLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 699
    :cond_e6
    iget p1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->minTotalHeight:I

    invoke-static {p1, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    .line 702
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    .line 703
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "setScrollViewHeight height2 ="

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v3, p2}, Lcom/hozonauto/widget/utils/ULog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_122

    .line 705
    :cond_105
    iput p3, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 706
    invoke-virtual {p4, v0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 707
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    .line 708
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "setScrollViewHeight height3 ="

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v3, p2}, Lcom/hozonauto/widget/utils/ULog;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_122
    return p1
.end method

.method private setTitleContainerSize()V
    .registers 3

    .line 623
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTitleLeftContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_18

    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTitleRightContainer:Landroid/widget/LinearLayout;

    .line 624
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_18

    .line 625
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTitleLeftContainer:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTitleRightContainer:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->setOtherContainerSize(Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V

    goto :goto_2f

    .line 626
    :cond_18
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTitleRightContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_2f

    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTitleLeftContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_2f

    .line 627
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTitleRightContainer:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTitleLeftContainer:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->setOtherContainerSize(Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V

    :cond_2f
    :goto_2f
    return-void
.end method


# virtual methods
.method protected addContentView(Landroid/view/View;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "contentView"
        }
    .end annotation

    if-eqz p1, :cond_19

    .line 347
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_d

    .line 349
    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 351
    :cond_d
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mContentLayout:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_19

    .line 352
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 353
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mContentLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_19
    return-void
.end method

.method public addInnerView(Landroid/view/View;Landroid/view/ViewGroup;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "view",
            "viewGroup"
        }
    .end annotation

    .line 220
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_b

    .line 222
    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_b
    const/4 v0, 0x0

    .line 224
    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 226
    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method

.method public addViewToBottomContainer(Landroid/view/View;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 181
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mBottomLayoutContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->addInnerView(Landroid/view/View;Landroid/view/ViewGroup;)V

    return-void
.end method

.method public addViewToTitleBelowContainer(Landroid/view/View;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 209
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTitleBelowContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->addInnerView(Landroid/view/View;Landroid/view/ViewGroup;)V

    return-void
.end method

.method public addViewToTitleLeftContainer(Landroid/view/View;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 191
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTitleLeftContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->addInnerView(Landroid/view/View;Landroid/view/ViewGroup;)V

    return-void
.end method

.method public addViewToTitleRightContainer(Landroid/view/View;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 200
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTitleRightContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->addInnerView(Landroid/view/View;Landroid/view/ViewGroup;)V

    return-void
.end method

.method public buildBtn(ILjava/lang/String;III)Lcom/hozonauto/widget/btn/ContainerButton;
    .registers 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "btnStyle",
            "btnText",
            "btnWidth",
            "btnNum",
            "btnIndex"
        }
    .end annotation

    .line 450
    new-instance v0, Lcom/hozonauto/widget/btn/ContainerButton;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/hozonauto/widget/btn/ContainerButton;-><init>(Landroid/content/Context;)V

    .line 451
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, p3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 452
    sget p3, Lcom/hozon/R$dimen;->px_8:I

    const/4 v2, 0x1

    if-ne p4, v2, :cond_1a

    const/16 p3, 0x11

    .line 455
    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->setGravity(I)V

    goto :goto_2a

    :cond_1a
    if-lt p5, v2, :cond_2a

    .line 458
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p4

    invoke-virtual {p4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    invoke-virtual {p4, p3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p3

    iput p3, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 461
    :cond_2a
    :goto_2a
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 462
    invoke-virtual {v0, p2}, Lcom/hozonauto/widget/btn/ContainerButton;->setText(Ljava/lang/String;)V

    .line 463
    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/btn/ContainerButton;->setBtnStyle(I)V

    .line 464
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 465
    new-instance p1, Lcom/hozonauto/widget/dialog/-$$Lambda$MultiContainerDialogView$uBJU4xM-DHtq1i6SUW_vovWKfg8;

    invoke-direct {p1, p0, p5, v0}, Lcom/hozonauto/widget/dialog/-$$Lambda$MultiContainerDialogView$uBJU4xM-DHtq1i6SUW_vovWKfg8;-><init>(Lcom/hozonauto/widget/dialog/MultiContainerDialogView;ILcom/hozonauto/widget/btn/ContainerButton;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method protected getContentText()Ljava/lang/String;
    .registers 2

    .line 333
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->tvContent:Landroid/widget/TextView;

    if-eqz v0, :cond_d

    .line 334
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_d
    const-string v0, ""

    return-object v0
.end method

.method public getSubTitle()Ljava/lang/String;
    .registers 2

    .line 266
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTvSubTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_d

    .line 267
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_d
    const-string v0, ""

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .registers 2

    .line 253
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTvTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_d

    .line 254
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_d
    const-string v0, ""

    return-object v0
.end method

.method public synthetic lambda$buildBtn$2$MultiContainerDialogView(ILcom/hozonauto/widget/btn/ContainerButton;Landroid/view/View;)V
    .registers 4

    .line 466
    iget-object p3, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mMultiBtnListener:Lcom/hozonauto/widget/interfaces/IMultiBtnClickListener;

    if-eqz p3, :cond_9

    add-int/lit8 p1, p1, 0x1

    .line 467
    invoke-interface {p3, p1, p2}, Lcom/hozonauto/widget/interfaces/IMultiIconClickListener;->onClick(ILandroid/view/View;)V

    :cond_9
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newConfig"
        }
    .end annotation

    .line 118
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onConfigurationChanged config:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " title:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MultiContainerDialogView"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 119
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isThemeChanged(Landroid/content/res/Configuration;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_6f

    .line 120
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->tvContent:Landroid/widget/TextView;

    if-eqz v0, :cond_3a

    .line 121
    iget-object v2, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->context:Landroid/content/Context;

    sget v3, Lcom/hozon/R$color;->neutral_color_text_primary:I

    invoke-static {v2, v3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 123
    :cond_3a
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTvTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_4b

    .line 124
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$color;->neutral_color_text_primary:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 126
    :cond_4b
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTvSubTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_5c

    .line 127
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$color;->neutral_color_text_primary:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 129
    :cond_5c
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 130
    sget v0, Lcom/hozon/R$drawable;->dialog_bg:I

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 131
    iget v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mBackIconResId:I

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2}, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->setBackIconRes(ILjava/lang/String;)V

    .line 132
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->hzNestScrollView:Lcom/hozonauto/widget/HzNestScrollView;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/HzNestScrollView;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 134
    :cond_6f
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isScaleChanged(Landroid/content/res/Configuration;)Z

    move-result p1

    if-eqz p1, :cond_93

    .line 135
    sget p1, Lcom/hozon/R$dimen;->body_small:I

    const/4 v0, 0x2

    new-array v0, v0, [Landroid/widget/TextView;

    iget-object v2, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->tvContent:Landroid/widget/TextView;

    aput-object v2, v0, v1

    iget-object v2, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTvSubTitle:Landroid/widget/TextView;

    const/4 v3, 0x1

    aput-object v2, v0, v3

    invoke-static {p1, v0}, Lcom/hozonauto/widget/utils/FontUtils;->setTextSizeByFontScale(I[Landroid/widget/TextView;)V

    .line 136
    sget p1, Lcom/hozon/R$dimen;->body_medium:I

    new-array v0, v3, [Landroid/widget/TextView;

    iget-object v2, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTvTitle:Landroid/widget/TextView;

    aput-object v2, v0, v1

    invoke-static {p1, v0}, Lcom/hozonauto/widget/utils/FontUtils;->setTextSizeByFontScale(I[Landroid/widget/TextView;)V

    :cond_93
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

    const/4 v0, 0x0

    .line 557
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    if-nez v1, :cond_a

    return-void

    .line 559
    :cond_a
    iget v2, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mWidth:I

    if-lez v2, :cond_18

    .line 560
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result p1

    .line 561
    iget v2, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mWidth:I

    invoke-static {v2, p1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    :cond_18
    const/4 v8, 0x0

    const/4 v2, 0x0

    move v9, v0

    move v10, v9

    move-object v11, v2

    .line 564
    :goto_1d
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_72

    .line 565
    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v12

    const/4 v7, 0x0

    move-object v2, p0

    move-object v3, v12

    move v4, p1

    move v5, v8

    move v6, p2

    .line 566
    invoke-virtual/range {v2 .. v7}, Landroid/widget/LinearLayout;->measureChildWithMargins(Landroid/view/View;IIII)V

    .line 567
    instance-of v2, v12, Landroidx/core/widget/NestedScrollView;

    if-eqz v2, :cond_60

    .line 568
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v2

    .line 569
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v3

    .line 570
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcom/hozon/R$dimen;->px_16:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v4

    float-to-int v4, v4

    sub-int/2addr v2, v4

    if-lez v2, :cond_55

    .line 572
    invoke-static {v2, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 573
    invoke-virtual {v12, v2, p2}, Landroid/view/View;->measure(II)V

    .line 575
    :cond_55
    move-object v2, v12

    check-cast v2, Landroidx/core/widget/NestedScrollView;

    .line 576
    iget-object v3, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mContentLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result v3

    move-object v11, v2

    move v10, v3

    .line 579
    :cond_60
    invoke-virtual {v12}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_6f

    instance-of v2, v12, Landroid/widget/ImageView;

    if-nez v2, :cond_6f

    .line 580
    invoke-virtual {v12}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    add-int/2addr v9, v2

    :cond_6f
    add-int/lit8 v0, v0, 0x1

    goto :goto_1d

    .line 584
    :cond_72
    invoke-direct {p0}, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->setTitleContainerSize()V

    if-eqz v11, :cond_7b

    .line 586
    invoke-direct {p0, p2, v9, v10, v11}, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->setScrollViewHeight(IIILandroidx/core/widget/NestedScrollView;)I

    move-result p2

    .line 589
    :cond_7b
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    return-void
.end method

.method public registerMultiBtnClickListener(Lcom/hozonauto/widget/interfaces/IMultiBtnClickListener;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .line 494
    iput-object p1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mMultiBtnListener:Lcom/hozonauto/widget/interfaces/IMultiBtnClickListener;

    return-void
.end method

.method public setBackIconCdes(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cdes"
        }
    .end annotation

    .line 431
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mIconBack:Landroid/widget/ImageView;

    if-eqz v0, :cond_7

    .line 432
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_7
    return-void
.end method

.method protected setBackIconClickListener(Lcom/hozonauto/widget/interfaces/IIconClickListener;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    if-eqz p1, :cond_e

    .line 165
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mIconBack:Landroid/widget/ImageView;

    if-eqz v0, :cond_e

    .line 166
    new-instance v1, Lcom/hozonauto/widget/dialog/MultiContainerDialogView$1;

    invoke-direct {v1, p0, p1}, Lcom/hozonauto/widget/dialog/MultiContainerDialogView$1;-><init>(Lcom/hozonauto/widget/dialog/MultiContainerDialogView;Lcom/hozonauto/widget/interfaces/IIconClickListener;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_e
    return-void
.end method

.method protected setBackIconRes(ILjava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "res",
            "cdes"
        }
    .end annotation

    .line 146
    iput p1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mBackIconResId:I

    .line 147
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mIconBack:Landroid/widget/ImageView;

    if-eqz v0, :cond_22

    if-eqz p1, :cond_1d

    const/4 v1, 0x0

    .line 149
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 150
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mIconBack:Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 151
    invoke-virtual {p0, p2}, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->setBackIconCdes(Ljava/lang/String;)V

    goto :goto_22

    :cond_1d
    const/16 p1, 0x8

    .line 153
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_22
    :goto_22
    return-void
.end method

.method protected setBackIconVisible(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "visible"
        }
    .end annotation

    .line 159
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mIconBack:Landroid/widget/ImageView;

    if-eqz v0, :cond_7

    .line 160
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_7
    return-void
.end method

.method public setBtnText(ILjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "index",
            "text"
        }
    .end annotation

    .line 478
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mBtnContainer:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_19

    if-ltz p1, :cond_19

    .line 479
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-lt p1, v0, :cond_d

    goto :goto_19

    .line 482
    :cond_d
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mBtnContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/widget/btn/ContainerButton;

    .line 483
    invoke-virtual {p1, p2}, Lcom/hozonauto/widget/btn/ContainerButton;->setText(Ljava/lang/String;)V

    nop

    :cond_19
    :goto_19
    return-void
.end method

.method protected setContentGravity(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "gravity"
        }
    .end annotation

    .line 365
    iput p1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mContentGravity:I

    .line 366
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mContentLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setGravity(I)V

    return-void
.end method

.method protected setContentText(Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "content"
        }
    .end annotation

    .line 309
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 312
    :cond_7
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->tvContent:Landroid/widget/TextView;

    if-nez v0, :cond_41

    .line 313
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->tvContent:Landroid/widget/TextView;

    .line 314
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 315
    iget-object v1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->tvContent:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 317
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->tvContent:Landroid/widget/TextView;

    sget v1, Lcom/hozon/R$style;->HozonTheme_TextAppearance_Body_Small_Regular:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextAppearance(I)V

    .line 318
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->tvContent:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->context:Landroid/content/Context;

    sget v2, Lcom/hozon/R$color;->neutral_color_text_primary:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 319
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->tvContent:Landroid/widget/TextView;

    iget v1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mContentTextGravity:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 320
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->tvContent:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->addContentView(Landroid/view/View;)V

    .line 322
    :cond_41
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->tvContent:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected setContentTextGravity(I)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "gravity"
        }
    .end annotation

    .line 326
    iput p1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mContentTextGravity:I

    return-void
.end method

.method public setMinHeight(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "minHeight"
        }
    .end annotation

    .line 746
    iput p1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->minTotalHeight:I

    const-string p1, "MultiContainerDialogView"

    const-string v0, "setMinHeight: is called"

    .line 747
    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected setOnPrimaryBtnClickListener(Landroid/view/View$OnClickListener;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .line 387
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    if-eqz v0, :cond_e

    if-eqz p1, :cond_e

    .line 388
    new-instance v1, Lcom/hozonauto/widget/dialog/-$$Lambda$MultiContainerDialogView$wLI00hpjsjf8eCbD3dZv3QJj3Nw;

    invoke-direct {v1, p1}, Lcom/hozonauto/widget/dialog/-$$Lambda$MultiContainerDialogView$wLI00hpjsjf8eCbD3dZv3QJj3Nw;-><init>(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_e
    return-void
.end method

.method protected setOnSecondaryBtnClickListener(Landroid/view/View$OnClickListener;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    .line 400
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    if-eqz v0, :cond_e

    if-eqz p1, :cond_e

    .line 401
    new-instance v1, Lcom/hozonauto/widget/dialog/-$$Lambda$MultiContainerDialogView$ZDUV_i3I8YQNDihq7Dio7zKO8yM;

    invoke-direct {v1, p1}, Lcom/hozonauto/widget/dialog/-$$Lambda$MultiContainerDialogView$ZDUV_i3I8YQNDihq7Dio7zKO8yM;-><init>(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_e
    return-void
.end method

.method public setPrimaryBtnClickable(Z)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "clickable"
        }
    .end annotation

    .line 719
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    if-eqz v0, :cond_c

    .line 720
    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/btn/ContainerButton;->setCanClick(Z)V

    .line 721
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/hozonauto/widget/btn/ContainerButton;->mIsInDialog:Z

    :cond_c
    return-void
.end method

.method protected setPrimaryBtnText(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "btnText"
        }
    .end annotation

    .line 413
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_d

    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mPrimaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    if-eqz v0, :cond_d

    .line 414
    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/btn/ContainerButton;->setText(Ljava/lang/String;)V

    :cond_d
    return-void
.end method

.method public setSecondaryBtnClickable(Z)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "clickable"
        }
    .end annotation

    .line 738
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    if-eqz v0, :cond_c

    .line 739
    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/btn/ContainerButton;->setCanClick(Z)V

    .line 740
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/hozonauto/widget/btn/ContainerButton;->mIsInDialog:Z

    :cond_c
    return-void
.end method

.method public setSecondaryBtnText(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "btnText"
        }
    .end annotation

    .line 425
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_d

    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mSecondaryBtn:Lcom/hozonauto/widget/btn/ContainerButton;

    if-eqz v0, :cond_d

    .line 426
    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/btn/ContainerButton;->setText(Ljava/lang/String;)V

    :cond_d
    return-void
.end method

.method public setSubTitle(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "text"
        }
    .end annotation

    .line 279
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTvSubTitle:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    .line 282
    :cond_5
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_17

    .line 283
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTvSubTitle:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 284
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTvSubTitle:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1e

    .line 286
    :cond_17
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTvSubTitle:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_1e
    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "title"
        }
    .end annotation

    .line 236
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTvTitle:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    .line 239
    :cond_5
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_17

    .line 240
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTvTitle:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 241
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTvTitle:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1e

    .line 243
    :cond_17
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mTvTitle:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_1e
    return-void
.end method

.method public setWidthAndHeight(II)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "width",
            "height"
        }
    .end annotation

    .line 727
    iput p1, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mWidth:I

    .line 728
    iput p2, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mHeight:I

    .line 729
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "setWidthAndHeight: mWdith ="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mWidth:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "mHeight="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/hozonauto/widget/dialog/MultiContainerDialogView;->mHeight:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "MultiContainerDialogView"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public startDialogInAnim(Landroid/content/Context;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 373
    new-instance v0, Landroid/view/animation/AnimationSet;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    .line 374
    sget v1, Lcom/hozon/R$anim;->dialog_alpha_in:I

    invoke-static {p1, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v1

    check-cast v1, Landroid/view/animation/AlphaAnimation;

    .line 375
    sget v2, Lcom/hozon/R$anim;->dialog_scale_in:I

    invoke-static {p1, v2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p1

    check-cast p1, Landroid/view/animation/ScaleAnimation;

    .line 376
    invoke-virtual {v0, v1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 377
    invoke-virtual {v0, p1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 378
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public startDialogOutAnim(Landroid/content/Context;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 295
    new-instance v0, Landroid/view/animation/AnimationSet;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    .line 296
    sget v1, Lcom/hozon/R$anim;->dialog_alpha_out:I

    invoke-static {p1, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v1

    check-cast v1, Landroid/view/animation/AlphaAnimation;

    .line 297
    sget v2, Lcom/hozon/R$anim;->dialog_scale_out:I

    invoke-static {p1, v2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p1

    check-cast p1, Landroid/view/animation/ScaleAnimation;

    .line 298
    invoke-virtual {v0, v1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 299
    invoke-virtual {v0, p1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 300
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method
