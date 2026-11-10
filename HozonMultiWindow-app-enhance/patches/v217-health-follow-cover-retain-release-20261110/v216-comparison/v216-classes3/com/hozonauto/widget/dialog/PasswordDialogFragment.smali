.class public Lcom/hozonauto/widget/dialog/PasswordDialogFragment;
.super Lcom/hozonauto/widget/dialog/BaseDialogFragment;
.source "PasswordDialogFragment.java"


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "ValidFragment"
    }
.end annotation


# instance fields
.field private configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

.field private mCheckBoxMask:Landroid/widget/CheckBox;

.field private mDelIconDescription:Ljava/lang/String;

.field private mEtPassword:Landroid/widget/EditText;

.field private mHintText:Ljava/lang/String;

.field private mIvDel:Landroid/widget/ImageView;

.field protected mMaxLength:I

.field private mPasswordSuggestText:Ljava/lang/String;

.field protected mTextShowType:I

.field private mVisibleIconDescription:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 55
    invoke-direct {p0}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;-><init>()V

    const-string v0, ""

    .line 45
    iput-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mHintText:Ljava/lang/String;

    const/4 v0, 0x1

    .line 51
    iput v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mTextShowType:I

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/widget/dialog/PasswordDialogFragment;)Landroid/widget/CheckBox;
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mCheckBoxMask:Landroid/widget/CheckBox;

    return-object p0
.end method

.method static synthetic access$100(Lcom/hozonauto/widget/dialog/PasswordDialogFragment;)Landroid/widget/EditText;
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mEtPassword:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$200(Lcom/hozonauto/widget/dialog/PasswordDialogFragment;)Landroid/widget/ImageView;
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mIvDel:Landroid/widget/ImageView;

    return-object p0
.end method

