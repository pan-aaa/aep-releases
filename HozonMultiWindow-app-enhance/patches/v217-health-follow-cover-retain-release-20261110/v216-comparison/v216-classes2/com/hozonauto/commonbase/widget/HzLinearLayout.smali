.class public Lcom/hozonauto/commonbase/widget/HzLinearLayout;
.super Landroid/widget/LinearLayout;
.source "HzLinearLayout.java"

# interfaces
.implements Lcom/hozonauto/commonbase/widget/HzViewHelper$HzViewListener;


# instance fields
.field private final viewHelper:Lcom/hozonauto/commonbase/widget/HzViewHelper;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    .line 14
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/commonbase/widget/HzLinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x0

    .line 18
    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/commonbase/widget/HzLinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 5

    .line 22
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 23
    new-instance v0, Lcom/hozonauto/commonbase/widget/HzViewHelper;

    invoke-direct {v0, p1, p2, p3, p0}, Lcom/hozonauto/commonbase/widget/HzViewHelper;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;ILcom/hozonauto/commonbase/widget/HzViewHelper$HzViewListener;)V

    iput-object v0, p0, Lcom/hozonauto/commonbase/widget/HzLinearLayout;->viewHelper:Lcom/hozonauto/commonbase/widget/HzViewHelper;

    return-void
.end method


# virtual methods
.method protected bridge synthetic generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 10
    invoke-super {p0}, Landroid/widget/LinearLayout;->generateDefaultLayoutParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 10
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    .line 10
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic getOverlay()Landroid/view/ViewOverlay;
    .registers 2

    .line 10
    invoke-super {p0}, Landroid/widget/LinearLayout;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    return-object v0
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 3

    .line 34
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 35
    iget-object v0, p0, Lcom/hozonauto/commonbase/widget/HzLinearLayout;->viewHelper:Lcom/hozonauto/commonbase/widget/HzViewHelper;

    invoke-virtual {v0, p1}, Lcom/hozonauto/commonbase/widget/HzViewHelper;->applyConfig(Landroid/content/res/Configuration;)V

    return-void
.end method

.method public onFontScaleUpdate()V
    .registers 1

    return-void
.end method

.method public onSkinUpdate()V
    .registers 3

    .line 40
    iget-object v0, p0, Lcom/hozonauto/commonbase/widget/HzLinearLayout;->viewHelper:Lcom/hozonauto/commonbase/widget/HzViewHelper;

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/widget/HzViewHelper;->getBackgroundResId()I

    move-result v0

    if-lez v0, :cond_19

    .line 41
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/commonbase/widget/HzLinearLayout;->viewHelper:Lcom/hozonauto/commonbase/widget/HzViewHelper;

    invoke-virtual {v1}, Lcom/hozonauto/commonbase/widget/HzViewHelper;->getBackgroundResId()I

    move-result v1

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_19
    return-void
.end method

.method public setBackgroundResource(I)V
    .registers 3

    .line 28
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 29
    iget-object v0, p0, Lcom/hozonauto/commonbase/widget/HzLinearLayout;->viewHelper:Lcom/hozonauto/commonbase/widget/HzViewHelper;

    invoke-virtual {v0, p1}, Lcom/hozonauto/commonbase/widget/HzViewHelper;->setBackgroundResId(I)V

    return-void
.end method
