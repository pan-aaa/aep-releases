.class public Lcom/hozonauto/widget/list/ContainerListItemView;
.super Lcom/hozonauto/widget/list/BaseListItemView;
.source "ContainerListItemView.java"


# annotations
.annotation build Landroidx/annotation/Keep;
.end annotation


# static fields
.field public static final SINGLE_LINE_TITLE_EXPLAIN:I = 0x1

.field public static final SINGLE_LINE_TITLE_EXPLAIN_ARROW:I = 0x2

.field public static final SING_LINE_TITLE_ARROW:I = 0x0

.field private static final TAG:Ljava/lang/String; = "ContainerListItemView"


# instance fields
.field private final configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

.field private mContent:Ljava/lang/String;

.field private mContentDescription:Ljava/lang/String;

.field private mEndIconCDesc:Ljava/lang/String;

.field private mEndTextType:I

.field private mIvMiddleIcon:Landroid/widget/ImageView;

.field private mLeftContainer:Landroid/widget/LinearLayout;

.field private mMiddleIconRes:I

.field private mRightContainer:Landroid/widget/LinearLayout;

.field private mTitleCDesc:Ljava/lang/String;

.field private mTitleClickListener:Landroid/view/View$OnClickListener;

.field private mTitleInnerLayout:Landroid/widget/LinearLayout;