.method private handlePasswordView(Landroid/view/View;)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "contentView"
        }
    .end annotation

    .line 148
    sget v0, Lcom/hozon/R$id;->et_password:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mEtPassword:Landroid/widget/EditText;

    .line 149
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mHintText:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_19

    .line 150
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mEtPassword:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mHintText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 153
    :cond_19
    iget v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mMaxLength:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-lez v0, :cond_33

    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->inputFilters:[Landroid/text/InputFilter;

    if-nez v0, :cond_33

    .line 154
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mEtPassword:Landroid/widget/EditText;

    new-array v3, v1, [Landroid/text/InputFilter;

    new-instance v4, Landroid/text/InputFilter$LengthFilter;

    iget v5, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mMaxLength:I

    invoke-direct {v4, v5}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    aput-object v4, v3, v2

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 156
    :cond_33
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mEtPassword:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 157
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mEtPassword:Landroid/widget/EditText;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mEditText:Landroid/widget/EditText;

    .line 158
    sget v0, Lcom/hozon/R$id;->iv_clear:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mIvDel:Landroid/widget/ImageView;

    .line 159
    sget v0, Lcom/hozon/R$id;->password_edit_bg:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mEditBg:Landroid/widget/LinearLayout;

    .line 160
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mDelIconDescription:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5f

    .line 161
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mIvDel:Landroid/widget/ImageView;

    iget-object v3, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mDelIconDescription:Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 163
    :cond_5f
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mIvDel:Landroid/widget/ImageView;

    new-instance v3, Lcom/hozonauto/widget/dialog/-$$Lambda$PasswordDialogFragment$mIkrSaxIVna9VWFlwyL0aHc9FlE;

    invoke-direct {v3, p0}, Lcom/hozonauto/widget/dialog/-$$Lambda$PasswordDialogFragment$mIkrSaxIVna9VWFlwyL0aHc9FlE;-><init>(Lcom/hozonauto/widget/dialog/PasswordDialogFragment;)V

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 167
    sget v0, Lcom/hozon/R$id;->iv_mask:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mCheckBoxMask:Landroid/widget/CheckBox;

    .line 169
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mVisibleIconDescription:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_82

    .line 170
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mCheckBoxMask:Landroid/widget/CheckBox;

    iget-object v3, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mVisibleIconDescription:Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/widget/CheckBox;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 172
    :cond_82
    iget v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mTextShowType:I

    if-nez v0, :cond_a0

    .line 173
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mCheckBoxMask:Landroid/widget/CheckBox;

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 174
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mCheckBoxMask:Landroid/widget/CheckBox;

    sget v1, Lcom/hozon/R$string;->hidenPassword:I

    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 176
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mEtPassword:Landroid/widget/EditText;

    invoke-static {}, Landroid/text/method/HideReturnsTransformationMethod;->getInstance()Landroid/text/method/HideReturnsTransformationMethod;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    goto :goto_b9

    .line 178
    :cond_a0
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mCheckBoxMask:Landroid/widget/CheckBox;

    sget v3, Lcom/hozon/R$string;->showPassword:I

    invoke-virtual {p0, v3}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/CheckBox;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 179
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mCheckBoxMask:Landroid/widget/CheckBox;

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 181
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mEtPassword:Landroid/widget/EditText;

    invoke-static {}, Lcom/hozonauto/widget/dialog/PasswordTransformationMethod;->getInstance()Lcom/hozonauto/widget/dialog/PasswordTransformationMethod;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    .line 183
    :goto_b9
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mCheckBoxMask:Landroid/widget/CheckBox;

    new-instance v1, Lcom/hozonauto/widget/dialog/PasswordDialogFragment$1;

    invoke-direct {v1, p0}, Lcom/hozonauto/widget/dialog/PasswordDialogFragment$1;-><init>(Lcom/hozonauto/widget/dialog/PasswordDialogFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 200
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mEtPassword:Landroid/widget/EditText;

    new-instance v1, Lcom/hozonauto/widget/dialog/PasswordDialogFragment$2;

    invoke-direct {v1, p0}, Lcom/hozonauto/widget/dialog/PasswordDialogFragment$2;-><init>(Lcom/hozonauto/widget/dialog/PasswordDialogFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 236
    sget v0, Lcom/hozon/R$id;->tv_warn:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mTvWarn:Landroid/widget/TextView;

    const/16 v1, 0x8

    .line 237
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 238
    sget v0, Lcom/hozon/R$id;->tv_warn_ocuppy:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mTvWarnOccupy:Landroid/widget/TextView;

    if-eqz p1, :cond_eb

    .line 240
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_eb
    return-void
.end method

.method private setDefaultValue()V
    .registers 2

    .line 286
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mTitle:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 287
    sget v0, Lcom/hozon/R$string;->password_dialog_title:I

    invoke-virtual {p0, v0}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mTitle:Ljava/lang/String;

    .line 289
    :cond_10
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mPasswordSuggestText:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 290
    sget v0, Lcom/hozon/R$string;->password_reminder:I

    invoke-virtual {p0, v0}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mPasswordSuggestText:Ljava/lang/String;

    :cond_20
    const/4 v0, 0x0

    .line 293
    iput v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mPrimaryBtnStyle:I

    .line 294
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mPrimaryBtnText:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_33

    .line 295
    sget v0, Lcom/hozon/R$string;->confirm:I

    invoke-virtual {p0, v0}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mPrimaryBtnText:Ljava/lang/String;

    :cond_33
    const/4 v0, 0x1

    .line 297
    iput v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mSecondaryBtnStyle:I

    .line 298
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mSecondaryBtnText:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_46

    .line 299
    sget v0, Lcom/hozon/R$string;->cancel:I

    invoke-virtual {p0, v0}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mSecondaryBtnText:Ljava/lang/String;

    :cond_46
    return-void
.end method


# virtual methods
.method public synthetic lambda$handlePasswordView$0$PasswordDialogFragment(Landroid/view/View;)V
    .registers 3

    .line 164
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mEtPassword:Landroid/widget/EditText;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 165
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mIvDel:Landroid/widget/ImageView;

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

    .line 118
    invoke-super {p0, p1}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 119
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isThemeChanged(Landroid/content/res/Configuration;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 120
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mIvDel:Landroid/widget/ImageView;

    if-eqz v0, :cond_14

    .line 121
    sget v1, Lcom/hozon/R$drawable;->app_icon_close:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 123
    :cond_14
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mCheckBoxMask:Landroid/widget/CheckBox;

    if-eqz v0, :cond_25

    .line 124
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozon/R$drawable;->dialog_password_checkbox_selector:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 127
    :cond_25
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isScaleChanged(Landroid/content/res/Configuration;)Z

    move-result p1

    if-eqz p1, :cond_4a

    .line 128
    sget p1, Lcom/hozon/R$dimen;->button_medium:I

    const/4 v0, 0x1

    new-array v1, v0, [Landroid/widget/TextView;

    iget-object v2, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->mEtPassword:Landroid/widget/EditText;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {p1, v1}, Lcom/hozonauto/widget/utils/FontUtils;->setTextSizeByFontScale(I[Landroid/widget/TextView;)V

    .line 129
    sget p1, Lcom/hozon/R$dimen;->font_size_8:I

    const/4 v1, 0x2

    new-array v1, v1, [Landroid/widget/TextView;

    iget-object v2, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mTvWarnOccupy:Landroid/widget/TextView;

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mTvWarn:Landroid/widget/TextView;

    aput-object v2, v1, v0

    invoke-static {p1, v1}, Lcom/hozonauto/widget/utils/FontUtils;->setTextSizeByFontScale(I[Landroid/widget/TextView;)V

    :cond_4a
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

    .line 103
    new-instance v0, Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;-><init>(Landroid/content/res/Configuration;)V

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    .line 104
    invoke-direct {p0}, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->setDefaultValue()V

    .line 105
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/hozon/R$layout;->password_input_box:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 107
    invoke-direct {p0, v0}, Lcom/hozonauto/widget/dialog/PasswordDialogFragment;->handlePasswordView(Landroid/view/View;)V

    .line 108
    iput-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mContentView:Landroid/view/View;

    .line 109
    invoke-super {p0, p1, p2, p3}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object p1

    .line 110
    invoke-virtual {p0}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->setDialogLocation()V

    const-string p2, "PasswordDialogFragment"

    const-string p3, "onCreateView: dialogpop showSoftKeyBoard is called onCreate"

    .line 112
    invoke-static {p2, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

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

    .line 136
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "$HozonWidget_PasswordDialogFragment"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 137
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mContentView:Landroid/view/View;

    if-eqz v0, :cond_18

    .line 138
    invoke-virtual {v0, p1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_18
    return-void
.end method
