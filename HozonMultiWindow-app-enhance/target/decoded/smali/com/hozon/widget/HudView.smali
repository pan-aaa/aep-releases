.class public Lcom/hozon/widget/HudView;
.super Landroid/widget/LinearLayout;
.source "HudView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozon/widget/HudView$HUDType;
    }
.end annotation


# instance fields
.field private isWarning:Z

.field private mAnimator:Landroid/view/ViewPropertyAnimator;

.field private mHudType:I

.field private mIconSize:I

.field private mIvHudIcon:Landroid/widget/ImageView;

.field private mMessageTextSize:I

.field private mPbHudProgress:Lcom/hozon/widget/ProgressBar;

.field private mProgress:I

.field private mTvHudMessage:Landroid/widget/TextView;

.field private mTvHudProgress:Landroid/widget/TextView;

.field private mTvTitle:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    const/4 v0, 0x0

    .line 70
    invoke-direct {p0, p1, v0}, Lcom/hozon/widget/HudView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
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

    .line 74
    invoke-direct {p0, p1, p2, v0}, Lcom/hozon/widget/HudView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1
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

    const/4 v0, 0x0

    .line 78
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/hozon/widget/HudView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "attrs",
            "defStyleAttr",
            "defStyleRes"
        }
    .end annotation

    .line 82
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/4 p1, 0x0

    .line 43
    iput-boolean p1, p0, Lcom/hozon/widget/HudView;->isWarning:Z

    .line 83
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p3

    sget-object p4, Lcom/hozon/R$styleable;->HudView:[I

    invoke-virtual {p3, p2, p4}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    if-nez p2, :cond_0

    return-void

    .line 87
    :cond_0
    sget p3, Lcom/hozon/R$styleable;->HudView_HudType:I

    invoke-virtual {p2, p3, p1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p3

    iput p3, p0, Lcom/hozon/widget/HudView;->mHudType:I

    .line 88
    sget p3, Lcom/hozon/R$styleable;->HudView_messageTextSize:I

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    sget v0, Lcom/hozon/R$dimen;->body_medium:I

    invoke-virtual {p4, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p4

    float-to-int p4, p4

    invoke-virtual {p2, p3, p4}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result p3

    iput p3, p0, Lcom/hozon/widget/HudView;->mMessageTextSize:I

    .line 89
    sget p3, Lcom/hozon/R$styleable;->HudView_icon_size:I

    invoke-virtual {p2, p3, p1}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result p3

    iput p3, p0, Lcom/hozon/widget/HudView;->mIconSize:I

    .line 90
    invoke-direct {p0}, Lcom/hozon/widget/HudView;->initView()V

    .line 91
    sget p3, Lcom/hozon/R$styleable;->HudView_textMessage:I

    invoke-virtual {p2, p3}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p3

    .line 92
    sget p4, Lcom/hozon/R$styleable;->HudView_icon:I

    invoke-virtual {p2, p4, p1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p1

    .line 93
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p4

    if-nez p4, :cond_1

    .line 94
    invoke-virtual {p0, p3}, Lcom/hozon/widget/HudView;->setMessage(Ljava/lang/CharSequence;)V

    :cond_1
    if-eqz p1, :cond_2

    .line 97
    invoke-virtual {p0, p1}, Lcom/hozon/widget/HudView;->setIcon(I)V

    .line 99
    :cond_2
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method static synthetic access$001(Lcom/hozon/widget/HudView;I)V
    .locals 0

    .line 34
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method static synthetic access$101(Lcom/hozon/widget/HudView;I)V
    .locals 0

    .line 34
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method static synthetic access$200(Lcom/hozon/widget/HudView;)Landroid/widget/TextView;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/hozon/widget/HudView;->mTvHudMessage:Landroid/widget/TextView;

    return-object p0
.end method

.method private initLayoutRes()I
    .locals 2

    .line 160
    iget v0, p0, Lcom/hozon/widget/HudView;->mHudType:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 161
    sget v0, Lcom/hozon/R$layout;->view_hud_voice:I

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 163
    sget v0, Lcom/hozon/R$layout;->view_hud_light:I

    goto :goto_0

    :cond_1
    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    .line 165
    sget v0, Lcom/hozon/R$layout;->view_hud_loading:I

    goto :goto_0

    .line 167
    :cond_2
    sget v0, Lcom/hozon/R$layout;->view_hud_normal:I

    :goto_0
    return v0
.end method

.method private initView()V
    .locals 3

    .line 133
    invoke-direct {p0}, Lcom/hozon/widget/HudView;->initLayoutRes()I

    move-result v0

    .line 134
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v0, p0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 135
    sget v0, Lcom/hozon/R$id;->iv_hud_icon:I

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/hozon/widget/HudView;->mIvHudIcon:Landroid/widget/ImageView;

    .line 136
    sget v0, Lcom/hozon/R$id;->tv_hud_progress:I

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozon/widget/HudView;->mTvHudProgress:Landroid/widget/TextView;

    .line 137
    sget v0, Lcom/hozon/R$id;->pb_hud_progress:I

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hozon/widget/ProgressBar;

    iput-object v0, p0, Lcom/hozon/widget/HudView;->mPbHudProgress:Lcom/hozon/widget/ProgressBar;

    .line 138
    sget v0, Lcom/hozon/R$id;->tv_hud_message:I

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozon/widget/HudView;->mTvHudMessage:Landroid/widget/TextView;

    .line 139
    sget v0, Lcom/hozon/R$id;->tv_hud_title:I

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozon/widget/HudView;->mTvTitle:Landroid/widget/TextView;

    .line 140
    iget v0, p0, Lcom/hozon/widget/HudView;->mIconSize:I

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/hozon/widget/HudView;->mIvHudIcon:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    .line 141
    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 143
    iget v1, p0, Lcom/hozon/widget/HudView;->mIconSize:I

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 144
    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 145
    iget-object v1, p0, Lcom/hozon/widget/HudView;->mIvHudIcon:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 148
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/HudView;->mTvHudMessage:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 149
    iget v1, p0, Lcom/hozon/widget/HudView;->mMessageTextSize:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    :cond_1
    return-void
.end method


# virtual methods
.method public getHudView()Landroid/view/View;
    .locals 0

    return-object p0
.end method

.method public getProgress()I
    .locals 1

    .line 215
    iget v0, p0, Lcom/hozon/widget/HudView;->mProgress:I

    return v0
.end method

.method public isWarning()Z
    .locals 1

    .line 360
    iget-boolean v0, p0, Lcom/hozon/widget/HudView;->isWarning:Z

    return v0
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newConfig"
        }
    .end annotation

    .line 104
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 105
    sget p1, Lcom/hozon/R$id;->fl_hud_base:I

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 107
    iget-boolean v0, p0, Lcom/hozon/widget/HudView;->isWarning:Z

    invoke-virtual {p0, v0}, Lcom/hozon/widget/HudView;->setWarning(Z)V

    .line 108
    iget-object v0, p0, Lcom/hozon/widget/HudView;->mIvHudIcon:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    .line 109
    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 111
    :cond_0
    iget-object v0, p0, Lcom/hozon/widget/HudView;->mTvHudProgress:Landroid/widget/TextView;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 112
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$color;->neutral_color_text_text5:I

    invoke-virtual {v2, v3, v1}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 114
    :cond_1
    iget-object v0, p0, Lcom/hozon/widget/HudView;->mPbHudProgress:Lcom/hozon/widget/ProgressBar;

    if-eqz v0, :cond_2

    .line 115
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$drawable;->bg_progress_bar:I

    invoke-static {v2, v3, v1}, Landroidx/core/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 117
    :cond_2
    iget-object v0, p0, Lcom/hozon/widget/HudView;->mTvHudMessage:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    .line 118
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$color;->neutral_color_text_text5:I

    invoke-virtual {v2, v3, v1}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 120
    :cond_3
    iget-object v0, p0, Lcom/hozon/widget/HudView;->mTvTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_4

    .line 121
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/hozon/R$color;->neutral_color_text_text5:I

    invoke-virtual {v2, v3, v1}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 123
    :cond_4
    iget v0, p0, Lcom/hozon/widget/HudView;->mHudType:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_6

    .line 124
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->dp_16:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    .line 125
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getPaddingTop()I

    move-result v1

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getPaddingBottom()I

    move-result v2

    invoke-virtual {p1, v0, v1, v0, v2}, Landroid/view/View;->setPadding(IIII)V

    goto :goto_0

    .line 128
    :cond_5
    invoke-direct {p0}, Lcom/hozon/widget/HudView;->initView()V

    :cond_6
    :goto_0
    return-void
.end method

.method public setDisplayText(II)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "currentValue",
            "maxValue"
        }
    .end annotation

    .line 261
    iget-object v0, p0, Lcom/hozon/widget/HudView;->mTvHudProgress:Landroid/widget/TextView;

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/hozon/widget/HudView;->mPbHudProgress:Lcom/hozon/widget/ProgressBar;

    if-eqz v0, :cond_8

    int-to-float v1, p1

    int-to-float p2, p2

    div-float/2addr v1, p2

    const/high16 p2, 0x42c80000    # 100.0f

    mul-float/2addr v1, p2

    float-to-int p2, v1

    if-gtz p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    .line 265
    :cond_0
    invoke-virtual {v0}, Landroid/widget/SeekBar;->getMax()I

    move-result v0

    if-le p2, v0, :cond_1

    .line 266
    iget-object p2, p0, Lcom/hozon/widget/HudView;->mPbHudProgress:Lcom/hozon/widget/ProgressBar;

    invoke-virtual {p2}, Landroid/widget/SeekBar;->getMax()I

    move-result p2

    .line 268
    :cond_1
    :goto_0
    iget v0, p0, Lcom/hozon/widget/HudView;->mHudType:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    goto :goto_1

    .line 284
    :cond_2
    iget-object v0, p0, Lcom/hozon/widget/HudView;->mIvHudIcon:Landroid/widget/ImageView;

    check-cast v0, Lcom/hozon/widget/LightView;

    invoke-virtual {v0, p2}, Lcom/hozon/widget/LightView;->setProgress(I)V

    goto :goto_1

    :cond_3
    if-nez p2, :cond_4

    .line 271
    iget-object v0, p0, Lcom/hozon/widget/HudView;->mIvHudIcon:Landroid/widget/ImageView;

    sget v1, Lcom/hozon/R$drawable;->ic_hud_sound_mute:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_1

    .line 273
    :cond_4
    iget-object v0, p0, Lcom/hozon/widget/HudView;->mPbHudProgress:Lcom/hozon/widget/ProgressBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getMax()I

    move-result v0

    const v1, 0x3ecccccd    # 0.4f

    if-lez p2, :cond_5

    int-to-float v2, p2

    int-to-float v3, v0

    mul-float/2addr v3, v1

    cmpg-float v2, v2, v3

    if-gez v2, :cond_5

    .line 275
    iget-object v0, p0, Lcom/hozon/widget/HudView;->mIvHudIcon:Landroid/widget/ImageView;

    sget v1, Lcom/hozon/R$drawable;->ic_hud_sound_small:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_1

    :cond_5
    int-to-float v2, p2

    int-to-float v0, v0

    mul-float/2addr v1, v0

    cmpl-float v1, v2, v1

    const v3, 0x3f4ccccd    # 0.8f

    if-ltz v1, :cond_6

    mul-float v1, v0, v3

    cmpg-float v1, v2, v1

    if-gez v1, :cond_6

    .line 277
    iget-object v0, p0, Lcom/hozon/widget/HudView;->mIvHudIcon:Landroid/widget/ImageView;

    sget v1, Lcom/hozon/R$drawable;->ic_hud_sound_middle:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_1

    :cond_6
    mul-float/2addr v0, v3

    cmpl-float v0, v2, v0

    if-ltz v0, :cond_7

    .line 279
    iget-object v0, p0, Lcom/hozon/widget/HudView;->mIvHudIcon:Landroid/widget/ImageView;

    sget v1, Lcom/hozon/R$drawable;->ic_hud_sound_large:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 289
    :cond_7
    :goto_1
    iput p2, p0, Lcom/hozon/widget/HudView;->mProgress:I

    .line 290
    iget-object v0, p0, Lcom/hozon/widget/HudView;->mTvHudProgress:Landroid/widget/TextView;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 291
    iget-object p1, p0, Lcom/hozon/widget/HudView;->mPbHudProgress:Lcom/hozon/widget/ProgressBar;

    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->setProgress(I)V

    :cond_8
    return-void
.end method

.method public setHudType(I)V
    .locals 1
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "SupportAnnotationUsage"
        }
    .end annotation

    .annotation runtime Landroid/view/RemotableViewMethod;
    .end annotation

    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "hudType"
        }
    .end annotation

    .line 179
    iget v0, p0, Lcom/hozon/widget/HudView;->mHudType:I

    if-ne v0, p1, :cond_0

    return-void

    .line 182
    :cond_0
    iput p1, p0, Lcom/hozon/widget/HudView;->mHudType:I

    .line 183
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 184
    invoke-direct {p0}, Lcom/hozon/widget/HudView;->initView()V

    .line 185
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->requestLayout()V

    return-void
