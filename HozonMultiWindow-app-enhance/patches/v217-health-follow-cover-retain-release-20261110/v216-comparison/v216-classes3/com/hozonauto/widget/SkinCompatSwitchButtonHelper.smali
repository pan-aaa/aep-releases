.class public Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;
.super Ljava/lang/Object;
.source "SkinCompatSwitchButtonHelper.java"


# instance fields
.field private animSwitchOffBgDrawableId:I

.field private animSwitchOffThumbDrawableId:I

.field private animSwitchOnBgDrawableId:I

.field private animSwitchOnThumbDrawableId:I

.field private mBgDrawableResId:I

.field private mLoadingDrawableResId:I

.field private final mSwitchButton:Lcom/hozonauto/widget/SwitchButton;

.field private mThumbDrawableResId:I


# direct methods
.method public constructor <init>(Lcom/hozonauto/widget/SwitchButton;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;->mSwitchButton:Lcom/hozonauto/widget/SwitchButton;

    return-void
.end method


# virtual methods
.method public applySkin()V
    .registers 4

    .line 45
    iget-object v0, p0, Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;->mSwitchButton:Lcom/hozonauto/widget/SwitchButton;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;->mThumbDrawableResId:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 47
    iget-object v1, p0, Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;->mSwitchButton:Lcom/hozonauto/widget/SwitchButton;

    invoke-virtual {v1, v0}, Lcom/hozonauto/widget/SwitchButton;->setThumbDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 50
    :cond_13
    iget-object v0, p0, Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;->mSwitchButton:Lcom/hozonauto/widget/SwitchButton;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;->animSwitchOnThumbDrawableId:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 51
    iget-object v1, p0, Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;->mSwitchButton:Lcom/hozonauto/widget/SwitchButton;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;->animSwitchOffThumbDrawableId:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v0, :cond_34

    if-eqz v1, :cond_34

    .line 53
    iget-object v2, p0, Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;->mSwitchButton:Lcom/hozonauto/widget/SwitchButton;

    invoke-virtual {v2, v0, v1}, Lcom/hozonauto/widget/SwitchButton;->setAnimThumbDrawable(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 56
    :cond_34
    iget-object v0, p0, Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;->mSwitchButton:Lcom/hozonauto/widget/SwitchButton;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;->mBgDrawableResId:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_47

    .line 58
    iget-object v1, p0, Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;->mSwitchButton:Lcom/hozonauto/widget/SwitchButton;

    invoke-virtual {v1, v0}, Lcom/hozonauto/widget/SwitchButton;->setBgDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 61
    :cond_47
    iget-object v0, p0, Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;->mSwitchButton:Lcom/hozonauto/widget/SwitchButton;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;->animSwitchOnBgDrawableId:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 62
    iget-object v1, p0, Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;->mSwitchButton:Lcom/hozonauto/widget/SwitchButton;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;->animSwitchOffBgDrawableId:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v0, :cond_68

    if-eqz v1, :cond_68

    .line 64
    iget-object v2, p0, Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;->mSwitchButton:Lcom/hozonauto/widget/SwitchButton;

    invoke-virtual {v2, v0, v1}, Lcom/hozonauto/widget/SwitchButton;->setAnimBgDrawable(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 67
    :cond_68
    iget-object v0, p0, Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;->mSwitchButton:Lcom/hozonauto/widget/SwitchButton;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;->mLoadingDrawableResId:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_7b

    .line 69
    iget-object v1, p0, Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;->mSwitchButton:Lcom/hozonauto/widget/SwitchButton;

    invoke-virtual {v1, v0}, Lcom/hozonauto/widget/SwitchButton;->setLoadingDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 71
    :cond_7b
    iget-object v0, p0, Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;->mSwitchButton:Lcom/hozonauto/widget/SwitchButton;

    invoke-virtual {v0}, Lcom/hozonauto/widget/SwitchButton;->drawableStateChanged()V

    .line 72
    iget-object v0, p0, Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;->mSwitchButton:Lcom/hozonauto/widget/SwitchButton;

    invoke-virtual {v0}, Landroid/view/View;->postInvalidate()V

    return-void
.end method

.method public loadFromAttributes(Landroid/util/AttributeSet;I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "attrs",
            "defStyleAttr"
        }
    .end annotation

    .line 32
    sget p1, Lcom/hozon/R$drawable;->switch_button_thumb_selector:I

    iput p1, p0, Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;->mThumbDrawableResId:I

    .line 33
    sget p1, Lcom/hozon/R$drawable;->switch_button_thumb_on_normal_svg:I

    iput p1, p0, Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;->animSwitchOnThumbDrawableId:I

    .line 34
    sget p1, Lcom/hozon/R$drawable;->switch_button_thumb_off_normal_svg:I

    iput p1, p0, Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;->animSwitchOffThumbDrawableId:I

    .line 36
    sget p1, Lcom/hozon/R$drawable;->switch_button_bg_selector:I

    iput p1, p0, Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;->mBgDrawableResId:I

    .line 37
    sget p1, Lcom/hozon/R$drawable;->switch_button_bg_on_normal_svg:I

    iput p1, p0, Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;->animSwitchOnBgDrawableId:I

    .line 38
    sget p1, Lcom/hozon/R$drawable;->switch_button_bg_off_normal_svg:I

    iput p1, p0, Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;->animSwitchOffBgDrawableId:I

    .line 40
    sget p1, Lcom/hozon/R$drawable;->switch_button_loading_icon:I

    iput p1, p0, Lcom/hozonauto/widget/SkinCompatSwitchButtonHelper;->mLoadingDrawableResId:I

    return-void
.end method
