.class Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;
.super Lcom/hozonauto/widget/tablayout/HzTabAdapter;
.source "HzVerticalTabLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "HzVerticalTabAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter$HzImageAndTextHolder;,
        Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter$HzTextHolder;,
        Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter$HzTitleImageAndTextHolder;,
        Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter$HzTitleTextHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/hozonauto/widget/tablayout/HzTabAdapter<",
        "Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder<",
        "Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;",
        "Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;",
        ">;",
        "Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;",
        "Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;",
        ">;"
    }
.end annotation


# instance fields
.field private final mTabBuilder:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

.field private final mTabs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "tabBuilder",
            "tabs"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;",
            "Ljava/util/List<",
            "Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;",
            ">;)V"
        }
    .end annotation

    .line 746
    invoke-direct {p0}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;-><init>()V

    .line 747
    iput-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    .line 748
    iput-object p2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;->mTabs:Ljava/util/List;

    return-void
.end method


# virtual methods
.method protected getItemCount()I
    .registers 2

    .line 822
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;->mTabs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method protected getItemViewType(I)I
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "position"
        }
    .end annotation

    .line 817
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;->mTabs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;

    iget p1, p1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;->type:I

    return p1
.end method

.method public getShowCount()I
    .registers 5

    .line 827
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;->mTabs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_7
    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;

    .line 828
    iget v2, v2, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;->visibility:I

    const/16 v3, 0x8

    if-eq v2, v3, :cond_7

    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_1c
    return v1
.end method

.method protected onBindViewHolder(Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;I)V
    .registers 6
    .param p1    # Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "holder",
            "position"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder<",
            "Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;",
            "Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;",
            ">;I)V"
        }
    .end annotation

    .line 783
    invoke-super {p0, p1, p2}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->onBindViewHolder(Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;I)V

    .line 784
    invoke-virtual {p0, p2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;->getItemViewType(I)I

    move-result p2

    const/4 v0, 0x2

    if-eqz p2, :cond_87

    const/4 v1, 0x1

    if-eq p2, v1, :cond_5a

    if-eq p2, v0, :cond_3c

    .line 806
    check-cast p1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter$HzImageAndTextHolder;

    .line 807
    iget-object p2, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    iget-object v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->hzTabInfo:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;

    check-cast v1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;

    iget v1, v1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;->visibility:I

    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 808
    iget-object p2, p1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter$HzImageAndTextHolder;->tvTabText:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->hzTabInfo:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;

    check-cast v1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;

    iget-object v1, v1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;->tab:Ljava/lang/String;

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 809
    iget-object p2, p1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter$HzImageAndTextHolder;->ivTabText:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    iget-object v2, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->hzTabInfo:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;

    check-cast v2, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;

    invoke-virtual {v1, v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->getImage(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 810
    iget-object p1, p1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter$HzImageAndTextHolder;->tvTabText:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMaxLines(I)V

    goto :goto_a4

    .line 799
    :cond_3c
    check-cast p1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter$HzTextHolder;

    .line 800
    iget-object p2, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    iget-object v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->hzTabInfo:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;

    check-cast v1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;

    iget v1, v1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;->visibility:I

    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 801
    iget-object p2, p1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter$HzTextHolder;->tvTabText:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->hzTabInfo:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;

    check-cast v1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;

    iget-object v1, v1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;->tab:Ljava/lang/String;

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 802
    iget-object p1, p1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter$HzTextHolder;->tvTabText:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMaxLines(I)V

    goto :goto_a4

    .line 792
    :cond_5a
    check-cast p1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter$HzTitleImageAndTextHolder;

    .line 793
    iget-object p2, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    iget-object v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->hzTabInfo:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;

    check-cast v1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;

    iget v1, v1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;->visibility:I

    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 794
    iget-object p2, p1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter$HzTitleImageAndTextHolder;->tvTabText:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->hzTabInfo:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;

    check-cast v1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;

    iget-object v1, v1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;->tab:Ljava/lang/String;

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 795
    iget-object p2, p1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter$HzTitleImageAndTextHolder;->ivTabText:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    iget-object v2, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->hzTabInfo:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;

    check-cast v2, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;

    invoke-virtual {v1, v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->getImage(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 796
    iget-object p1, p1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter$HzTitleImageAndTextHolder;->tvTabText:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMaxLines(I)V

    goto :goto_a4

    .line 786
    :cond_87
    check-cast p1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter$HzTitleTextHolder;

    .line 787
    iget-object p2, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    iget-object v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->hzTabInfo:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;

    check-cast v1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;

    iget v1, v1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;->visibility:I

    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 788
    iget-object p2, p1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter$HzTitleTextHolder;->tvTabText:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->hzTabInfo:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;

    check-cast v1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;

    iget-object v1, v1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;->tab:Ljava/lang/String;

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 789
    iget-object p1, p1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter$HzTitleTextHolder;->tvTabText:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMaxLines(I)V

    :goto_a4
    return-void
.end method

.method protected onCreateViewHolder(II)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "viewType",
            "position"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder<",
            "Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;",
            "Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;",
            ">;"
        }
    .end annotation

    .line 755
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;->mTabs:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;

    const/4 v0, 0x0

    if-eqz p1, :cond_47

    const/4 v1, 0x1

    if-eq p1, v1, :cond_35

    const/4 v1, 0x2

    if-eq p1, v1, :cond_23

    .line 768
    new-instance p1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter$HzImageAndTextHolder;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    iget-object v1, v1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    sget v2, Lcom/hozon/R$layout;->hz_tab_vertical_item_image_and_text:I

    invoke-static {v1, v2, v0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-direct {p1, v0, v1, p2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter$HzImageAndTextHolder;-><init>(Landroid/view/View;Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;)V

    goto :goto_58

    .line 764
    :cond_23
    new-instance p1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter$HzTextHolder;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    iget-object v1, v1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    sget v2, Lcom/hozon/R$layout;->hz_tab_vertical_item_text:I

    invoke-static {v1, v2, v0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-direct {p1, v0, v1, p2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter$HzTextHolder;-><init>(Landroid/view/View;Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;)V

    goto :goto_58

    .line 761
    :cond_35
    new-instance p1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter$HzTitleImageAndTextHolder;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    iget-object v1, v1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    sget v2, Lcom/hozon/R$layout;->hz_tab_vertical_item_title_image_and_text:I

    invoke-static {v1, v2, v0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-direct {p1, v0, v1, p2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter$HzTitleImageAndTextHolder;-><init>(Landroid/view/View;Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;)V

    goto :goto_58

    .line 758
    :cond_47
    new-instance p1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter$HzTitleTextHolder;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    iget-object v1, v1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    sget v2, Lcom/hozon/R$layout;->hz_tab_vertical_item_title_text:I

    invoke-static {v1, v2, v0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-direct {p1, v0, v1, p2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter$HzTitleTextHolder;-><init>(Landroid/view/View;Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;)V

    .line 772
    :goto_58
    iget-object p2, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$1900(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v0

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$2000(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$2100(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$2000(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v2

    iget-object v3, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-static {v3}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$2100(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v3

    invoke-virtual {p2, v0, v1, v2, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 773
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x1

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzVerticalTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->access$600(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I

    move-result v1

    invoke-direct {p2, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v0, 0x11

    .line 774
    iput v0, p2, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/high16 v0, 0x3f800000    # 1.0f

    .line 775
    iput v0, p2, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 776
    iget-object v0, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 777
    iget-object p2, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p2, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method
