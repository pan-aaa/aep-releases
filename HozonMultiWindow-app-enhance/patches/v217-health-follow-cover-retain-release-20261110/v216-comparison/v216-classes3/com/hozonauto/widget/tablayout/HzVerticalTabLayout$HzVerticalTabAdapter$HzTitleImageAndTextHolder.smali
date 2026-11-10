.class Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter$HzTitleImageAndTextHolder;
.super Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;
.source "HzVerticalTabLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "HzTitleImageAndTextHolder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder<",
        "Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;",
        "Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;",
        ">;"
    }
.end annotation


# instance fields
.field ivTabText:Landroid/widget/ImageView;

.field tvTabText:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;)V
    .registers 4
    .param p1    # Landroid/view/View;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "itemView",
            "builder",
            "info"
        }
    .end annotation

    .line 878
    invoke-direct {p0, p1, p2, p3}, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;-><init>(Landroid/view/View;Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabParams;Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;)V

    .line 879
    sget p3, Lcom/hozon/R$id;->ivTabImage:I

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ImageView;

    iput-object p3, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter$HzTitleImageAndTextHolder;->ivTabText:Landroid/widget/ImageView;

    .line 880
    sget p3, Lcom/hozon/R$id;->tvTabText:I

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter$HzTitleImageAndTextHolder;->tvTabText:Landroid/widget/TextView;

    .line 881
    sget p3, Lcom/hozon/R$style;->HozonTheme_TextAppearance_Body_Medium_Regular:I

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setTextAppearance(I)V

    .line 882
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter$HzTitleImageAndTextHolder;->tvTabText:Landroid/widget/TextView;

    invoke-virtual {p2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->getTitleTextColor()Landroid/content/res/ColorStateList;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    return-void
.end method


# virtual methods
.method onEnabledChange(Z)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enabled"
        }
    .end annotation

    .line 893
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter$HzTitleImageAndTextHolder;->ivTabText:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setEnabled(Z)V

    .line 894
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter$HzTitleImageAndTextHolder;->tvTabText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setEnabled(Z)V

    return-void
.end method

.method onFontScaleChanged()V
    .registers 5

    .line 899
    sget v0, Lcom/hozon/R$dimen;->body_medium:I

    const/4 v1, 0x1

    new-array v1, v1, [Landroid/widget/TextView;

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter$HzTitleImageAndTextHolder;->tvTabText:Landroid/widget/TextView;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {v0, v1}, Lcom/hozonauto/widget/utils/FontUtils;->setTextSizeByFontScale(I[Landroid/widget/TextView;)V

    return-void
.end method

.method onSelectedChange(Z)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "selected"
        }
    .end annotation

    .line 887
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter$HzTitleImageAndTextHolder;->ivTabText:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setSelected(Z)V

    .line 888
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter$HzTitleImageAndTextHolder;->tvTabText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSelected(Z)V

    return-void
.end method

.method themeChanged()V
    .registers 4

    .line 904
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter$HzTitleImageAndTextHolder;->tvTabText:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->hzTabParams:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabParams;

    check-cast v1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-virtual {v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->getTitleTextColor()Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 905
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter$HzTitleImageAndTextHolder;->ivTabText:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->hzTabParams:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabParams;

    check-cast v1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->hzTabInfo:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;

    check-cast v2, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;

    invoke-virtual {v1, v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->getImage(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
