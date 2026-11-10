.class Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter$HzTextHolder;
.super Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;
.source "HzHorizontalTabLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "HzTextHolder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder<",
        "Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;",
        "Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabInfoImpl;",
        ">;"
    }
.end annotation


# instance fields
.field tvTabText:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabInfoImpl;)V
    .registers 5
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

    .line 777
    invoke-direct {p0, p1, p2, p3}, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;-><init>(Landroid/view/View;Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabParams;Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;)V

    .line 778
    sget v0, Lcom/hozon/R$id;->tvTabText:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter$HzTextHolder;->tvTabText:Landroid/widget/TextView;

    .line 780
    sget v0, Lcom/hozon/R$style;->HozonTheme_TextAppearance_Body_Medium_Regular:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextAppearance(I)V

    .line 784
    iget-boolean p1, p3, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;->isEnabled:Z

    if-eqz p1, :cond_20

    .line 785
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter$HzTextHolder;->tvTabText:Landroid/widget/TextView;

    invoke-virtual {p2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->getTextColor()Landroid/content/res/ColorStateList;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    goto :goto_29

    .line 787
    :cond_20
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter$HzTextHolder;->tvTabText:Landroid/widget/TextView;

    invoke-virtual {p2}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->getTextUnEnabledColor()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    :goto_29
    return-void
.end method


# virtual methods
.method onEnabledChange(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "enabled"
        }
    .end annotation

    return-void
.end method

.method onFontScaleChanged()V
    .registers 5

    .line 806
    sget v0, Lcom/hozon/R$dimen;->text_size_medium:I

    const/4 v1, 0x1

    new-array v1, v1, [Landroid/widget/TextView;

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter$HzTextHolder;->tvTabText:Landroid/widget/TextView;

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

    .line 793
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter$HzTextHolder;->tvTabText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSelected(Z)V

    return-void
.end method

.method themeChanged()V
    .registers 3

    .line 811
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzHorizontalTabAdapter$HzTextHolder;->tvTabText:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->hzTabParams:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabParams;

    check-cast v1, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;

    invoke-virtual {v1}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->getTextColor()Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    return-void
.end method