.end method

.method public setIcon(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "res"
        }
    .end annotation

    .line 299
    iget-object v0, p0, Lcom/hozon/widget/HudView;->mIvHudIcon:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    .line 300
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_0
    return-void
.end method

.method public setIcon(Landroid/graphics/drawable/Drawable;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "drawable"
        }
    .end annotation

    .line 308
    iget-object v0, p0, Lcom/hozon/widget/HudView;->mIvHudIcon:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    .line 309
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method public setMessage(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "res"
        }
    .end annotation

    .line 317
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/hozon/widget/HudView;->setMessage(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setMessage(Ljava/lang/CharSequence;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "text"
        }
    .end annotation

    .line 324
    iget-object v0, p0, Lcom/hozon/widget/HudView;->mTvHudMessage:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 325
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 326
    iget-object p1, p0, Lcom/hozon/widget/HudView;->mTvHudMessage:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    new-instance v0, Lcom/hozon/widget/HudView$3;

    invoke-direct {v0, p0}, Lcom/hozon/widget/HudView$3;-><init>(Lcom/hozon/widget/HudView;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :cond_0
    return-void
.end method

.method public setProgress(I)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "progress"
        }
    .end annotation

    .line 222
    iget-object v0, p0, Lcom/hozon/widget/HudView;->mTvHudProgress:Landroid/widget/TextView;

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/hozon/widget/HudView;->mPbHudProgress:Lcom/hozon/widget/ProgressBar;

    if-eqz v0, :cond_8

    const/4 v1, 0x0

    if-gtz p1, :cond_0

    move p1, v1

    goto :goto_0

    .line 225
    :cond_0
    invoke-virtual {v0}, Landroid/widget/SeekBar;->getMax()I

    move-result v0

    if-le p1, v0, :cond_1

    .line 226
    iget-object p1, p0, Lcom/hozon/widget/HudView;->mPbHudProgress:Lcom/hozon/widget/ProgressBar;

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getMax()I

    move-result p1

    .line 228
    :cond_1
    :goto_0
    iget v0, p0, Lcom/hozon/widget/HudView;->mHudType:I

    const/4 v2, 0x1

    if-eq v0, v2, :cond_3

    const/4 v3, 0x2

    if-eq v0, v3, :cond_2

    goto :goto_1

    .line 244
    :cond_2
    iget-object v0, p0, Lcom/hozon/widget/HudView;->mIvHudIcon:Landroid/widget/ImageView;

    check-cast v0, Lcom/hozon/widget/LightView;

    invoke-virtual {v0, p1}, Lcom/hozon/widget/LightView;->setProgress(I)V

    goto :goto_1

    :cond_3
    if-nez p1, :cond_4

    .line 231
    iget-object v0, p0, Lcom/hozon/widget/HudView;->mIvHudIcon:Landroid/widget/ImageView;

    sget v3, Lcom/hozon/R$drawable;->ic_hud_sound_mute:I

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_1

    .line 233
    :cond_4
    iget-object v0, p0, Lcom/hozon/widget/HudView;->mPbHudProgress:Lcom/hozon/widget/ProgressBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getMax()I

    move-result v0

    const v3, 0x3ecccccd    # 0.4f

    if-lez p1, :cond_5

    int-to-float v4, p1

    int-to-float v5, v0

    mul-float/2addr v5, v3

    cmpg-float v4, v4, v5

    if-gez v4, :cond_5

    .line 235
    iget-object v0, p0, Lcom/hozon/widget/HudView;->mIvHudIcon:Landroid/widget/ImageView;

    sget v3, Lcom/hozon/R$drawable;->ic_hud_sound_small:I

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_1

    :cond_5
    int-to-float v4, p1

    int-to-float v0, v0

    mul-float/2addr v3, v0

    cmpl-float v3, v4, v3

    const v5, 0x3f4ccccd    # 0.8f

    if-ltz v3, :cond_6

    mul-float v3, v0, v5

    cmpg-float v3, v4, v3

    if-gez v3, :cond_6

    .line 237
    iget-object v0, p0, Lcom/hozon/widget/HudView;->mIvHudIcon:Landroid/widget/ImageView;

    sget v3, Lcom/hozon/R$drawable;->ic_hud_sound_middle:I

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_1

    :cond_6
    mul-float/2addr v0, v5

    cmpl-float v0, v4, v0

    if-ltz v0, :cond_7

    .line 239
    iget-object v0, p0, Lcom/hozon/widget/HudView;->mIvHudIcon:Landroid/widget/ImageView;

    sget v3, Lcom/hozon/R$drawable;->ic_hud_sound_large:I

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 249
    :cond_7
    :goto_1
    iput p1, p0, Lcom/hozon/widget/HudView;->mProgress:I

    .line 250
    iget-object v0, p0, Lcom/hozon/widget/HudView;->mTvHudProgress:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/hozon/R$string;->percent:I

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v2, v1

    invoke-virtual {v3, v4, v2}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 251
    iget-object v0, p0, Lcom/hozon/widget/HudView;->mPbHudProgress:Lcom/hozon/widget/ProgressBar;

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    :cond_8
    return-void
.end method

.method public setTitle(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "res"
        }
    .end annotation

    .line 342
    iget-object v0, p0, Lcom/hozon/widget/HudView;->mTvTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 343
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    :cond_0
    return-void
.end method

.method public setTitle(Ljava/lang/CharSequence;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "text"
        }
    .end annotation

    .line 351
    iget-object v0, p0, Lcom/hozon/widget/HudView;->mTvTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 352
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public setVisibility(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "visibility"
        }
    .end annotation

    .line 190
    iget-object v0, p0, Lcom/hozon/widget/HudView;->mAnimator:Landroid/view/ViewPropertyAnimator;

    if-eqz v0, :cond_0

    .line 191
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    :cond_0
    const/4 v0, 0x0

    if-nez p1, :cond_1

    const/4 p1, 0x0

    .line 194
    invoke-static {p0, p1}, Lcom/hozon/widget/HudView;->access$001(Lcom/hozon/widget/HudView;I)V

    .line 195
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 196
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    sget-object v0, Lcom/hozon/utils/AnimationUtils;->FAST_OUT_SLOW_IN_INTERPOLATOR:Landroid/view/animation/Interpolator;

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0xc8

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Lcom/hozon/widget/HudView$1;

    invoke-direct {v0, p0}, Lcom/hozon/widget/HudView$1;-><init>(Lcom/hozon/widget/HudView;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/hozon/widget/HudView;->mAnimator:Landroid/view/ViewPropertyAnimator;

    goto :goto_0

    .line 203
    :cond_1
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    sget-object v0, Lcom/hozon/utils/AnimationUtils;->FAST_OUT_SLOW_IN_INTERPOLATOR:Landroid/view/animation/Interpolator;

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0x96

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Lcom/hozon/widget/HudView$2;

    invoke-direct {v0, p0}, Lcom/hozon/widget/HudView$2;-><init>(Lcom/hozon/widget/HudView;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/hozon/widget/HudView;->mAnimator:Landroid/view/ViewPropertyAnimator;

    .line 211
    :goto_0
    iget-object p1, p0, Lcom/hozon/widget/HudView;->mAnimator:Landroid/view/ViewPropertyAnimator;

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method public setWarning(Z)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "warning"
        }
    .end annotation

    .line 367
    iput-boolean p1, p0, Lcom/hozon/widget/HudView;->isWarning:Z

    .line 368
    sget v0, Lcom/hozon/R$id;->fl_hud_base:I

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 370
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    if-eqz p1, :cond_0

    .line 371
    sget p1, Lcom/hozon/R$drawable;->bg_hud_warning:I

    goto :goto_0

    :cond_0
    sget p1, Lcom/hozon/R$drawable;->bg_hud:I

    :goto_0
    invoke-virtual {v0, p1}, Landroid/view/View;->setBackgroundResource(I)V

    :cond_1
    return-void
.end method
