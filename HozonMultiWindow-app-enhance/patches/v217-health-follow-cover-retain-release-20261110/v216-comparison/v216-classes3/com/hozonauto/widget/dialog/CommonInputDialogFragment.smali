.class public Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;
.super Lcom/hozonauto/widget/dialog/BaseDialogFragment;
.source "CommonInputDialogFragment.java"


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "ValidFragment"
    }
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/widget/dialog/CommonInputDialogFragment$NameLengthFilter;
    }
.end annotation


# instance fields
.field beforetext:Ljava/lang/String;

.field chineseCharCount:I

.field private configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

.field private mEtContent:Landroid/widget/EditText;

.field private mHintText:Ljava/lang/String;

.field private mIconsArray:[I

.field private mIconsLayout:Landroid/widget/LinearLayout;

.field private mIvDel:Landroid/widget/ImageView;

.field protected mMaxLength:I

.field private mMultiIconClickListener:Lcom/hozonauto/widget/interfaces/IMultiIconClickListener;

.field singlecharCount:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 50
    invoke-direct {p0}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;-><init>()V

    const-string v0, ""

    .line 40
    iput-object v0, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->mHintText:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$300(Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;)Landroid/widget/LinearLayout;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->mIconsLayout:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$400(Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;)Landroid/widget/ImageView;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->mIvDel:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$500(Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;)[I
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->mIconsArray:[I

    return-object p0
.end method

.method private addIcons()V
    .registers 10

    .line 285
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->mIconsArray:[I

    if-eqz v0, :cond_72

    array-length v0, v0

    if-lez v0, :cond_72

    const/4 v0, 0x0

    move v1, v0

    .line 286
    :goto_9
    iget-object v2, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->mIconsArray:[I

    array-length v2, v2

    if-ge v1, v2, :cond_72

    const/4 v2, 0x1

    if-le v1, v2, :cond_12

    goto :goto_72

    .line 291
    :cond_12
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->mIconsArray:[I

    aget v4, v4, v1

    invoke-static {v3, v4}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    .line 292
    new-instance v4, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 293
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    sget v7, Lcom/hozon/R$dimen;->px_16:I

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v6

    .line 294
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    sget v8, Lcom/hozon/R$dimen;->px_16:I

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v7

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 296
    sget v6, Lcom/hozon/R$dimen;->px_12:I

    .line 297
    iget-object v7, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->mIconsArray:[I

    array-length v7, v7

    sub-int/2addr v7, v2

    if-ge v1, v7, :cond_52

    .line 298
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v6}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v2

    iput v2, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 301
    :cond_52
    sget-object v2, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 302
    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 303
    invoke-virtual {v4, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 305
    new-instance v2, Lcom/hozonauto/widget/dialog/-$$Lambda$CommonInputDialogFragment$DKLxTvMezAALVUPhgD1PSTGfSkA;

    invoke-direct {v2, p0, v1, v4}, Lcom/hozonauto/widget/dialog/-$$Lambda$CommonInputDialogFragment$DKLxTvMezAALVUPhgD1PSTGfSkA;-><init>(Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;ILandroid/widget/ImageView;)V

    invoke-virtual {v4, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 310
    iget-object v2, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->mIconsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 311
    iget-object v2, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->mIconsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_72
    :goto_72
    return-void
.end method

.method private handleContentView(Landroid/view/View;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "contentView"
        }
    .end annotation

    .line 210
    sget v0, Lcom/hozon/R$id;->et_common_input:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->mEtContent:Landroid/widget/EditText;

    .line 211
    iget-object v1, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->mHintText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 212
    iget v0, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->mMaxLength:I

    const/4 v1, 0x0

    if-lez v0, :cond_28

    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->inputFilters:[Landroid/text/InputFilter;

    if-nez v0, :cond_28

    .line 214
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->mEtContent:Landroid/widget/EditText;

    const/4 v2, 0x1

    new-array v2, v2, [Landroid/text/InputFilter;

    new-instance v3, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment$NameLengthFilter;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment$NameLengthFilter;-><init>(Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;Lcom/hozonauto/widget/dialog/CommonInputDialogFragment$1;)V

    aput-object v3, v2, v1

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 216
    :cond_28
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->mEtContent:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 217
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->mEtContent:Landroid/widget/EditText;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mEditText:Landroid/widget/EditText;

    .line 218
    sget v0, Lcom/hozon/R$id;->common_input_edit_bg:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mEditBg:Landroid/widget/LinearLayout;

    .line 219
    sget v0, Lcom/hozon/R$id;->layout_icons:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->mIconsLayout:Landroid/widget/LinearLayout;

    .line 220
    invoke-direct {p0}, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->addIcons()V

    .line 221
    sget v0, Lcom/hozon/R$id;->iv_clear:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->mIvDel:Landroid/widget/ImageView;

    .line 222
    new-instance v2, Lcom/hozonauto/widget/dialog/-$$Lambda$CommonInputDialogFragment$hwsW_jXLvhHXCTM2oOFiviWQ_qU;

    invoke-direct {v2, p0}, Lcom/hozonauto/widget/dialog/-$$Lambda$CommonInputDialogFragment$hwsW_jXLvhHXCTM2oOFiviWQ_qU;-><init>(Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;)V

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 227
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->mEtContent:Landroid/widget/EditText;

    new-instance v2, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment$1;

    invoke-direct {v2, p0}, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment$1;-><init>(Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;)V

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 272
    sget v0, Lcom/hozon/R$id;->tv_warn:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mTvWarn:Landroid/widget/TextView;

    const/16 v2, 0x8

    .line 273
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 274
    sget v0, Lcom/hozon/R$id;->tv_warn_ocuppy:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mTvWarnOccupy:Landroid/widget/TextView;

    if-eqz p1, :cond_82

    .line 276
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_82
    return-void
.end method

.method private setDefaultValue()V
    .registers 2

    .line 374
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->mHintText:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 375
    sget v0, Lcom/hozon/R$string;->input_content_suggest:I

    invoke-virtual {p0, v0}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->mHintText:Ljava/lang/String;

    :cond_10
    return-void
.end method


# virtual methods
.method public getStringLength(Ljava/lang/String;)I
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "string"
        }
    .end annotation

    .line 133
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    :cond_8
    move v0, v1

    .line 138
    :goto_9
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_20

    .line 140
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0xff

    if-le v2, v3, :cond_1b

    iget v2, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mCharCountHanOccupy:I

    add-int/2addr v0, v2

    goto :goto_1d

    :cond_1b
    add-int/lit8 v0, v0, 0x1

    :goto_1d
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_20
    return v0
.end method

.method public synthetic lambda$addIcons$1$CommonInputDialogFragment(ILandroid/widget/ImageView;Landroid/view/View;)V
    .registers 4

    .line 306
    iget-object p3, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->mMultiIconClickListener:Lcom/hozonauto/widget/interfaces/IMultiIconClickListener;

    if-eqz p3, :cond_7

    .line 307
    invoke-interface {p3, p1, p2}, Lcom/hozonauto/widget/interfaces/IMultiIconClickListener;->onClick(ILandroid/view/View;)V

    :cond_7
    return-void
.end method

.method public synthetic lambda$handleContentView$0$CommonInputDialogFragment(Landroid/view/View;)V
    .registers 3

    .line 223
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->mEtContent:Landroid/widget/EditText;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 224
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->mIvDel:Landroid/widget/ImageView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 6
    .param p1    # Landroid/content/res/Configuration;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newConfig"
        }
    .end annotation

    .line 318
    invoke-super {p0, p1}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 319
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isThemeChanged(Landroid/content/res/Configuration;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 320
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->mIvDel:Landroid/widget/ImageView;

    if-eqz v0, :cond_14

    .line 321
    sget v1, Lcom/hozon/R$drawable;->app_icon_close:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 324
    :cond_14
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isScaleChanged(Landroid/content/res/Configuration;)Z

    move-result p1

    if-eqz p1, :cond_39

    .line 325
    sget p1, Lcom/hozon/R$dimen;->button_medium:I

    const/4 v0, 0x1

    new-array v1, v0, [Landroid/widget/TextView;

    iget-object v2, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->mEtContent:Landroid/widget/EditText;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {p1, v1}, Lcom/hozonauto/widget/utils/FontUtils;->setTextSizeByFontScale(I[Landroid/widget/TextView;)V

    .line 326
    sget p1, Lcom/hozon/R$dimen;->font_size_8:I

    const/4 v1, 0x2

    new-array v1, v1, [Landroid/widget/TextView;

    iget-object v2, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mTvWarnOccupy:Landroid/widget/TextView;

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mTvWarn:Landroid/widget/TextView;

    aput-object v2, v1, v0

    invoke-static {p1, v1}, Lcom/hozonauto/widget/utils/FontUtils;->setTextSizeByFontScale(I[Landroid/widget/TextView;)V

    :cond_39
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 7
    .param p1    # Landroid/view/LayoutInflater;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/view/ViewGroup;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # Landroid/os/Bundle;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "inflater",
            "container",
            "savedInstanceState"
        }
    .end annotation

    .line 108
    new-instance v0, Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;-><init>(Landroid/content/res/Configuration;)V

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    .line 109
    invoke-direct {p0}, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->setDefaultValue()V

    .line 110
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/hozon/R$layout;->common_input_box:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 111
    invoke-direct {p0, v0}, Lcom/hozonauto/widget/dialog/CommonInputDialogFragment;->handleContentView(Landroid/view/View;)V

    .line 112
    iput-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mContentView:Landroid/view/View;

    .line 113
    invoke-super {p0, p1, p2, p3}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object p1

    .line 114
    invoke-virtual {p0}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->setDialogLocation()V

    return-object p1
.end method

.method public setContentDescription(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "content"
        }
    .end annotation

    .line 99
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "$HozonWidget_CommonInputDialogFragment"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 100
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mContentView:Landroid/view/View;

    if-eqz v0, :cond_18

    .line 101
    invoke-virtual {v0, p1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_18
    return-void
.end method
