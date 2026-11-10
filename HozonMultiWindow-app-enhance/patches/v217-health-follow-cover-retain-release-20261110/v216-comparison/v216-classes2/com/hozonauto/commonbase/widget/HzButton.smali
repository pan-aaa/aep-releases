.class public Lcom/hozonauto/commonbase/widget/HzButton;
.super Landroidx/appcompat/widget/AppCompatButton;
.source "HzButton.java"

# interfaces
.implements Lcom/hozonauto/commonbase/widget/HzViewHelper$HzViewListener;


# instance fields
.field private viewHelper:Lcom/hozonauto/commonbase/widget/HzViewHelper;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 17
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/commonbase/widget/HzButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 21
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/commonbase/widget/HzButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 5
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 25
    invoke-direct {p0, p1, p2, p3}, Landroidx/appcompat/widget/AppCompatButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 26
    new-instance v0, Lcom/hozonauto/commonbase/widget/HzViewHelper;

    invoke-direct {v0, p1, p2, p3, p0}, Lcom/hozonauto/commonbase/widget/HzViewHelper;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;ILcom/hozonauto/commonbase/widget/HzViewHelper$HzViewListener;)V

    iput-object v0, p0, Lcom/hozonauto/commonbase/widget/HzButton;->viewHelper:Lcom/hozonauto/commonbase/widget/HzViewHelper;

    return-void
.end method


# virtual methods
.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 3

    .line 46
    invoke-super {p0, p1}, Landroid/widget/Button;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 47
    iget-object v0, p0, Lcom/hozonauto/commonbase/widget/HzButton;->viewHelper:Lcom/hozonauto/commonbase/widget/HzViewHelper;

    invoke-virtual {v0, p1}, Lcom/hozonauto/commonbase/widget/HzViewHelper;->applyConfig(Landroid/content/res/Configuration;)V

    return-void
.end method

.method public onFontScaleUpdate()V
    .registers 1

    return-void
.end method

.method public onSkinUpdate()V
    .registers 5

    .line 52
    iget-object v0, p0, Lcom/hozonauto/commonbase/widget/HzButton;->viewHelper:Lcom/hozonauto/commonbase/widget/HzViewHelper;

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/widget/HzViewHelper;->getBackgroundResId()I

    move-result v0

    if-lez v0, :cond_19

    .line 53
    invoke-virtual {p0}, Landroid/widget/Button;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/commonbase/widget/HzButton;->viewHelper:Lcom/hozonauto/commonbase/widget/HzViewHelper;

    invoke-virtual {v1}, Lcom/hozonauto/commonbase/widget/HzViewHelper;->getBackgroundResId()I

    move-result v1

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 56
    :cond_19
    iget-object v0, p0, Lcom/hozonauto/commonbase/widget/HzButton;->viewHelper:Lcom/hozonauto/commonbase/widget/HzViewHelper;

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/widget/HzViewHelper;->getDrawableStartResId()I

    move-result v0

    if-lez v0, :cond_41

    .line 57
    invoke-virtual {p0}, Landroid/widget/Button;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/commonbase/widget/HzButton;->viewHelper:Lcom/hozonauto/commonbase/widget/HzViewHelper;

    invoke-virtual {v1}, Lcom/hozonauto/commonbase/widget/HzViewHelper;->getDrawableStartResId()I

    move-result v1

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_41

    .line 59
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    const/4 v1, 0x0

    .line 60
    invoke-virtual {p0, v0, v1, v1, v1}, Landroid/widget/Button;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 64
    :cond_41
    iget-object v0, p0, Lcom/hozonauto/commonbase/widget/HzButton;->viewHelper:Lcom/hozonauto/commonbase/widget/HzViewHelper;

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/widget/HzViewHelper;->getTextColorId()I

    move-result v0

    if-lez v0, :cond_5a

    .line 65
    invoke-virtual {p0}, Landroid/widget/Button;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/commonbase/widget/HzButton;->viewHelper:Lcom/hozonauto/commonbase/widget/HzViewHelper;

    invoke-virtual {v1}, Lcom/hozonauto/commonbase/widget/HzViewHelper;->getTextColorId()I

    move-result v1

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/widget/Button;->setTextColor(I)V

    :cond_5a
    return-void
.end method

.method public setBackgroundResource(I)V
    .registers 3

    .line 31
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatButton;->setBackgroundResource(I)V

    .line 32
    iget-object v0, p0, Lcom/hozonauto/commonbase/widget/HzButton;->viewHelper:Lcom/hozonauto/commonbase/widget/HzViewHelper;

    invoke-virtual {v0, p1}, Lcom/hozonauto/commonbase/widget/HzViewHelper;->setBackgroundResId(I)V

    return-void
.end method

.method public setLeftDrawable(I)V
    .registers 6

    .line 36
    invoke-virtual {p0}, Landroid/widget/Button;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_1a

    .line 38
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    const/4 v1, 0x0

    .line 39
    invoke-virtual {p0, v0, v1, v1, v1}, Landroid/widget/Button;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 41
    :cond_1a
    iget-object v0, p0, Lcom/hozonauto/commonbase/widget/HzButton;->viewHelper:Lcom/hozonauto/commonbase/widget/HzViewHelper;

    invoke-virtual {v0, p1}, Lcom/hozonauto/commonbase/widget/HzViewHelper;->setDrawableStartResId(I)V

    return-void
.end method
