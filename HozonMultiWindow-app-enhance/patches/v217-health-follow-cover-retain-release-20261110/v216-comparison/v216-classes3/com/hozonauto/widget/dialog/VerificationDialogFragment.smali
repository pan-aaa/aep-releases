.class public Lcom/hozonauto/widget/dialog/VerificationDialogFragment;
.super Lcom/hozonauto/widget/dialog/BaseDialogFragment;
.source "VerificationDialogFragment.java"


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "ValidFragment"
    }
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/widget/dialog/VerificationDialogFragment$ICountDownCallBack;
    }
.end annotation


# instance fields
.field private configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

.field protected mAutoSend:Z

.field private mCountDownCallback:Lcom/hozonauto/widget/dialog/VerificationDialogFragment$ICountDownCallBack;

.field private mCountDownMilliSec:I

.field private mCountDownTimer:Landroid/os/CountDownTimer;

.field private mEtVerfyCode:Landroid/widget/EditText;

.field private mIvDel:Landroid/widget/ImageView;

.field protected mMaxLength:I

.field protected mSendBySelf:Z

.field private mSendVerifyCodeListener:Landroid/view/View$OnClickListener;

.field private mTvSendVerifyCode:Landroid/widget/TextView;

.field private mVerifySuggestText:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 52
    invoke-direct {p0}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;-><init>()V

    const/4 v0, 0x0

    .line 46
    iput-boolean v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mAutoSend:Z

    const/4 v0, 0x1

    .line 48
    iput-boolean v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mSendBySelf:Z

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/widget/dialog/VerificationDialogFragment;)Landroid/widget/TextView;
    .registers 1

    .line 36
    iget-object p0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mTvSendVerifyCode:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/hozonauto/widget/dialog/VerificationDialogFragment;)Landroid/widget/ImageView;
    .registers 1

    .line 36
    iget-object p0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mIvDel:Landroid/widget/ImageView;

    return-object p0
.end method

