.class public Lcom/hozonauto/widget/tips/SystemWarnTipsLayout;
.super Landroid/widget/LinearLayout;
.source "SystemWarnTipsLayout.java"


# instance fields
.field private isFirst:Z

.field private isNightMode:Z

.field private tipIcon:Lcom/hozonauto/widget/tips/SystemWarnTipsIcon;

.field private tipMessage:Lcom/hozonauto/widget/tips/SystemWarnTipsText;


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

    .line 26
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/widget/tips/SystemWarnTipsLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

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

    .line 30
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/widget/tips/SystemWarnTipsLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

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

    .line 34
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x1

    .line 20
    iput-boolean p2, p0, Lcom/hozonauto/widget/tips/SystemWarnTipsLayout;->isFirst:Z

    .line 35
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p1, p1, 0x30

    const/16 p3, 0x20

    if-ne p1, p3, :cond_17

    goto :goto_18

    :cond_17
    const/4 p2, 0x0

    :goto_18
    iput-boolean p2, p0, Lcom/hozonauto/widget/tips/SystemWarnTipsLayout;->isNightMode:Z

    return-void
.end method


# virtual methods
.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newConfig"
        }
    .end annotation

    .line 53
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 54
    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p1, p1, 0x30

    const/4 v0, 0x0

    const/16 v1, 0x20

    if-ne p1, v1, :cond_e

    const/4 p1, 0x1

    goto :goto_f

    :cond_e
    move p1, v0

    .line 55
    :goto_f
    iget-boolean v1, p0, Lcom/hozonauto/widget/tips/SystemWarnTipsLayout;->isNightMode:Z

    if-ne v1, p1, :cond_17

    iget-boolean v1, p0, Lcom/hozonauto/widget/tips/SystemWarnTipsLayout;->isFirst:Z

    if-eqz v1, :cond_58

    .line 56
    :cond_17
    iput-boolean v0, p0, Lcom/hozonauto/widget/tips/SystemWarnTipsLayout;->isFirst:Z

    .line 57
    iput-boolean p1, p0, Lcom/hozonauto/widget/tips/SystemWarnTipsLayout;->isNightMode:Z

    .line 58
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/hozon/R$drawable;->neutral_color_background_surface_primary:I

    invoke-static {p1, v0}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 59
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/hozon/R$dimen;->px_20:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    int-to-float p1, p1

    .line 60
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-static {v0, p1, p1, p1, p1}, Lcom/hozonauto/widget/utils/RadiusUtil;->setDrawableRadius(Landroid/graphics/drawable/Drawable;FFFF)V

    .line 61
    iget-object p1, p0, Lcom/hozonauto/widget/tips/SystemWarnTipsLayout;->tipMessage:Lcom/hozonauto/widget/tips/SystemWarnTipsText;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/hozon/R$color;->neutral_color_text_primary:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 63
    iget-object p1, p0, Lcom/hozonauto/widget/tips/SystemWarnTipsLayout;->tipIcon:Lcom/hozonauto/widget/tips/SystemWarnTipsIcon;

    iget-boolean v0, p0, Lcom/hozonauto/widget/tips/SystemWarnTipsLayout;->isNightMode:Z

    invoke-virtual {p1, v0}, Lcom/hozonauto/widget/tips/SystemWarnTipsIcon;->updateTheme(Z)V

    :cond_58
    return-void
.end method

.method protected onFinishInflate()V
    .registers 2

    .line 40
    invoke-super {p0}, Landroid/widget/LinearLayout;->onFinishInflate()V

    .line 41
    sget v0, Lcom/hozon/R$id;->tips_icon:I

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/widget/tips/SystemWarnTipsIcon;

    iput-object v0, p0, Lcom/hozonauto/widget/tips/SystemWarnTipsLayout;->tipIcon:Lcom/hozonauto/widget/tips/SystemWarnTipsIcon;

    .line 42
    sget v0, Lcom/hozon/R$id;->tips_message:I

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/widget/tips/SystemWarnTipsText;

    iput-object v0, p0, Lcom/hozonauto/widget/tips/SystemWarnTipsLayout;->tipMessage:Lcom/hozonauto/widget/tips/SystemWarnTipsText;

    .line 43
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/hozonauto/widget/tips/SystemWarnTipsLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method
