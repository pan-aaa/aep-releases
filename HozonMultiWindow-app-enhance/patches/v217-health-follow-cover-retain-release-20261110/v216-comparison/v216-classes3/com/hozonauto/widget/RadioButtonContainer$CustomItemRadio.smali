.class Lcom/hozonauto/widget/RadioButtonContainer$CustomItemRadio;
.super Landroid/widget/FrameLayout;
.source "RadioButtonContainer.java"

# interfaces
.implements Landroid/widget/Checkable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/widget/RadioButtonContainer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CustomItemRadio"
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field private bgImg:Landroid/widget/ImageView;

.field private configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

.field private itemImg:Landroid/widget/ImageView;

.field private itemValue:Landroid/widget/TextView;


# direct methods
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

    .line 457
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/widget/RadioButtonContainer$CustomItemRadio;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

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

    .line 461
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 462
    new-instance p1, Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;-><init>(Landroid/content/res/Configuration;)V

    iput-object p1, p0, Lcom/hozonauto/widget/RadioButtonContainer$CustomItemRadio;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    .line 463
    invoke-direct {p0}, Lcom/hozonauto/widget/RadioButtonContainer$CustomItemRadio;->onCreateView()V

    return-void
.end method

.method private onCreateView()V
    .registers 4

    .line 467
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/hozon/R$layout;->custom_button_item_layout:I

    const/4 v2, 0x1

    invoke-virtual {v0, v1, p0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 468
    sget v0, Lcom/hozon/R$id;->bg_img:I

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/hozonauto/widget/RadioButtonContainer$CustomItemRadio;->bgImg:Landroid/widget/ImageView;

    .line 469
    sget v0, Lcom/hozon/R$id;->item_img:I

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/hozonauto/widget/RadioButtonContainer$CustomItemRadio;->itemImg:Landroid/widget/ImageView;

    .line 470
    sget v0, Lcom/hozon/R$id;->item_value:I

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/hozonauto/widget/RadioButtonContainer$CustomItemRadio;->itemValue:Landroid/widget/TextView;

    .line 471
    iget-object v0, p0, Lcom/hozonauto/widget/RadioButtonContainer$CustomItemRadio;->itemImg:Landroid/widget/ImageView;

    const-string v1, "unselect"

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 472
    iget-object v0, p0, Lcom/hozonauto/widget/RadioButtonContainer$CustomItemRadio;->bgImg:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 473
    iget-object v0, p0, Lcom/hozonauto/widget/RadioButtonContainer$CustomItemRadio;->bgImg:Landroid/widget/ImageView;

    sget v1, Lcom/hozon/R$drawable;->radiobutton_vc_ring_unselect:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 474
    iget-object v0, p0, Lcom/hozonauto/widget/RadioButtonContainer$CustomItemRadio;->itemImg:Landroid/widget/ImageView;

    sget v1, Lcom/hozon/R$drawable;->radiobutton_vc_circle_unselect:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 475
    iget-object v0, p0, Lcom/hozonauto/widget/RadioButtonContainer$CustomItemRadio;->itemImg:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 476
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$dimen;->px_6:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    float-to-int v1, v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 477
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/hozon/R$dimen;->px_3:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    float-to-int v1, v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    return-void
.end method


# virtual methods
.method public isChecked()Z
    .registers 3

    .line 512
    iget-object v0, p0, Lcom/hozonauto/widget/RadioButtonContainer$CustomItemRadio;->itemImg:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "select"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newConfig"
        }
    .end annotation

    .line 482
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 483
    iget-object v0, p0, Lcom/hozonauto/widget/RadioButtonContainer$CustomItemRadio;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isThemeChanged(Landroid/content/res/Configuration;)Z

    move-result v0

    if-eqz v0, :cond_42

    .line 484
    iget-object v0, p0, Lcom/hozonauto/widget/RadioButtonContainer$CustomItemRadio;->itemImg:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "select"

    invoke-static {v1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    .line 485
    iget-object v1, p0, Lcom/hozonauto/widget/RadioButtonContainer$CustomItemRadio;->bgImg:Landroid/widget/ImageView;

    if-eqz v0, :cond_22

    sget v2, Lcom/hozon/R$drawable;->radiobutton_vc_ring:I

    goto :goto_24

    :cond_22
    sget v2, Lcom/hozon/R$drawable;->radiobutton_vc_ring_unselect:I

    :goto_24
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 486
    iget-object v1, p0, Lcom/hozonauto/widget/RadioButtonContainer$CustomItemRadio;->itemImg:Landroid/widget/ImageView;

    if-eqz v0, :cond_2e

    sget v0, Lcom/hozon/R$drawable;->radiobutton_vc_circle:I

    goto :goto_30

    :cond_2e
    sget v0, Lcom/hozon/R$drawable;->radiobutton_vc_circle_unselect:I

    :goto_30
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 487
    iget-object v0, p0, Lcom/hozonauto/widget/RadioButtonContainer$CustomItemRadio;->itemValue:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/hozon/R$color;->neutral_color_text_primary:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 489
    :cond_42
    iget-object v0, p0, Lcom/hozonauto/widget/RadioButtonContainer$CustomItemRadio;->configChangedUtils:Lcom/hozonauto/widget/utils/ConfigChangedUtils;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/utils/ConfigChangedUtils;->isScaleChanged(Landroid/content/res/Configuration;)Z

    move-result p1

    if-eqz p1, :cond_57

    .line 490
    sget p1, Lcom/hozon/R$dimen;->body_small:I

    const/4 v0, 0x1

    new-array v0, v0, [Landroid/widget/TextView;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/hozonauto/widget/RadioButtonContainer$CustomItemRadio;->itemValue:Landroid/widget/TextView;

    aput-object v2, v0, v1

    invoke-static {p1, v0}, Lcom/hozonauto/widget/utils/FontUtils;->setTextSizeByFontScale(I[Landroid/widget/TextView;)V

    :cond_57
    return-void
.end method

.method public setChecked(Z)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "checked"
        }
    .end annotation

    .line 504
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setChecked-->checked: itemView:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " itemImg:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/widget/RadioButtonContainer$CustomItemRadio;->itemImg:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " checked:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CustomItemRadio"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 505
    iget-object v0, p0, Lcom/hozonauto/widget/RadioButtonContainer$CustomItemRadio;->itemImg:Landroid/widget/ImageView;

    if-eqz p1, :cond_2f

    const-string v1, "select"

    goto :goto_31

    :cond_2f
    const-string v1, "unselect"

    :goto_31
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 506
    iget-object v0, p0, Lcom/hozonauto/widget/RadioButtonContainer$CustomItemRadio;->bgImg:Landroid/widget/ImageView;

    if-eqz p1, :cond_3b

    sget v1, Lcom/hozon/R$drawable;->radiobutton_vc_ring:I

    goto :goto_3d

    :cond_3b
    sget v1, Lcom/hozon/R$drawable;->radiobutton_vc_ring_unselect:I

    :goto_3d
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 507
    iget-object v0, p0, Lcom/hozonauto/widget/RadioButtonContainer$CustomItemRadio;->itemImg:Landroid/widget/ImageView;

    if-eqz p1, :cond_47

    sget p1, Lcom/hozon/R$drawable;->radiobutton_vc_circle:I

    goto :goto_49

    :cond_47
    sget p1, Lcom/hozon/R$drawable;->radiobutton_vc_circle_unselect:I

    :goto_49
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method public toggle()V
    .registers 1

    return-void
.end method