.field private mTvContent:Landroid/widget/TextView;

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

    .line 62
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/list/ContainerListItemView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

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

    .line 66
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/widget/list/ContainerListItemView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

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

    .line 70
    invoke-direct {p0, p1, p2, p3}, Lcom/hozonauto/widget/list/BaseListItemView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const-string p3, ""

    .line 51
    iput-object p3, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mContentDescription:Ljava/lang/String;

    const/4 p3, 0x0

    .line 57
    iput p3, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mEndTextType:I

    .line 71
    new-instance v0, Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;-><init>(Landroid/content/res/Configuration;)V

    iput-object v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    const/4 v0, 0x1

    .line 72
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 73
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/widget/list/ContainerListItemView;->initAttrs(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 74
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget p2, Lcom/hozon/R$layout;->single_line_item:I

    invoke-virtual {p1, p2, p0, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mView:Landroid/view/View;

    .line 75
    invoke-direct {p0}, Lcom/hozonauto/widget/list/ContainerListItemView;->bindUI()V

    .line 76
    iget-object p1, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    invoke-super {p0, p1, p3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private addInnerView()V
    .registers 3

    .line 84
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Lcom/hozonauto/widget/list/ContainerListItemView$1;

    invoke-direct {v1, p0}, Lcom/hozonauto/widget/list/ContainerListItemView$1;-><init>(Lcom/hozonauto/widget/list/ContainerListItemView;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void
.end method

.method private addInnerView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "view",
            "index",
            "params"
        }
    .end annotation

    if-eqz p1, :cond_1b

    .line 324
    iget-object v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mRightContainer:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1b

    .line 325
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_11

    .line 327
    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 329
    :cond_11
    iget-object v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mRightContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 331
    :try_start_16
    iget-object v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mRightContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_1b} :catch_1b

    :catch_1b
    :cond_1b
    return-void
.end method

.method private bindUI()V
    .registers 3

    .line 195
    iget-object v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mView:Landroid/view/View;

    sget v1, Lcom/hozon/R$id;->title:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvTitle:Landroid/widget/TextView;

    .line 196
    iget-object v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mView:Landroid/view/View;

    sget v1, Lcom/hozon/R$id;->tv_end:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvEnd:Landroid/widget/TextView;

    .line 197
    iget-object v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mView:Landroid/view/View;

    sget v1, Lcom/hozon/R$id;->iv_icon:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mIvEndIcon:Landroid/widget/ImageView;

    .line 198
    iget-object v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mView:Landroid/view/View;

    sget v1, Lcom/hozon/R$id;->content:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mTvContent:Landroid/widget/TextView;

    .line 199
    iget-object v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mView:Landroid/view/View;

    sget v1, Lcom/hozon/R$id;->tv_assist:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvAssist:Landroid/widget/TextView;

    .line 200
    iget-object v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mView:Landroid/view/View;

    sget v1, Lcom/hozon/R$id;->right_container:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mRightContainer:Landroid/widget/LinearLayout;

    .line 201
    iget-object v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mView:Landroid/view/View;

    sget v1, Lcom/hozon/R$id;->left_container:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mLeftContainer:Landroid/widget/LinearLayout;

    .line 202
    iget-object v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mView:Landroid/view/View;

    sget v1, Lcom/hozon/R$id;->iv_middle_icon:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mIvMiddleIcon:Landroid/widget/ImageView;

    .line 203
    iget-object v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mView:Landroid/view/View;

    sget v1, Lcom/hozon/R$id;->title_inner_layout:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mTitleInnerLayout:Landroid/widget/LinearLayout;

    .line 204
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvTitle:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 205
    iget-object v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mTitleCDesc:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/list/ContainerListItemView;->setTitleContentDescription(Ljava/lang/String;)V

    .line 206
    iget-object v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mEndIconCDesc:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/list/ContainerListItemView;->setEndIconContentDescription(Ljava/lang/String;)V

    .line 207
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTitle:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/list/BaseListItemView;->setTitle(Ljava/lang/String;)V

    .line 208
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mEndText:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/list/BaseListItemView;->setEndText(Ljava/lang/String;)V

    .line 209
    iget v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mEndIconResId:I

    iget-object v1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mIvEndIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/widget/list/ContainerListItemView;->setIcon(ILandroid/widget/ImageView;)V

    .line 210
    iget-object v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mContent:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/list/ContainerListItemView;->setSubContent(Ljava/lang/String;)V

    .line 211
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mAssitText:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/list/ContainerListItemView;->setAssitText(Ljava/lang/String;)V

    .line 212
    iget v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mMiddleIconRes:I

    iget-object v1, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mIvMiddleIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/widget/list/ContainerListItemView;->setIcon(ILandroid/widget/ImageView;)V

    return-void
.end method

.method private initAttrs(Landroid/content/Context;Landroid/util/AttributeSet;)V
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

    .line 117
    sget-object v0, Lcom/hozon/R$styleable;->SingleLineItemViewStyle:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 118
    sget p2, Lcom/hozon/R$styleable;->SingleLineItemViewStyle_hz_title:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTitle:Ljava/lang/String;

    .line 119
    sget p2, Lcom/hozon/R$styleable;->SingleLineItemViewStyle_hz_titleCDesc:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mTitleCDesc:Ljava/lang/String;

    .line 120
    sget p2, Lcom/hozon/R$styleable;->SingleLineItemViewStyle_hz_endIconCDesc:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mEndIconCDesc:Ljava/lang/String;

    .line 121
    sget p2, Lcom/hozon/R$styleable;->SingleLineItemViewStyle_hz_endText:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mEndText:Ljava/lang/String;

    .line 122
    sget p2, Lcom/hozon/R$styleable;->SingleLineItemViewStyle_hz_subContent:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mContent:Ljava/lang/String;

    .line 123
    sget p2, Lcom/hozon/R$styleable;->SingleLineItemViewStyle_hz_assitText:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mAssitText:Ljava/lang/String;

    .line 124
    sget p2, Lcom/hozon/R$styleable;->SingleLineItemViewStyle_hz_endIcon:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mEndIconResId:I

    .line 125
    sget p2, Lcom/hozon/R$styleable;->SingleLineItemViewStyle_hz_icon:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mMiddleIconRes:I

    .line 126
    sget p2, Lcom/hozon/R$styleable;->SingleLineItemViewStyle_hz_maxCharSize:I

    const/4 v0, -0x1

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mMaxCharSize:I

    .line 127
    sget p2, Lcom/hozon/R$styleable;->SingleLineItemViewStyle_hz_charConvertSize:I

    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mCharConvertSize:I

    .line 128
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 129
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p1

    if-eqz p1, :cond_6c

    .line 130
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mContentDescription:Ljava/lang/String;

    .line 132
    :cond_6c
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p2, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mContentDescription:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "$HozonWidget_ContainerListItemView"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$setTitleClickListener$0(Landroid/view/View$OnClickListener;Landroid/view/View;)V
    .registers 2

    .line 252
    invoke-interface {p0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    return-void
.end method

.method private setIcon(ILandroid/widget/ImageView;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "resId",
            "icon"
        }
    .end annotation

    if-nez p2, :cond_3

    return-void

    :cond_3
    if-eqz p1, :cond_15

    const/4 v0, 0x0

    .line 400
    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 401
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1a

    :cond_15
    const/16 p1, 0x8

    .line 403
    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_1a
    return-void
.end method

.method private setpadding()V
    .registers 6

    .line 492
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->space_60:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    .line 495
    iget v1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mEndIconResId:I

    if-eqz v1, :cond_21

    iget-object v1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mAssitText:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_21

    .line 496
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$dimen;->space_40:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    goto :goto_5a

    .line 497
    :cond_21
    iget v1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mEndIconResId:I

    if-nez v1, :cond_50

    iget-object v1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mEndText:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_50

    iget-object v1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mAssitText:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_50

    .line 498
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$dimen;->space_40:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    .line 499
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$dimen;->space_12:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v2

    .line 501
    iget-object v3, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mRightContainer:Landroid/widget/LinearLayout;

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v2, v4, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    goto :goto_5a

    .line 503
    :cond_50
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$dimen;->space_32:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    .line 506
    :goto_5a
    invoke-virtual {p0, v0, v1, v0, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    return-void
.end method


# virtual methods
.method public addInnerView(Landroid/view/View;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    if-eqz p1, :cond_17

    .line 309
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_d

    .line 311
    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 313
    :cond_d
    iget-object v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mRightContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 314
    iget-object v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mRightContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_17
    return-void
.end method

.method public addView(Landroid/view/View;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "child"
        }
    .end annotation

    const/4 v0, -0x1

    .line 137
    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/widget/list/ContainerListItemView;->addView(Landroid/view/View;I)V

    return-void
.end method

.method public addView(Landroid/view/View;I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "child",
            "index"
        }
    .end annotation

    const/4 p2, -0x1

    .line 142
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    return-void
.end method

.method public addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "child",
            "index",
            "params"
        }
    .end annotation

    const/4 p2, -0x1

    .line 152
    invoke-direct {p0, p1, p2, p3}, Lcom/hozonauto/widget/list/ContainerListItemView;->addInnerView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "child",
            "params"
        }
    .end annotation

    const/4 v0, -0x1

    .line 147
    invoke-virtual {p0, p1, v0, p2}, Lcom/hozonauto/widget/list/ContainerListItemView;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public getEndIconContentDescription()Ljava/lang/String;
    .registers 2

    .line 295
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mIvEndIcon:Landroid/widget/ImageView;

    if-eqz v0, :cond_d

    .line 296
    invoke-virtual {v0}, Landroid/widget/ImageView;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_d
    const-string v0, ""

    return-object v0
.end method

.method public getEndTextType()I
    .registers 2

    .line 238
    iget v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mEndTextType:I

    return v0
.end method

.method public getSubContent()Ljava/lang/String;
    .registers 2

    .line 383
    iget-object v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mTvContent:Landroid/widget/TextView;

    if-eqz v0, :cond_d

    .line 384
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

    .line 370
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_d

    .line 371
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

    .line 283
    iget-object v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mTitleInnerLayout:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_d

    .line 284
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_d
    const-string v0, ""

    return-object v0
.end method

.method public synthetic lambda$setOnEndIconClickListener$2$ContainerListItemView(Landroid/view/View$OnClickListener;Landroid/view/View;)V
    .registers 3

    .line 448
    iget-object p2, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mIvEndIcon:Landroid/widget/ImageView;

    invoke-interface {p1, p2}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    return-void
.end method

.method public synthetic lambda$setOnItemClickListener$1$ContainerListItemView(Lcom/hozonauto/widget/interfaces/IOnItemClickListener;Landroid/view/View;)V
    .registers 3

    if-eqz p1, :cond_7

    .line 435
    iget-object p2, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mView:Landroid/view/View;

    invoke-interface {p1, p2}, Lcom/hozonauto/widget/interfaces/IOnItemClickListener;->itemClick(Landroid/view/View;)V

    :cond_7
    return-void
.end method

.method public synthetic lambda$setOnMiddleIconClickListener$3$ContainerListItemView(Landroid/view/View$OnClickListener;Landroid/view/View;)V
    .registers 3

    .line 457
    iget-object p2, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mIvMiddleIcon:Landroid/widget/ImageView;

    invoke-interface {p1, p2}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    return-void
.end method

.method protected onAttachedToWindow()V
    .registers 2

    .line 157
    invoke-super {p0}, Lcom/hozonauto/widget/list/BaseListItemView;->onAttachedToWindow()V

    .line 158
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/list/ContainerListItemView;->onConfigurationChanged(Landroid/content/res/Configuration;)V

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

    .line 163
    invoke-super {p0, p1}, Lcom/hozonauto/widget/list/BaseListItemView;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 164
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

    const-string v1, "ContainerListItemView"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    iget-object v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isThemeChanged(Landroid/content/res/Configuration;)Z

    move-result v0

    if-eqz v0, :cond_95

    .line 166
    iget v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mEndIconResId:I

    if-eqz v0, :cond_3e

    .line 167
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mIvEndIcon:Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mEndIconResId:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 169
    :cond_3e
    iget v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mMiddleIconRes:I

    if-eqz v0, :cond_51

    .line 170
    iget-object v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mIvMiddleIcon:Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mMiddleIconRes:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 172
    :cond_51
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_62

    .line 173
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->neutral_color_text_primary:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 175
    :cond_62
    iget-object v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mTvContent:Landroid/widget/TextView;

    if-eqz v0, :cond_73

    .line 176
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->neutral_color_text_secondary:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 178
    :cond_73
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvEnd:Landroid/widget/TextView;

    if-eqz v0, :cond_84

    .line 179
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->neutral_color_text_secondary:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 181
    :cond_84
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvAssist:Landroid/widget/TextView;

    if-eqz v0, :cond_95

    .line 182
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->neutral_color_text_secondary:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 185
    :cond_95
    iget-object v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isScaleChanged(Landroid/content/res/Configuration;)Z

    move-result p1

    if-eqz p1, :cond_bf

    .line 186
    sget p1, Lcom/hozon/R$dimen;->body_medium:I

    const/4 v0, 0x1

    new-array v1, v0, [Landroid/widget/TextView;

    iget-object v2, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvTitle:Landroid/widget/TextView;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {p1, v1}, Lcom/hozonauto/widget/utils/FontUtils;->setTextSizeByFontScale(I[Landroid/widget/TextView;)V

    .line 187
    sget p1, Lcom/hozon/R$dimen;->body_small:I

    const/4 v1, 0x3

    new-array v1, v1, [Landroid/widget/TextView;

    iget-object v2, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mTvContent:Landroid/widget/TextView;

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvEnd:Landroid/widget/TextView;

    aput-object v2, v1, v0

    const/4 v0, 0x2

    iget-object v2, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvAssist:Landroid/widget/TextView;

    aput-object v2, v1, v0

    invoke-static {p1, v1}, Lcom/hozonauto/widget/utils/FontUtils;->setTextSizeByFontScale(I[Landroid/widget/TextView;)V

    :cond_bf
    return-void
.end method

.method public setAssitText(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "assitText"
        }
    .end annotation

    .line 345
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_16

    .line 346
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvAssist:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 347
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvAssist:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Lcom/hozonauto/widget/list/BaseListItemView;->formatAssitText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1d

    .line 349
    :cond_16
    iget-object p1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvAssist:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_1d
    return-void
.end method

.method public setEnableUIStatus(Z)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enable"
        }
    .end annotation

    if-nez p1, :cond_16

    .line 470
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvEnd:Landroid/widget/TextView;

    if-eqz v0, :cond_c

    const v1, 0x3eb851ec    # 0.36f

    .line 471
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 473
    :cond_c
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mIvEndIcon:Landroid/widget/ImageView;

    if-eqz v0, :cond_27

    const/16 v1, 0x8

    .line 474
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_27

    .line 477
    :cond_16
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvEnd:Landroid/widget/TextView;

    if-eqz v0, :cond_1f

    const/high16 v1, 0x3f800000    # 1.0f

    .line 478
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 480
    :cond_1f
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mIvEndIcon:Landroid/widget/ImageView;

    if-eqz v0, :cond_27

    const/4 v1, 0x0

    .line 481
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 484
    :cond_27
    :goto_27
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->setEnabled(Z)V

    return-void
.end method

.method public setEndIconContentDescription(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "contentDescription"
        }
    .end annotation

    .line 271
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_d

    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mIvEndIcon:Landroid/widget/ImageView;

    if-eqz v0, :cond_d

    .line 272
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_d
    return-void
.end method

.method public setEndIconResId(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "resId"
        }
    .end annotation

    .line 423
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mIvEndIcon:Landroid/widget/ImageView;

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/list/ContainerListItemView;->setIcon(ILandroid/widget/ImageView;)V

    return-void
.end method

.method public setEndTextType(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "textType"
        }
    .end annotation

    .line 224
    iput p1, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mEndTextType:I

    if-nez p1, :cond_e

    .line 226
    iget-object p1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvEnd:Landroid/widget/TextView;

    invoke-static {}, Landroid/text/method/HideReturnsTransformationMethod;->getInstance()Landroid/text/method/HideReturnsTransformationMethod;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    goto :goto_17

    .line 228
    :cond_e
    iget-object p1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvEnd:Landroid/widget/TextView;

    invoke-static {}, Lcom/hozonauto/widget/dialog/PasswordTransformationMethod;->getInstance()Lcom/hozonauto/widget/dialog/PasswordTransformationMethod;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    :goto_17
    return-void
.end method

.method public setMiddleIconResId(I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "resId"
        }
    .end annotation

    .line 414
    iget-object v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mIvMiddleIcon:Landroid/widget/ImageView;

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/list/ContainerListItemView;->setIcon(ILandroid/widget/ImageView;)V

    return-void
.end method

.method public setOnEndIconClickListener(Landroid/view/View$OnClickListener;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    if-eqz p1, :cond_c

    .line 447
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mIvEndIcon:Landroid/widget/ImageView;

    new-instance v1, Lcom/hozonauto/widget/list/-$$Lambda$ContainerListItemView$6atK_-pq8o4NL-kZWFOvGiD03bU;

    invoke-direct {v1, p0, p1}, Lcom/hozonauto/widget/list/-$$Lambda$ContainerListItemView$6atK_-pq8o4NL-kZWFOvGiD03bU;-><init>(Lcom/hozonauto/widget/list/ContainerListItemView;Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_c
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

    .line 433
    new-instance v0, Lcom/hozonauto/widget/list/-$$Lambda$ContainerListItemView$oWMZhqof5DRJn56BJnXomvsOC4c;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/widget/list/-$$Lambda$ContainerListItemView$oWMZhqof5DRJn56BJnXomvsOC4c;-><init>(Lcom/hozonauto/widget/list/ContainerListItemView;Lcom/hozonauto/widget/interfaces/IOnItemClickListener;)V

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setOnMiddleIconClickListener(Landroid/view/View$OnClickListener;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "listener"
        }
    .end annotation

    if-eqz p1, :cond_c

    .line 456
    iget-object v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mIvMiddleIcon:Landroid/widget/ImageView;

    new-instance v1, Lcom/hozonauto/widget/list/-$$Lambda$ContainerListItemView$A3dzCRJwIMEiZJ8Qb4YL2dwK1Yc;

    invoke-direct {v1, p0, p1}, Lcom/hozonauto/widget/list/-$$Lambda$ContainerListItemView$A3dzCRJwIMEiZJ8Qb4YL2dwK1Yc;-><init>(Lcom/hozonauto/widget/list/ContainerListItemView;Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_c
    return-void
.end method

.method public setSubContent(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "content"
        }
    .end annotation

    .line 357
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_12

    .line 358
    iget-object v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mTvContent:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 359
    iget-object v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mTvContent:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_19

    .line 361
    :cond_12
    iget-object p1, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mTvContent:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_19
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

    .line 251
    :cond_3
    iget-object v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mTitleInnerLayout:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/hozonauto/widget/list/-$$Lambda$ContainerListItemView$hGxTxcLKOb1mnDv3kjmp9oQ7WJA;

    invoke-direct {v1, p1}, Lcom/hozonauto/widget/list/-$$Lambda$ContainerListItemView$hGxTxcLKOb1mnDv3kjmp9oQ7WJA;-><init>(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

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

    .line 261
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_d

    iget-object v0, p0, Lcom/hozonauto/widget/list/ContainerListItemView;->mTitleInnerLayout:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_d

    .line 262
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_d
    return-void
.end method
