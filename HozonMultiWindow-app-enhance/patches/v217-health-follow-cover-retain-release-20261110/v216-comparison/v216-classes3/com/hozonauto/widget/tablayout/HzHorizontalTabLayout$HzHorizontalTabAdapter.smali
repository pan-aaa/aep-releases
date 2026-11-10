.class Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;
.super Lcom/hozonauto/widget/tablayout/HzTabAdapter;
.source "HzHorizontalTabLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "HzHorizontalTabAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter$HzImageAndTextHolder;,
        Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter$HzTextHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/hozonauto/widget/tablayout/HzTabAdapter<",
        "Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder<",
        "Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;",
        "Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabInfoImpl;",
        ">;",
        "Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;",
        "Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabInfoImpl;",
        ">;"
    }
.end annotation


# instance fields
.field private final mTabBuilder:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

.field private final mTabs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabInfoImpl;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;Ljava/util/List;)V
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
            "Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;",
            "Ljava/util/List<",
            "Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabInfoImpl;",
            ">;)V"
        }
    .end annotation

    .line 714
    invoke-direct {p0}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;-><init>()V

    .line 715
    iput-object p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    .line 716
    iput-object p2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;->mTabs:Ljava/util/List;

    return-void
.end method


# virtual methods
.method protected getItemCount()I
    .registers 2

    .line 767
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;->mTabs:Ljava/util/List;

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

    .line 762
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;->mTabs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabInfoImpl;

    iget p1, p1, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabInfoImpl;->type:I

    return p1
.end method

.method protected onBindViewHolder(Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;I)V
    .registers 4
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
            "Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;",
            "Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabInfoImpl;",
            ">;I)V"
        }
    .end annotation

    .line 745
    invoke-super {p0, p1, p2}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->onBindViewHolder(Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;I)V

    .line 746
    invoke-virtual {p0, p2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;->getItemViewType(I)I

    move-result p2

    if-eqz p2, :cond_2a

    const/4 v0, 0x1

    if-eq p2, v0, :cond_d

    goto :goto_37

    .line 752
    :cond_d
    check-cast p1, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter$HzImageAndTextHolder;

    .line 753
    iget-object p2, p1, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter$HzImageAndTextHolder;->tvTabText:Landroid/widget/TextView;

    iget-object v0, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->hzTabInfo:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;

    check-cast v0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabInfoImpl;

    iget-object v0, v0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabInfoImpl;->tab:Ljava/lang/String;

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 754
    iget-object p2, p1, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter$HzImageAndTextHolder;->ivTabText:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    iget-object p1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->hzTabInfo:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;

    check-cast p1, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabInfoImpl;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->getImage(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabInfoImpl;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_37

    .line 748
    :cond_2a
    check-cast p1, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter$HzTextHolder;

    .line 749
    iget-object p2, p1, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter$HzTextHolder;->tvTabText:Landroid/widget/TextView;

    iget-object p1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->hzTabInfo:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;

    check-cast p1, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabInfoImpl;

    iget-object p1, p1, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabInfoImpl;->tab:Ljava/lang/String;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_37
    return-void
.end method

.method protected onCreateViewHolder(II)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;
    .registers 8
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
            "Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;",
            "Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabInfoImpl;",
            ">;"
        }
    .end annotation

    .line 723
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;->mTabs:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabInfoImpl;

    const/4 v0, 0x0

    if-eqz p1, :cond_1d

    .line 730
    new-instance p1, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter$HzImageAndTextHolder;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    iget-object v1, v1, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    sget v2, Lcom/hozon/R$layout;->hz_tab_horizontal_item_image_and_text:I

    invoke-static {v1, v2, v0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-direct {p1, v0, v1, p2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter$HzImageAndTextHolder;-><init>(Landroid/view/View;Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabInfoImpl;)V

    goto :goto_2e

    .line 726
    :cond_1d
    new-instance p1, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter$HzTextHolder;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    iget-object v1, v1, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    sget v2, Lcom/hozon/R$layout;->hz_tab_horizontal_item_text:I

    invoke-static {v1, v2, v0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-direct {p1, v0, v1, p2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter$HzTextHolder;-><init>(Landroid/view/View;Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabInfoImpl;)V

    .line 734
    :goto_2e
    iget-object v0, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$700(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$1800(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v2

    iget-object v3, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-static {v3}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$700(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v3

    iget-object v4, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-static {v4}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$1800(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/view/View;->setPadding(IIII)V

    .line 735
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$1900(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v1

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-static {v2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->access$2000(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0x11

    .line 736
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 737
    iget-object v1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 738
    iget-object v0, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    iget-object p2, p2, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;->contentDescription:Ljava/lang/String;

    invoke-virtual {v0, p2}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 739
    iget-object p2, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p2, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method
