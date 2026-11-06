.class public Lcom/hozonauto/widget/list/BaseListItemView;
.super Landroid/widget/LinearLayout;
.source "BaseListItemView.java"


# static fields
.field protected static final TAG:Ljava/lang/String; = "BaseListItemView"


# instance fields
.field private final configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

.field protected mAssitText:Ljava/lang/String;

.field protected mCharConvertSize:I

.field protected mEndIconResId:I

.field protected mEndText:Ljava/lang/String;

.field protected mIvEndIcon:Landroid/widget/ImageView;

.field protected mMaxCharSize:I

.field protected mTitle:Ljava/lang/String;

.field protected mTvAssist:Landroid/widget/TextView;

.field protected mTvEnd:Landroid/widget/TextView;

.field protected mTvTitle:Landroid/widget/TextView;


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

    .line 45
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/list/BaseListItemView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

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

    .line 49
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/widget/list/BaseListItemView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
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

    .line 53
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, -0x1

    .line 37
    iput p1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mMaxCharSize:I

    const/4 p1, 0x1

    .line 38
    iput p1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mCharConvertSize:I

    .line 54
    new-instance p1, Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;-><init>(Landroid/content/res/Configuration;)V

    iput-object p1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    return-void
.end method

.method private getStringLength(Ljava/lang/String;)I
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "string"
        }
    .end annotation

    .line 241
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    move v0, v1

    .line 246
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 248
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0xff

    if-le v2, v3, :cond_1

    iget v2, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mCharConvertSize:I

    add-int/2addr v0, v2

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method


# virtual methods
.method protected formatAssitText(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "text"
        }
    .end annotation

    .line 228
    iget v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mMaxCharSize:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    invoke-direct {p0, p1}, Lcom/hozonauto/widget/list/BaseListItemView;->getStringLength(Ljava/lang/String;)I

    move-result v0

    iget v1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mMaxCharSize:I

    if-le v0, v1, :cond_1

    .line 229
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    .line 230
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 231
    :goto_0
    invoke-direct {p0, v2}, Lcom/hozonauto/widget/list/BaseListItemView;->getStringLength(Ljava/lang/String;)I

    move-result v3

    iget v4, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mMaxCharSize:I

    if-le v3, v4, :cond_0

    if-lez v0, :cond_0

    add-int/lit8 v0, v0, -0x1

    .line 233
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 235
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "..."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_1
    return-object p1
.end method

.method public getAssitText()Ljava/lang/String;
    .locals 1

    .line 221
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvAssist:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 222
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v0, ""

    return-object v0
.end method

.method public getEndText()Ljava/lang/String;
    .locals 1

    .line 209
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvEnd:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 210
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v0, ""

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 197
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 198
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v0, ""

    return-object v0
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .line 96
    invoke-super {p0}, Landroid/widget/LinearLayout;->onAttachedToWindow()V

    .line 97
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/list/BaseListItemView;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newConfig"
        }
    .end annotation

    .line 102
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 103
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

    const-string v1, "BaseListItemView"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isThemeChanged(Landroid/content/res/Configuration;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 105
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 106
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->neutral_color_text_primary:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 109
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isScaleChanged(Landroid/content/res/Configuration;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 110
    sget p1, Lcom/hozon/R$dimen;->body_medium:I

    const/4 v0, 0x1

    new-array v0, v0, [Landroid/widget/TextView;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvTitle:Landroid/widget/TextView;

    aput-object v2, v0, v1

    invoke-static {p1, v0}, Lcom/hozonauto/widget/utils/FontUtils;->setTextSizeByFontScale(I[Landroid/widget/TextView;)V

    :cond_1
    return-void
.end method

.method public setAssitTextStyle(I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "style"
        }
    .end annotation

    .line 118
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvAssist:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    .line 120
    sget p1, Lcom/hozon/R$style;->ListAssitTextSpecialStyle:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextAppearance(I)V

    .line 122
    :try_start_0
    iget-object p1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvAssist:Landroid/widget/TextView;

    const-string v0, "/system/fonts/fzlth_gb18030l2_r.ttf"

    invoke-static {v0}, Landroid/graphics/Typeface;->createFromFile(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 124
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    .line 127
    :cond_0
    sget p1, Lcom/hozon/R$style;->ListAssitTextDefaultStyle:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextAppearance(I)V

    .line 129
    :goto_0
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1c

    if-lt p1, v0, :cond_1

    .line 130
    iget-object p1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvAssist:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->px_10:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLineHeight(I)V

    :cond_1
    return-void
.end method

.method public setAssitTextVisible(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "visible"
        }
    .end annotation

    .line 61
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvAssist:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 63
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 65
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public setEndText(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "endText"
        }
    .end annotation

    .line 157
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvEnd:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 160
    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 161
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvEnd:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 162
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvEnd:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 164
    :cond_1
    iget-object p1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvEnd:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public setEndTextStyle(I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "style"
        }
    .end annotation

    .line 172
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvEnd:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    const/4 v1, 0x2

    const-string v2, "/system/fonts/fzlth_gb18030l2_r.ttf"

    if-ne p1, v1, :cond_0

    .line 175
    :try_start_0
    sget p1, Lcom/hozon/R$style;->ListEndTextHightLightStyle:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextAppearance(I)V

    .line 176
    iget-object p1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvEnd:Landroid/widget/TextView;

    invoke-static {v2}, Landroid/graphics/Typeface;->createFromFile(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_1

    :catch_0
    move-exception p1

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    if-ne p1, v1, :cond_1

    .line 178
    sget p1, Lcom/hozon/R$style;->ListEndTextLowLightStyle:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextAppearance(I)V

    .line 179
    iget-object p1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvEnd:Landroid/widget/TextView;

    invoke-static {v2}, Landroid/graphics/Typeface;->createFromFile(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_1

    .line 181
    :cond_1
    sget p1, Lcom/hozon/R$style;->ListEndTextDefaultStyle:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextAppearance(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 184
    :goto_0
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 187
    :goto_1
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1c

    if-lt p1, v0, :cond_2

    .line 188
    iget-object p1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvEnd:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->px_12:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLineHeight(I)V

    :cond_2
    return-void
.end method

.method public setEndTextVisible(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "visible"
        }
    .end annotation

    .line 74
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvEnd:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 76
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 78
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public setMaxCharSize(II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "maxCharSize",
            "charConvertSize"
        }
    .end annotation

    .line 143
    iput p1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mMaxCharSize:I

    .line 144
    iput p2, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mCharConvertSize:I

    .line 145
    iget-object p1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvAssist:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mAssitText:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 146
    iget-object p1, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvAssist:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mAssitText:Ljava/lang/String;

    invoke-virtual {p0, p2}, Lcom/hozonauto/widget/list/BaseListItemView;->formatAssitText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "title"
        }
    .end annotation

    .line 89
    iget-object v0, p0, Lcom/hozonauto/widget/list/BaseListItemView;->mTvTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 90
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
