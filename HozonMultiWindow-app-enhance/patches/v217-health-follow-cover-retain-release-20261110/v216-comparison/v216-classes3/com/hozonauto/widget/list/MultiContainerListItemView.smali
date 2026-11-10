.class public Lcom/hozonauto/widget/list/MultiContainerListItemView;
.super Lcom/hozonauto/widget/list/BaseListItemView;
.source "MultiContainerListItemView.java"


# annotations
.annotation build Landroidx/annotation/Keep;
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "MultiContainerListItemView"


# instance fields
.field private final configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

.field private mBelowAssitContainer:Landroid/widget/LinearLayout;

.field private mBelowTitleContainer:Landroid/widget/LinearLayout;

.field private mContentDescription:Ljava/lang/String;

.field private mIsTitleSingleLine:Z

.field private mItemClickListener:Lcom/hozonauto/widget/interfaces/IOnItemClickListener;

.field private mLeftContainer:Landroid/widget/LinearLayout;

.field private mRightContainer:Landroid/widget/LinearLayout;

.field private mTitleCDesc:Ljava/lang/String;

.field private mTitleLayout:Landroid/widget/LinearLayout;

.field private mTitleLeftContainer:Landroid/widget/LinearLayout;

.field private mTitleRight1Container:Landroid/widget/LinearLayout;

.field private mTitleRight2Container:Landroid/widget/LinearLayout;

