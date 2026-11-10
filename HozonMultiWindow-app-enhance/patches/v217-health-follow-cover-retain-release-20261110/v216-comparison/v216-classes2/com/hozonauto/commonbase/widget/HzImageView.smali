.class public Lcom/hozonauto/commonbase/widget/HzImageView;
.super Landroidx/appcompat/widget/AppCompatImageView;
.source "HzImageView.java"

# interfaces
.implements Lcom/hozonauto/commonbase/widget/HzViewHelper$HzViewListener;


# instance fields
.field private viewHelper:Lcom/hozonauto/commonbase/widget/HzViewHelper;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    .line 16
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/commonbase/widget/HzImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 20
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/commonbase/widget/HzImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 5
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 24
    invoke-direct {p0, p1, p2, p3}, Landroidx/appcompat/widget/AppCompatImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 25
    new-instance v0, Lcom/hozonauto/commonbase/widget/HzViewHelper;

    invoke-direct {v0, p1, p2, p3, p0}, Lcom/hozonauto/commonbase/widget/HzViewHelper;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;ILcom/hozonauto/commonbase/widget/HzViewHelper$HzViewListener;)V

    iput-object v0, p0, Lcom/hozonauto/commonbase/widget/HzImageView;->viewHelper:Lcom/hozonauto/commonbase/widget/HzViewHelper;

    return-void
.end method


# virtual methods
.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 3

    .line 44
    invoke-super {p0, p1}, Landroid/widget/ImageView;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 45
    iget-object v0, p0, Lcom/hozonauto/commonbase/widget/HzImageView;->viewHelper:Lcom/hozonauto/commonbase/widget/HzViewHelper;

    invoke-virtual {v0, p1}, Lcom/hozonauto/commonbase/widget/HzViewHelper;->applyConfig(Landroid/content/res/Configuration;)V

    return-void
.end method

.method public onFontScaleUpdate()V
    .registers 1

    return-void
.end method

.method public onSkinUpdate()V
    .registers 3

    .line 50
    iget-object v0, p0, Lcom/hozonauto/commonbase/widget/HzImageView;->viewHelper:Lcom/hozonauto/commonbase/widget/HzViewHelper;

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/widget/HzViewHelper;->getBackgroundResId()I

    move-result v0

    if-lez v0, :cond_19

    .line 51
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/commonbase/widget/HzImageView;->viewHelper:Lcom/hozonauto/commonbase/widget/HzViewHelper;

    invoke-virtual {v1}, Lcom/hozonauto/commonbase/widget/HzViewHelper;->getBackgroundResId()I

    move-result v1

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 53
    :cond_19
    iget-object v0, p0, Lcom/hozonauto/commonbase/widget/HzImageView;->viewHelper:Lcom/hozonauto/commonbase/widget/HzViewHelper;

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/widget/HzViewHelper;->getSrcId()I

    move-result v0

    if-lez v0, :cond_32

    .line 54
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/commonbase/widget/HzImageView;->viewHelper:Lcom/hozonauto/commonbase/widget/HzViewHelper;

    invoke-virtual {v1}, Lcom/hozonauto/commonbase/widget/HzViewHelper;->getSrcId()I

    move-result v1

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_32
    return-void
.end method

.method public setImageBitmap(Landroid/graphics/Bitmap;)V
    .registers 3

    .line 36
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    if-eqz p1, :cond_b

    .line 38
    iget-object p1, p0, Lcom/hozonauto/commonbase/widget/HzImageView;->viewHelper:Lcom/hozonauto/commonbase/widget/HzViewHelper;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/hozonauto/commonbase/widget/HzViewHelper;->setSrcId(I)V

    :cond_b
    return-void
.end method

.method public setImageResource(I)V
    .registers 3

    .line 30
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    .line 31
    iget-object v0, p0, Lcom/hozonauto/commonbase/widget/HzImageView;->viewHelper:Lcom/hozonauto/commonbase/widget/HzViewHelper;

    invoke-virtual {v0, p1}, Lcom/hozonauto/commonbase/widget/HzViewHelper;->setSrcId(I)V

    return-void
.end method