.method private initVerifyCodeView(Landroid/view/View;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "contentView"
        }
    .end annotation

    .line 158
    sget v0, Lcom/hozon/R$id;->et_verifycode:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mEtVerfyCode:Landroid/widget/EditText;

    .line 159
    iget v1, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mMaxLength:I

    const/4 v2, 0x0

    if-lez v1, :cond_22

    iget-object v1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->inputFilters:[Landroid/text/InputFilter;

    if-nez v1, :cond_22

    const/4 v1, 0x1

    new-array v1, v1, [Landroid/text/InputFilter;

    .line 160
    new-instance v3, Landroid/text/InputFilter$LengthFilter;

    iget v4, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mMaxLength:I

    invoke-direct {v3, v4}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    aput-object v3, v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 162
    :cond_22
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mEtVerfyCode:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 163
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mEtVerfyCode:Landroid/widget/EditText;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mEditText:Landroid/widget/EditText;

    .line 164
    sget v0, Lcom/hozon/R$id;->bg_edit:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mEditBg:Landroid/widget/LinearLayout;

    .line 165
    sget v0, Lcom/hozon/R$id;->iv_clear:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mIvDel:Landroid/widget/ImageView;

    .line 166
    new-instance v1, Lcom/hozonauto/widget/dialog/-$$Lambda$VerificationDialogFragment$pd8K8UoEnidDvATEaomhQxswPLM;

    invoke-direct {v1, p0}, Lcom/hozonauto/widget/dialog/-$$Lambda$VerificationDialogFragment$pd8K8UoEnidDvATEaomhQxswPLM;-><init>(Lcom/hozonauto/widget/dialog/VerificationDialogFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 170
    sget v0, Lcom/hozon/R$id;->tv_send_verification:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mTvSendVerifyCode:Landroid/widget/TextView;

    .line 171
    sget v1, Lcom/hozon/R$string;->send_verification_code:I

    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 172
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mTvSendVerifyCode:Landroid/widget/TextView;

    new-instance v1, Lcom/hozonauto/widget/dialog/-$$Lambda$VerificationDialogFragment$HTejBBThKNjeRNr1rIVTOLxmH3Q;

    invoke-direct {v1, p0}, Lcom/hozonauto/widget/dialog/-$$Lambda$VerificationDialogFragment$HTejBBThKNjeRNr1rIVTOLxmH3Q;-><init>(Lcom/hozonauto/widget/dialog/VerificationDialogFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 181
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mTvSendVerifyCode:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Lcom/hozonauto/widget/dialog/VerificationDialogFragment$1;

    invoke-direct {v1, p0}, Lcom/hozonauto/widget/dialog/VerificationDialogFragment$1;-><init>(Lcom/hozonauto/widget/dialog/VerificationDialogFragment;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 192
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mEtVerfyCode:Landroid/widget/EditText;

    new-instance v1, Lcom/hozonauto/widget/dialog/VerificationDialogFragment$2;

    invoke-direct {v1, p0}, Lcom/hozonauto/widget/dialog/VerificationDialogFragment$2;-><init>(Lcom/hozonauto/widget/dialog/VerificationDialogFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 227
    sget v0, Lcom/hozon/R$id;->tv_warn:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mTvWarn:Landroid/widget/TextView;

    const/16 v1, 0x8

    .line 228
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 230
    sget v0, Lcom/hozon/R$id;->tv_warn_ocuppy:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mTvWarnOccupy:Landroid/widget/TextView;

    if-eqz p1, :cond_9a

    .line 232
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_9a
    return-void
.end method

.method private setDefaultValue()V
    .registers 2

    .line 334
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mTitle:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 335
    sget v0, Lcom/hozon/R$string;->verification_code_dialog_title:I

    invoke-virtual {p0, v0}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mTitle:Ljava/lang/String;

    .line 337
    :cond_10
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mVerifySuggestText:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 338
    sget v0, Lcom/hozon/R$string;->input_verification_code_suggest:I

    invoke-virtual {p0, v0}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mVerifySuggestText:Ljava/lang/String;

    :cond_20
    const/4 v0, 0x0

    .line 341
    iput v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mPrimaryBtnStyle:I

    .line 342
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mPrimaryBtnText:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_33

    .line 343
    sget v0, Lcom/hozon/R$string;->confirm:I

    invoke-virtual {p0, v0}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mPrimaryBtnText:Ljava/lang/String;

    :cond_33
    const/4 v0, 0x1

    .line 345
    iput v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mSecondaryBtnStyle:I

    .line 346
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mSecondaryBtnText:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_46

    .line 347
    sget v0, Lcom/hozon/R$string;->cancel:I

    invoke-virtual {p0, v0}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mSecondaryBtnText:Ljava/lang/String;

    :cond_46
    return-void
.end method


# virtual methods
.method public synthetic lambda$initVerifyCodeView$0$VerificationDialogFragment(Landroid/view/View;)V
    .registers 3

    .line 167
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mEtVerfyCode:Landroid/widget/EditText;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 168
    iget-object p1, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mIvDel:Landroid/widget/ImageView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method public synthetic lambda$initVerifyCodeView$1$VerificationDialogFragment(Landroid/view/View;)V
    .registers 3

    .line 173
    iget-boolean v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mSendBySelf:Z

    if-eqz v0, :cond_7

    .line 174
    invoke-virtual {p0}, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->startCountDown()V

    .line 176
    :cond_7
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mSendVerifyCodeListener:Landroid/view/View$OnClickListener;

    if-eqz v0, :cond_e

    .line 177
    invoke-interface {v0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    :cond_e
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 7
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

    .line 98
    invoke-super {p0, p1}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 99
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isThemeChanged(Landroid/content/res/Configuration;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 100
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mIvDel:Landroid/widget/ImageView;

    if-eqz v0, :cond_14

    .line 101
    sget v1, Lcom/hozon/R$drawable;->app_icon_close:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 104
    :cond_14
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isScaleChanged(Landroid/content/res/Configuration;)Z

    move-result p1

    if-eqz p1, :cond_3d

    .line 105
    sget p1, Lcom/hozon/R$dimen;->button_medium:I

    const/4 v0, 0x2

    new-array v1, v0, [Landroid/widget/TextView;

    iget-object v2, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mEtVerfyCode:Landroid/widget/EditText;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mTvSendVerifyCode:Landroid/widget/TextView;

    const/4 v4, 0x1

    aput-object v2, v1, v4

    invoke-static {p1, v1}, Lcom/hozonauto/widget/utils/FontUtils;->setTextSizeByFontScale(I[Landroid/widget/TextView;)V

    .line 106
    sget p1, Lcom/hozon/R$dimen;->font_size_8:I

    new-array v0, v0, [Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mTvWarnOccupy:Landroid/widget/TextView;

    aput-object v1, v0, v3

    iget-object v1, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mTvWarn:Landroid/widget/TextView;

    aput-object v1, v0, v4

    invoke-static {p1, v0}, Lcom/hozonauto/widget/utils/FontUtils;->setTextSizeByFontScale(I[Landroid/widget/TextView;)V

    :cond_3d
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

    .line 140
    new-instance v0, Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;-><init>(Landroid/content/res/Configuration;)V

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    .line 141
    invoke-direct {p0}, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->setDefaultValue()V

    .line 142
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/hozon/R$layout;->verifycode_input_box:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 143
    invoke-direct {p0, v0}, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->initVerifyCodeView(Landroid/view/View;)V

    .line 144
    iput-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mContentView:Landroid/view/View;

    .line 145
    invoke-super {p0, p1, p2, p3}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object p1

    .line 147
    invoke-virtual {p0}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->setDialogLocation()V

    return-object p1
.end method

.method public onDestroy()V
    .registers 2

    .line 120
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mCountDownTimer:Landroid/os/CountDownTimer;

    if-eqz v0, :cond_7

    .line 121
    invoke-virtual {v0}, Landroid/os/CountDownTimer;->cancel()V

    .line 123
    :cond_7
    invoke-super {p0}, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->onDestroy()V

    return-void
.end method

.method public performVerfiyBtnClick()V
    .registers 2

    .line 252
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mTvSendVerifyCode:Landroid/widget/TextView;

    if-eqz v0, :cond_7

    .line 253
    invoke-virtual {v0}, Landroid/widget/TextView;->performClick()Z

    :cond_7
    return-void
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

    .line 112
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "$HozonWidget_VerificationDialogFragment"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 113
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/BaseDialogFragment;->mContentView:Landroid/view/View;

    if-eqz v0, :cond_18

    .line 114
    invoke-virtual {v0, p1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_18
    return-void
.end method

.method public setSendAgainStatus()V
    .registers 5

    .line 241
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mTvSendVerifyCode:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->text_blue:I

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 242
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mTvSendVerifyCode:Landroid/widget/TextView;

    sget v1, Lcom/hozon/R$string;->send_again:I

    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 243
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mTvSendVerifyCode:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setClickable(Z)V

    return-void
.end method

.method public startCountDown()V
    .registers 9

    .line 285
    sget v0, Lcom/hozon/R$color;->function_color_link_disable:I

    .line 286
    iget-object v1, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mTvSendVerifyCode:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v0}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 288
    new-instance v0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment$3;

    iget v1, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mCountDownMilliSec:I

    mul-int/lit16 v1, v1, 0x3e8

    add-int/lit8 v1, v1, 0x64

    int-to-long v4, v1

    const-wide/16 v6, 0x3e8

    move-object v2, v0

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lcom/hozonauto/widget/dialog/VerificationDialogFragment$3;-><init>(Lcom/hozonauto/widget/dialog/VerificationDialogFragment;JJ)V

    iput-object v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mCountDownTimer:Landroid/os/CountDownTimer;

    .line 308
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mTvSendVerifyCode:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 309
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mCountDownTimer:Landroid/os/CountDownTimer;

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->start()Landroid/os/CountDownTimer;

    return-void
.end method

.method public stopCountDown()V
    .registers 4

    .line 264
    :try_start_0
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mTvSendVerifyCode:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->function_color_link_default:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_f} :catch_10

    goto :goto_14

    :catch_10
    move-exception v0

    .line 266
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 268
    :goto_14
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mTvSendVerifyCode:Landroid/widget/TextView;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    const-string v0, "VerificationDialogFragment"

    const-string v1, "onFinish is called"

    .line 269
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 270
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mCountDownCallback:Lcom/hozonauto/widget/dialog/VerificationDialogFragment$ICountDownCallBack;

    if-eqz v0, :cond_29

    .line 271
    invoke-interface {v0}, Lcom/hozonauto/widget/dialog/VerificationDialogFragment$ICountDownCallBack;->finish()V

    .line 273
    :cond_29
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_32

    .line 274
    invoke-virtual {p0}, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->setSendAgainStatus()V

    .line 276
    :cond_32
    iget-object v0, p0, Lcom/hozonauto/widget/dialog/VerificationDialogFragment;->mCountDownTimer:Landroid/os/CountDownTimer;

    if-eqz v0, :cond_39

    .line 277
    invoke-virtual {v0}, Landroid/os/CountDownTimer;->cancel()V

    :cond_39
    return-void
.end method
