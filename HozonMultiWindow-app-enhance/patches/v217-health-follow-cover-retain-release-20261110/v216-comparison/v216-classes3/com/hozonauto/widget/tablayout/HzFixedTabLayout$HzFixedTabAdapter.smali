.class Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;
.super Lcom/hozonauto/widget/tablayout/HzTabAdapter;
.source "HzFixedTabLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "HzFixedTabAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzMessageHolder;,
        Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzImageAndTextHolder;,
        Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzImageHolder;,
        Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzTextHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/hozonauto/widget/tablayout/HzTabAdapter<",
        "Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder<",
        "Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;",
        "Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;",
        ">;",
        "Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;",
        "Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;",
        ">;"
    }
.end annotation


# instance fields
.field private final mTabBuilder:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

.field private final mTabs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;Ljava/util/List;)V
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
            "Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;",
            "Ljava/util/List<",
            "Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;",
            ">;)V"
        }
    .end annotation

    .line 654
    invoke-direct {p0}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;-><init>()V

    .line 655
    iput-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    .line 656
    iput-object p2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;->mTabs:Ljava/util/List;

    return-void
.end method


# virtual methods
.method protected getItemCount()I
    .registers 2

    .line 727
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;->mTabs:Ljava/util/List;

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

    .line 722
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;->mTabs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;

    iget p1, p1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;->type:I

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
            "Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;",
            "Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;",
            ">;I)V"
        }
    .end annotation

    .line 690
    invoke-super {p0, p1, p2}, Lcom/hozonauto/widget/tablayout/HzTabAdapter;->onBindViewHolder(Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;I)V

    .line 691
    invoke-virtual {p0, p2}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;->getItemViewType(I)I

    move-result p2

    if-eqz p2, :cond_80

    const/4 v0, 0x1

    if-eq p2, v0, :cond_6e

    const/4 v0, 0x2

    if-eq p2, v0, :cond_51

    const/4 v0, 0x3

    if-eq p2, v0, :cond_14

    goto/16 :goto_8d

    .line 706
    :cond_14
    check-cast p1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzMessageHolder;

    .line 707
    iget-object p2, p1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzMessageHolder;->tvTabText:Landroid/widget/TextView;

    iget-object v0, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->hzTabInfo:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;

    check-cast v0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;

    iget-object v0, v0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;->tab:Ljava/lang/String;

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 708
    iget-object p2, p1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzMessageHolder;->tvTabMessage:Landroid/widget/TextView;

    iget-object v0, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->hzTabInfo:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;

    check-cast v0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;

    iget-object v0, v0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;->msg:Ljava/lang/String;

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 709
    iget-object p2, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->hzTabInfo:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;

    check-cast p2, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;

    iget-object p2, p2, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;->msg:Ljava/lang/String;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_45

    .line 710
    iget-object p2, p1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzMessageHolder;->vSpace:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 711
    iget-object p1, p1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzMessageHolder;->tvTabMessage:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_8d

    .line 713
    :cond_45
    iget-object p2, p1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzMessageHolder;->vSpace:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 714
    iget-object p1, p1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzMessageHolder;->tvTabMessage:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_8d

    .line 701
    :cond_51
    check-cast p1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzImageAndTextHolder;

    .line 702
    iget-object p2, p1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzImageAndTextHolder;->tvTabText:Landroid/widget/TextView;

    iget-object v0, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->hzTabInfo:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;

    check-cast v0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;

    iget-object v0, v0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;->tab:Ljava/lang/String;

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 703
    iget-object p2, p1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzImageAndTextHolder;->ivTabText:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    iget-object p1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->hzTabInfo:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;

    check-cast p1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->getImage(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_8d

    .line 697
    :cond_6e
    check-cast p1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzImageHolder;

    .line 698
    iget-object p2, p1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzImageHolder;->ivTabText:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    iget-object p1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->hzTabInfo:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;

    check-cast p1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;

    invoke-virtual {v0, p1}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->getImage(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_8d

    .line 693
    :cond_80
    check-cast p1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzTextHolder;

    .line 694
    iget-object p2, p1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzTextHolder;->tvTabText:Landroid/widget/TextView;

    iget-object p1, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->hzTabInfo:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;

    check-cast p1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;

    iget-object p1, p1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;->tab:Ljava/lang/String;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_8d
    return-void
.end method

.method protected onCreateViewHolder(II)Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;
    .registers 6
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
            "Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;",
            "Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;",
            ">;"
        }
    .end annotation

    .line 663
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;->mTabs:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;

    const/4 v0, 0x0

    if-eqz p1, :cond_47

    const/4 v1, 0x1

    if-eq p1, v1, :cond_35

    const/4 v1, 0x2

    if-eq p1, v1, :cond_23

    .line 676
    new-instance p1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzMessageHolder;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    iget-object v1, v1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    sget v2, Lcom/hozon/R$layout;->hz_tab_fixed_item_message:I

    invoke-static {v1, v2, v0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-direct {p1, v0, v1, p2}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzMessageHolder;-><init>(Landroid/view/View;Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;)V

    goto :goto_58

    .line 672
    :cond_23
    new-instance p1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzImageAndTextHolder;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    iget-object v1, v1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    sget v2, Lcom/hozon/R$layout;->hz_tab_fixed_item_image_and_text:I

    invoke-static {v1, v2, v0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-direct {p1, v0, v1, p2}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzImageAndTextHolder;-><init>(Landroid/view/View;Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;)V

    goto :goto_58

    .line 669
    :cond_35
    new-instance p1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzImageHolder;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    iget-object v1, v1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    sget v2, Lcom/hozon/R$layout;->hz_tab_fixed_item_image:I

    invoke-static {v1, v2, v0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-direct {p1, v0, v1, p2}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzImageHolder;-><init>(Landroid/view/View;Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;)V

    goto :goto_58

    .line 666
    :cond_47
    new-instance p1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzTextHolder;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    iget-object v1, v1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    sget v2, Lcom/hozon/R$layout;->hz_tab_fixed_item_text:I

    invoke-static {v1, v2, v0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-direct {p1, v0, v1, p2}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzTextHolder;-><init>(Landroid/view/View;Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;)V

    .line 679
    :goto_58
    iget-object p2, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {v0}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$1500(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result v0

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;->mTabBuilder:Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-static {v1}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->access$1500(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p2, v0, v2, v1, v2}, Landroid/view/View;->setPadding(IIII)V

    .line 680
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x2

    invoke-direct {p2, v2, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v0, 0x11

    .line 681
    iput v0, p2, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/high16 v0, 0x3f800000    # 1.0f

    .line 682
    iput v0, p2, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 683
    iget-object v0, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 684
    iget-object p2, p1, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p2, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method
