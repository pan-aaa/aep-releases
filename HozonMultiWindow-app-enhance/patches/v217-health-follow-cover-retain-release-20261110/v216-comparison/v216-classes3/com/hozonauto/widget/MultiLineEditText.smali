.class public Lcom/hozonauto/widget/MultiLineEditText;
.super Landroid/widget/LinearLayout;
.source "MultiLineEditText.java"


# instance fields
.field private configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

.field private iconArrays:[I

.field private mAssitText:Ljava/lang/String;

.field private mContentDescription:Ljava/lang/String;

.field private mEditLayout:Landroid/widget/LinearLayout;

.field private mEditText:Landroid/widget/EditText;

.field private mHintText:Ljava/lang/String;

.field private mIconContainer:Landroid/widget/LinearLayout;

.field private mMultiIconsClickListener:Lcom/hozonauto/widget/interfaces/IMultiIconClickListener;

.field private mTextWatcher:Landroid/text/TextWatcher;

.field private mTitleText:Ljava/lang/String;

.field private mTvAssitText:Landroid/widget/TextView;

.field private mTvTitleText:Landroid/widget/TextView;

.field private maxTextNum:I

.field private tvInputNum:Landroid/widget/TextView;

.field private tvMaxNum:Landroid/widget/TextView;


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

    .line 56
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/MultiLineEditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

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

    .line 60
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/widget/MultiLineEditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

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

    .line 64
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 p3, 0xc8

    .line 45
    iput p3, p0, Lcom/hozonauto/widget/MultiLineEditText;->maxTextNum:I

    const-string v0, ""

    .line 51
    iput-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->mContentDescription:Ljava/lang/String;

    .line 65
    new-instance v0, Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;-><init>(Landroid/content/res/Configuration;)V

    iput-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    const/4 v0, 0x1

    .line 66
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 67
    sget-object v0, Lcom/hozon/R$styleable;->MultiLineEditText:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 68
    sget v0, Lcom/hozon/R$styleable;->MultiLineEditText_hz_title:I

    invoke-virtual {p2, v0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->mTitleText:Ljava/lang/String;

    .line 69
    sget v0, Lcom/hozon/R$styleable;->MultiLineEditText_hz_hintText:I

    invoke-virtual {p2, v0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->mHintText:Ljava/lang/String;

    .line 70
    sget v0, Lcom/hozon/R$styleable;->MultiLineEditText_hz_assitText:I

    invoke-virtual {p2, v0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->mAssitText:Ljava/lang/String;

    .line 71
    sget v0, Lcom/hozon/R$styleable;->MultiLineEditText_hz_assitText:I

    invoke-virtual {p2, v0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->mAssitText:Ljava/lang/String;

    .line 72
    sget v0, Lcom/hozon/R$styleable;->MultiLineEditText_hz_maxTextNum:I

    invoke-virtual {p2, v0, p3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/hozonauto/widget/MultiLineEditText;->maxTextNum:I

    .line 73
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p2

    if-eqz p2, :cond_5c

    .line 74
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/widget/MultiLineEditText;->mContentDescription:Ljava/lang/String;

    .line 76
    :cond_5c
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p3, p0, Lcom/hozonauto/widget/MultiLineEditText;->mContentDescription:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "$HozonWidget_MultiLineEditText"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 77
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget p3, Lcom/hozon/R$layout;->edit_text_multi_line:I

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    invoke-virtual {p2, p3, v0, p1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 78
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/MultiLineEditText;->initView(Landroid/view/View;)V

    .line 79
    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/widget/MultiLineEditText;)Landroid/text/TextWatcher;
    .registers 1

    .line 34
    iget-object p0, p0, Lcom/hozonauto/widget/MultiLineEditText;->mTextWatcher:Landroid/text/TextWatcher;

    return-object p0
.end method

.method static synthetic access$100(Lcom/hozonauto/widget/MultiLineEditText;)I
    .registers 1

    .line 34
    iget p0, p0, Lcom/hozonauto/widget/MultiLineEditText;->maxTextNum:I

    return p0
.end method

.method static synthetic access$200(Lcom/hozonauto/widget/MultiLineEditText;)Landroid/widget/EditText;
    .registers 1

    .line 34
    iget-object p0, p0, Lcom/hozonauto/widget/MultiLineEditText;->mEditText:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$300(Lcom/hozonauto/widget/MultiLineEditText;)Landroid/widget/TextView;
    .registers 1

    .line 34
    iget-object p0, p0, Lcom/hozonauto/widget/MultiLineEditText;->tvInputNum:Landroid/widget/TextView;

    return-object p0
.end method

.method private addIcons([I)V
    .registers 10
    .param p1    # [I
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "iconsIdArray"
        }
    .end annotation

    .line 261
    iput-object p1, p0, Lcom/hozonauto/widget/MultiLineEditText;->iconArrays:[I

    .line 262
    iget-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->mIconContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 263
    array-length v0, p1

    if-lez v0, :cond_67

    const/4 v0, 0x0

    move v1, v0

    .line 264
    :goto_c
    array-length v2, p1

    if-ge v1, v2, :cond_62

    .line 265
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    aget v3, p1, v1

    invoke-static {v2, v3}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 266
    new-instance v3, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 267
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    sget v6, Lcom/hozon/R$dimen;->px_10:I

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v5

    .line 268
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    sget v7, Lcom/hozon/R$dimen;->px_10:I

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v6

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 269
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    sget v6, Lcom/hozon/R$dimen;->px_8:I

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 270
    sget-object v5, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 271
    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 272
    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 274
    new-instance v2, Lcom/hozonauto/widget/-$$Lambda$MultiLineEditText$5d7SL7gXWu6QF1vsyE-WvVQ5_l8;

    invoke-direct {v2, p0, v1, v3}, Lcom/hozonauto/widget/-$$Lambda$MultiLineEditText$5d7SL7gXWu6QF1vsyE-WvVQ5_l8;-><init>(Lcom/hozonauto/widget/MultiLineEditText;ILandroid/widget/ImageView;)V

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 279
    iget-object v2, p0, Lcom/hozonauto/widget/MultiLineEditText;->mIconContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    .line 281
    :cond_62
    iget-object p1, p0, Lcom/hozonauto/widget/MultiLineEditText;->mIconContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_67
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

    .line 122
    sget v0, Lcom/hozon/R$id;->edit_text:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->mEditLayout:Landroid/widget/LinearLayout;

    .line 123
    sget v0, Lcom/hozon/R$id;->tv_title:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->mTvTitleText:Landroid/widget/TextView;

    .line 124
    sget v0, Lcom/hozon/R$id;->et_multi_line:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->mEditText:Landroid/widget/EditText;

    .line 125
    sget v0, Lcom/hozon/R$id;->tv_assist:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->mTvAssitText:Landroid/widget/TextView;

    .line 126
    sget v0, Lcom/hozon/R$id;->function_icons_container:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->mIconContainer:Landroid/widget/LinearLayout;

    .line 128
    iget-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->mTitleText:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_41

    .line 129
    iget-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->mTvTitleText:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/widget/MultiLineEditText;->mTitleText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 131
    :cond_41
    iget-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->mHintText:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_50

    .line 132
    iget-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->mEditText:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/hozonauto/widget/MultiLineEditText;->mHintText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 134
    :cond_50
    iget-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->mAssitText:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_66

    .line 135
    iget-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->mTvAssitText:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 136
    iget-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->mTvAssitText:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/widget/MultiLineEditText;->mAssitText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_6d

    .line 138
    :cond_66
    iget-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->mTvAssitText:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 140
    :goto_6d
    sget v0, Lcom/hozon/R$id;->tv_text_num:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->tvInputNum:Landroid/widget/TextView;

    .line 141
    sget v0, Lcom/hozon/R$id;->tv_text_max:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/hozonauto/widget/MultiLineEditText;->tvMaxNum:Landroid/widget/TextView;

    .line 142
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/widget/MultiLineEditText;->maxTextNum:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 144
    iget-object p1, p0, Lcom/hozonauto/widget/MultiLineEditText;->mEditText:Landroid/widget/EditText;

    new-instance v0, Lcom/hozonauto/widget/MultiLineEditText$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/widget/MultiLineEditText$1;-><init>(Lcom/hozonauto/widget/MultiLineEditText;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    return-void
.end method


# virtual methods
.method public getContent()Ljava/lang/String;
    .registers 2

    .line 226
    iget-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->mEditText:Landroid/widget/EditText;

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    if-eqz v0, :cond_15

    .line 227
    iget-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_15
    const-string v0, ""

    return-object v0
.end method

.method public synthetic lambda$addIcons$0$MultiLineEditText(ILandroid/widget/ImageView;Landroid/view/View;)V
    .registers 4

    .line 275
    iget-object p3, p0, Lcom/hozonauto/widget/MultiLineEditText;->mMultiIconsClickListener:Lcom/hozonauto/widget/interfaces/IMultiIconClickListener;

    if-eqz p3, :cond_7

    .line 276
    invoke-interface {p3, p1, p2}, Lcom/hozonauto/widget/interfaces/IMultiIconClickListener;->onClick(ILandroid/view/View;)V

    :cond_7
    return-void
.end method

.method protected onAttachedToWindow()V
    .registers 2

    .line 84
    invoke-super {p0}, Landroid/widget/LinearLayout;->onAttachedToWindow()V

    .line 85
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/MultiLineEditText;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newConfig"
        }
    .end annotation

    .line 90
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 91
    iget-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isThemeChanged(Landroid/content/res/Configuration;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a0

    .line 92
    iget-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->mTvTitleText:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    sget v3, Lcom/hozon/R$color;->neutral_color_text_primary:I

    invoke-static {v2, v3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 93
    iget-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->mTvAssitText:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    sget v3, Lcom/hozon/R$color;->neutral_color_text_secondary:I

    invoke-static {v2, v3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 94
    iget-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->tvInputNum:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    sget v3, Lcom/hozon/R$color;->neutral_color_text_secondary:I

    invoke-static {v2, v3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 95
    iget-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->tvMaxNum:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    sget v3, Lcom/hozon/R$color;->neutral_color_text_secondary:I

    invoke-static {v2, v3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 96
    iget-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->mEditText:Landroid/widget/EditText;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    sget v3, Lcom/hozon/R$color;->neutral_color_text_primary:I

    invoke-static {v2, v3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setTextColor(I)V

    .line 97
    iget-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->mEditText:Landroid/widget/EditText;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    sget v3, Lcom/hozon/R$color;->neutral_color_text_tertiary:I

    invoke-static {v2, v3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 98
    iget-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->mEditLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    sget v3, Lcom/hozon/R$drawable;->neutral_color_background_surface_primary:I

    invoke-static {v2, v3}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 99
    iget-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->iconArrays:[I

    if-eqz v0, :cond_a0

    array-length v0, v0

    if-lez v0, :cond_a0

    move v0, v1

    .line 100
    :goto_7d
    iget-object v2, p0, Lcom/hozonauto/widget/MultiLineEditText;->iconArrays:[I

    array-length v2, v2

    if-ge v0, v2, :cond_a0

    .line 101
    iget-object v2, p0, Lcom/hozonauto/widget/MultiLineEditText;->mIconContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 102
    instance-of v3, v2, Landroid/widget/ImageView;

    if-eqz v3, :cond_9d

    .line 103
    check-cast v2, Landroid/widget/ImageView;

    .line 104
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/hozonauto/widget/MultiLineEditText;->iconArrays:[I

    aget v4, v4, v0

    invoke-static {v3, v4}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_9d
    add-int/lit8 v0, v0, 0x1

    goto :goto_7d

    .line 109
    :cond_a0
    iget-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isScaleChanged(Landroid/content/res/Configuration;)Z

    move-result p1

    if-eqz p1, :cond_d4

    .line 110
    sget p1, Lcom/hozon/R$dimen;->button_medium:I

    const/4 v0, 0x1

    new-array v2, v0, [Landroid/widget/TextView;

    iget-object v3, p0, Lcom/hozonauto/widget/MultiLineEditText;->mTvTitleText:Landroid/widget/TextView;

    aput-object v3, v2, v1

    invoke-static {p1, v2}, Lcom/hozonauto/widget/utils/FontUtils;->setTextSizeByFontScale(I[Landroid/widget/TextView;)V

    .line 111
    sget p1, Lcom/hozon/R$dimen;->caption_small:I

    const/4 v2, 0x3

    new-array v2, v2, [Landroid/widget/TextView;

    iget-object v3, p0, Lcom/hozonauto/widget/MultiLineEditText;->tvInputNum:Landroid/widget/TextView;

    aput-object v3, v2, v1

    iget-object v3, p0, Lcom/hozonauto/widget/MultiLineEditText;->tvMaxNum:Landroid/widget/TextView;

    aput-object v3, v2, v0

    const/4 v3, 0x2

    iget-object v4, p0, Lcom/hozonauto/widget/MultiLineEditText;->mTvAssitText:Landroid/widget/TextView;

    aput-object v4, v2, v3

    invoke-static {p1, v2}, Lcom/hozonauto/widget/utils/FontUtils;->setTextSizeByFontScale(I[Landroid/widget/TextView;)V

    .line 112
    sget p1, Lcom/hozon/R$dimen;->button_small:I

    new-array v0, v0, [Landroid/widget/TextView;

    iget-object v2, p0, Lcom/hozonauto/widget/MultiLineEditText;->mEditText:Landroid/widget/EditText;

    aput-object v2, v0, v1

    invoke-static {p1, v0}, Lcom/hozonauto/widget/utils/FontUtils;->setTextSizeByFontScale(I[Landroid/widget/TextView;)V

    :cond_d4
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

    .line 239
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_12

    .line 240
    iget-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->mTvAssitText:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 241
    iget-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->mTvAssitText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_19

    .line 243
    :cond_12
    iget-object p1, p0, Lcom/hozonauto/widget/MultiLineEditText;->mTvAssitText:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_19
    return-void
.end method

.method public setEditText(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "editText"
        }
    .end annotation

    .line 207
    iget-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->mEditText:Landroid/widget/EditText;

    if-eqz v0, :cond_7

    .line 208
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_7
    return-void
.end method

.method public varargs setFeatureIconsRes([I)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "iconsId"
        }
    .end annotation

    .line 253
    invoke-direct {p0, p1}, Lcom/hozonauto/widget/MultiLineEditText;->addIcons([I)V

    return-void
.end method

.method public setHintText(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "hintText"
        }
    .end annotation

    .line 201
    iget-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->mEditText:Landroid/widget/EditText;

    if-eqz v0, :cond_7

    .line 202
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    :cond_7
    return-void
.end method

.method public setMaxTextNum(I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "maxNum"
        }
    .end annotation

    .line 184
    iput p1, p0, Lcom/hozonauto/widget/MultiLineEditText;->maxTextNum:I

    .line 185
    iget-object p1, p0, Lcom/hozonauto/widget/MultiLineEditText;->tvMaxNum:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/hozonauto/widget/MultiLineEditText;->maxTextNum:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 186
    iget-object p1, p0, Lcom/hozonauto/widget/MultiLineEditText;->mEditText:Landroid/widget/EditText;

    invoke-virtual {p0}, Lcom/hozonauto/widget/MultiLineEditText;->getContent()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setTitleText(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "titleText"
        }
    .end annotation

    .line 190
    iget-object v0, p0, Lcom/hozonauto/widget/MultiLineEditText;->mTvTitleText:Landroid/widget/TextView;

    if-eqz v0, :cond_7

    .line 191
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_7
    return-void
.end method