.field private mView:Landroid/view/View;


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

    .line 52
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/list/MultiContainerListItemView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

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

    .line 56
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/widget/list/MultiContainerListItemView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 5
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

    .line 60
    invoke-direct {p0, p1, p2, p3}, Lcom/hozonauto/widget/list/BaseListItemView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const-string p3, ""

    .line 36
    iput-object p3, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mContentDescription:Ljava/lang/String;

    .line 61
    new-instance p3, Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-direct {p3, v0}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;-><init>(Landroid/content/res/Configuration;)V

    iput-object p3, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    const/4 p3, 0x1

    .line 62
    invoke-virtual {p0, p3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 63
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/widget/list/MultiContainerListItemView;->initAttrs(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 64
    sget p2, Lcom/hozon/R$layout;->multi_container_list_item:I

    const/4 p3, 0x0

    invoke-static {p1, p2, p3}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mView:Landroid/view/View;

    .line 65
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/list/MultiContainerListItemView;->bindUI(Landroid/view/View;)V

    .line 66
    iget-object p1, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mView:Landroid/view/View;

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private addInnerView(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "inflater",
            "res",
            "viewGroup"
        }
    .end annotation

    const/4 v0, 0x0

    .line 462
    invoke-virtual {p3, v0}, Landroid/view/ViewGroup;->setVisibility(I)V

    const/4 v0, 0x1

    .line 463
    invoke-virtual {p1, p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    return-void
.end method

.method private bindUI(Landroid/view/View;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    if-nez p1, :cond_3

    return-void

    .line 160
    :cond_3
    sget v0, Lcom/hozon/R$id;->tv_title:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvTitle:Landroid/widget/TextView;

    .line 161
    sget v0, Lcom/hozon/R$id;->tv_assist:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvAssist:Landroid/widget/TextView;

    .line 162
    sget v0, Lcom/hozon/R$id;->layout_left_container:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mLeftContainer:Landroid/widget/LinearLayout;

    .line 163
    sget v0, Lcom/hozon/R$id;->layout_right_container:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mRightContainer:Landroid/widget/LinearLayout;

    .line 164
    sget v0, Lcom/hozon/R$id;->title_layout:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mTitleLayout:Landroid/widget/LinearLayout;

    .line 165
    sget v0, Lcom/hozon/R$id;->layout_title_left_container:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mTitleLeftContainer:Landroid/widget/LinearLayout;

    .line 166
    sget v0, Lcom/hozon/R$id;->layout_title_right1_container:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mTitleRight1Container:Landroid/widget/LinearLayout;

    .line 167
    sget v0, Lcom/hozon/R$id;->layout_title_right2_container:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mTitleRight2Container:Landroid/widget/LinearLayout;

    .line 168
    sget v0, Lcom/hozon/R$id;->layout_below_title_container:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mBelowTitleContainer:Landroid/widget/LinearLayout;

    .line 169
    sget v0, Lcom/hozon/R$id;->layout_below_assit_text_container:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mBelowAssitContainer:Landroid/widget/LinearLayout;

    .line 170
    iget-object p1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvTitle:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->px_14:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLineHeight(I)V

    .line 171
    iget-object p1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvAssist:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->px_12:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLineHeight(I)V

    .line 172
    iget-object p1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTitle:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/list/MultiContainerListItemView;->setTitle(Ljava/lang/String;)V

    .line 173
    iget-object p1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mAssitText:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/list/MultiContainerListItemView;->setAssitText(Ljava/lang/String;)V

    .line 174
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozon/R$dimen;->px_8:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->px_8:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, p1, v1, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    return-void
.end method

.method private initAttrs(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 5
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

    .line 113
    sget-object v0, Lcom/hozon/R$styleable;->SingleLineItemViewStyle:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 114
    sget p2, Lcom/hozon/R$styleable;->SingleLineItemViewStyle_hz_title:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTitle:Ljava/lang/String;

    .line 115
    sget p2, Lcom/hozon/R$styleable;->SingleLineItemViewStyle_hz_assitText:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mAssitText:Ljava/lang/String;

    .line 116
    sget p2, Lcom/hozon/R$styleable;->SingleLineItemViewStyle_hz_titleSingeLine:I

    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mIsTitleSingleLine:Z

    .line 117
    sget p2, Lcom/hozon/R$styleable;->SingleLineItemViewStyle_hz_maxCharSize:I

    const/4 v1, -0x1

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mMaxCharSize:I

    .line 118
    sget p2, Lcom/hozon/R$styleable;->SingleLineItemViewStyle_hz_charConvertSize:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mCharConvertSize:I

    .line 119
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 120
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p1

    if-eqz p1, :cond_43

    .line 121
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mContentDescription:Ljava/lang/String;

    .line 123
    :cond_43
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p2, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mContentDescription:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "$HozonWidget_MultiContainerListItemView"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$setTitleClickListener$0(Landroid/view/View$OnClickListener;Landroid/view/View;)V
    .registers 2

    .line 412
    invoke-interface {p0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    return-void
.end method


# virtual methods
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

    .line 447
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_b

    .line 449
    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_b
    const/4 v0, 0x0

    .line 451
    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 453
    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method

.method public addViewToBelowAssitContainer(Landroid/view/LayoutInflater;I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "inflater",
            "res"
        }
    .end annotation

    .line 293
    iget-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mBelowAssitContainer:Landroid/widget/LinearLayout;

    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/widget/list/MultiContainerListItemView;->addInnerView(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;)V

    return-void
.end method

.method public addViewToBelowAssitContainer(Landroid/view/View;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 286
    iget-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mBelowAssitContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/widget/list/MultiContainerListItemView;->addInnerView(Landroid/view/View;Landroid/view/ViewGroup;)V

    return-void
.end method

.method public addViewToBelowTitleContainer(Landroid/view/LayoutInflater;I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "inflater",
            "res"
        }
    .end annotation

    .line 268
    iget-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mBelowTitleContainer:Landroid/widget/LinearLayout;

    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/widget/list/MultiContainerListItemView;->addInnerView(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;)V

    return-void
.end method

.method public addViewToBelowTitleContainer(Landroid/view/View;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 277
    iget-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mBelowTitleContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/widget/list/MultiContainerListItemView;->addInnerView(Landroid/view/View;Landroid/view/ViewGroup;)V

    return-void
.end method

.method public addViewToLeftContainer(Landroid/view/LayoutInflater;I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "inflater",
            "res"
        }
    .end annotation

    .line 210
    iget-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mLeftContainer:Landroid/widget/LinearLayout;

    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/widget/list/MultiContainerListItemView;->addInnerView(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;)V

    return-void
.end method

.method public addViewToLeftContainer(Landroid/view/View;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 203
    iget-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mLeftContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/widget/list/MultiContainerListItemView;->addInnerView(Landroid/view/View;Landroid/view/ViewGroup;)V

    return-void
.end method

.method public addViewToRightContainer(Landroid/view/LayoutInflater;I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "inflater",
            "res"
        }
    .end annotation

    .line 226
    iget-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mRightContainer:Landroid/widget/LinearLayout;

    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/widget/list/MultiContainerListItemView;->addInnerView(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;)V

    return-void
.end method

.method public addViewToRightContainer(Landroid/view/View;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 219
    iget-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mRightContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/widget/list/MultiContainerListItemView;->addInnerView(Landroid/view/View;Landroid/view/ViewGroup;)V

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

    .line 235
    iget-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mTitleLeftContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/widget/list/MultiContainerListItemView;->addInnerView(Landroid/view/View;Landroid/view/ViewGroup;)V

    return-void
.end method

.method public addViewToTitleRight1Container(Landroid/view/View;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 244
    iget-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mTitleRight1Container:Landroid/widget/LinearLayout;

    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/widget/list/MultiContainerListItemView;->addInnerView(Landroid/view/View;Landroid/view/ViewGroup;)V

    return-void
.end method

.method public addViewToTitleRight2Container(Landroid/view/LayoutInflater;I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "inflater",
            "res"
        }
    .end annotation

    .line 261
    iget-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mTitleRight2Container:Landroid/widget/LinearLayout;

    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/widget/list/MultiContainerListItemView;->addInnerView(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;)V

    return-void
.end method

.method public addViewToTitleRight2Container(Landroid/view/View;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 253
    iget-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mTitleRight2Container:Landroid/widget/LinearLayout;

    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/widget/list/MultiContainerListItemView;->addInnerView(Landroid/view/View;Landroid/view/ViewGroup;)V

    return-void
.end method

.method public getTitle()Ljava/lang/String;
    .registers 2

    .line 487
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_d

    .line 488
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_d
    const-string v0, ""

    return-object v0
.end method

.method public getTitleContentDescription()Ljava/lang/String;
    .registers 2

    .line 433
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_d

    .line 434
    invoke-virtual {v0}, Landroid/widget/TextView;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_d
    const-string v0, ""

    return-object v0
.end method

.method public synthetic lambda$setOnItemClickListener$1$MultiContainerListItemView(Landroid/view/View;)V
    .registers 3

    .line 503
    iget-object p1, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mItemClickListener:Lcom/hozonauto/widget/interfaces/IOnItemClickListener;

    iget-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mView:Landroid/view/View;

    invoke-interface {p1, v0}, Lcom/hozonauto/widget/interfaces/IOnItemClickListener;->itemClick(Landroid/view/View;)V

    return-void
.end method

.method protected onAttachedToWindow()V
    .registers 2

    .line 128
    invoke-super {p0}, Lcom/hozonauto/widget/list/BaseListItemView;->onAttachedToWindow()V

    .line 129
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/list/MultiContainerListItemView;->onConfigurationChanged(Landroid/content/res/Configuration;)V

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

    .line 134
    invoke-super {p0, p1}, Lcom/hozonauto/widget/list/BaseListItemView;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 135
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onConfigurationChanged config:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " title:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTitle:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MultiContainerListItemView"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    iget-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isThemeChanged(Landroid/content/res/Configuration;)Z

    move-result v0

    if-eqz v0, :cond_4d

    .line 137
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_3c

    .line 138
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->neutral_color_text_primary:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 140
    :cond_3c
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvAssist:Landroid/widget/TextView;

    if-eqz v0, :cond_4d

    .line 141
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->neutral_color_text_secondary:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 144
    :cond_4d
    iget-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isScaleChanged(Landroid/content/res/Configuration;)Z

    move-result p1

    if-eqz p1, :cond_6d

    .line 145
    sget p1, Lcom/hozon/R$dimen;->body_medium:I

    const/4 v0, 0x1

    new-array v1, v0, [Landroid/widget/TextView;

    iget-object v2, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvTitle:Landroid/widget/TextView;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {p1, v1}, Lcom/hozonauto/widget/utils/FontUtils;->setTextSizeByFontScale(I[Landroid/widget/TextView;)V

    .line 146
    sget p1, Lcom/hozon/R$dimen;->body_small:I

    new-array v0, v0, [Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvAssist:Landroid/widget/TextView;

    aput-object v1, v0, v3

    invoke-static {p1, v0}, Lcom/hozonauto/widget/utils/FontUtils;->setTextSizeByFontScale(I[Landroid/widget/TextView;)V

    :cond_6d
    return-void
.end method

.method protected onMeasure(II)V
    .registers 11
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

    .line 71
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    .line 72
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    if-lez v0, :cond_56

    .line 75
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/widget/utils/ScreenUtils;->getScreenWidth(Landroid/content/Context;)I

    move-result v0

    const/high16 v1, -0x80000000

    invoke-static {v0, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 79
    iget-object v3, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvTitle:Landroid/widget/TextView;

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object v2, p0

    move v4, v0

    move v6, p2

    invoke-virtual/range {v2 .. v7}, Landroid/widget/LinearLayout;->measureChildWithMargins(Landroid/view/View;IIII)V

    .line 80
    iget-object v3, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mTitleLeftContainer:Landroid/widget/LinearLayout;

    invoke-virtual/range {v2 .. v7}, Landroid/widget/LinearLayout;->measureChildWithMargins(Landroid/view/View;IIII)V

    .line 81
    iget-object v3, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mTitleRight1Container:Landroid/widget/LinearLayout;

    invoke-virtual/range {v2 .. v7}, Landroid/widget/LinearLayout;->measureChildWithMargins(Landroid/view/View;IIII)V

    .line 82
    iget-object v3, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mTitleRight2Container:Landroid/widget/LinearLayout;

    invoke-virtual/range {v2 .. v7}, Landroid/widget/LinearLayout;->measureChildWithMargins(Landroid/view/View;IIII)V

    .line 83
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvTitle:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getMeasuredWidth()I

    iget-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mTitleLeftContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    iget-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mTitleRight1Container:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    iget-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mTitleRight2Container:Landroid/widget/LinearLayout;

    .line 84
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    .line 91
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->px_40:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    .line 93
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->px_32:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    .line 103
    :cond_56
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    return-void
.end method

.method public setAssitText(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "text"
        }
    .end annotation

    .line 471
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvAssist:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    .line 474
    :cond_5
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1b

    .line 475
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvAssist:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 476
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvAssist:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/list/BaseListItemView;->formatAssitText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_22

    .line 478
    :cond_1b
    iget-object p1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvAssist:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_22
    return-void
.end method

.method public setBelowAssitContainerVisibility(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "visibility"
        }
    .end annotation

    .line 398
    iget-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mBelowAssitContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method public setBelowTitleContainerVisibility(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "visibility"
        }
    .end annotation

    .line 388
    iget-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mBelowTitleContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method public setLeftContainerRule(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rule"
        }
    .end annotation

    .line 297
    iget-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mLeftContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 298
    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 299
    iget-object p1, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mLeftContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setLeftContainerVisibility(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "visibility"
        }
    .end annotation

    .line 341
    iget-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mLeftContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method public setOnItemClickListener(Lcom/hozonauto/widget/interfaces/IOnItemClickListener;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "itemClickListener"
        }
    .end annotation

    .line 500
    iput-object p1, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mItemClickListener:Lcom/hozonauto/widget/interfaces/IOnItemClickListener;

    if-eqz p1, :cond_10

    .line 501
    iget-object p1, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mView:Landroid/view/View;

    if-eqz p1, :cond_10

    .line 502
    new-instance v0, Lcom/hozonauto/widget/list/-$$Lambda$MultiContainerListItemView$a56MYrQty_x-eYFjOibosxVtbsQ;

    invoke-direct {v0, p0}, Lcom/hozonauto/widget/list/-$$Lambda$MultiContainerListItemView$a56MYrQty_x-eYFjOibosxVtbsQ;-><init>(Lcom/hozonauto/widget/list/MultiContainerListItemView;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_10
    return-void
.end method

.method public setRightContainerVisibility(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "visibility"
        }
    .end annotation

    .line 350
    iget-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mRightContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "title"
        }
    .end annotation

    .line 191
    iget-boolean v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mIsTitleSingleLine:Z

    if-eqz v0, :cond_9

    .line 192
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvTitle:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->setSingleLine()V

    .line 194
    :cond_9
    invoke-super {p0, p1}, Lcom/hozonauto/widget/list/BaseListItemView;->setTitle(Ljava/lang/String;)V

    return-void
.end method

.method public setTitleBoldStyle(Z)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "isBold"
        }
    .end annotation

    .line 184
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_b

    .line 185
    invoke-virtual {v0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    :cond_b
    return-void
.end method

.method public setTitleBottomMargin(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bottomMargin"
        }
    .end annotation

    .line 321
    iget-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mTitleLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    .line 322
    iput p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 323
    iget-object p1, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mTitleLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setTitleClickListener(Landroid/view/View$OnClickListener;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    if-nez p1, :cond_3

    return-void

    .line 411
    :cond_3
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvTitle:Landroid/widget/TextView;

    new-instance v1, Lcom/hozonauto/widget/list/-$$Lambda$MultiContainerListItemView$MUDi9jaAgbXrh9gLRxnrKPrpZTo;

    invoke-direct {v1, p1}, Lcom/hozonauto/widget/list/-$$Lambda$MultiContainerListItemView$MUDi9jaAgbXrh9gLRxnrKPrpZTo;-><init>(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setTitleContentDescription(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "contentDescription"
        }
    .end annotation

    .line 421
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_d

    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_d

    .line 422
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_d
    return-void
.end method

.method public setTitleLeftContainerVisibility(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "visibility"
        }
    .end annotation

    .line 359
    iget-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mTitleLeftContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method public setTitleLeftMargin(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "leftMargin"
        }
    .end annotation

    .line 309
    iget-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mTitleLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    .line 310
    iput p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 311
    iget-object p1, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mTitleLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setTitleMargin(IIII)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "leftMargin",
            "topMargin",
            "rightMargin",
            "bottomMargin"
        }
    .end annotation

    .line 327
    iget-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mTitleLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    .line 328
    iput p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 329
    iput p2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 330
    iput p3, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 331
    iput p4, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 332
    iget-object p1, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mTitleLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setTitleRight1ContainerVisibility(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "visibility"
        }
    .end annotation

    .line 368
    iget-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mTitleRight1Container:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method public setTitleRight2ContainerVisibility(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "visibility"
        }
    .end annotation

    .line 378
    iget-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mTitleRight2Container:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method public setTitleRightMargin(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rightMargin"
        }
    .end annotation

    .line 315
    iget-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mTitleLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    .line 316
    iput p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 317
    iget-object p1, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mTitleLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setTitleTopMargin(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "topMargin"
        }
    .end annotation

    .line 303
    iget-object v0, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mTitleLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    .line 304
    iput p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 305
    iget-object p1, p0, Lcom/hozonauto/widget/list/MultiContainerListItemView;->mTitleLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
