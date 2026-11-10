.class Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzMessageHolder;
.super Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;
.source "HzFixedTabLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "HzMessageHolder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder<",
        "Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;",
        "Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;",
        ">;"
    }
.end annotation


# instance fields
.field tvTabMessage:Landroid/widget/TextView;

.field tvTabText:Landroid/widget/TextView;

.field vSpace:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/View;Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;)V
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

    .line 860
    invoke-direct {p0, p1, p2, p3}, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;-><init>(Landroid/view/View;Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabParams;Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabInfo;)V

    .line 861
    sget p3, Lcom/hozon/R$id;->tvTabText:I

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzMessageHolder;->tvTabText:Landroid/widget/TextView;

    .line 862
    sget p3, Lcom/hozon/R$id;->vSpace:I

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    iput-object p3, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzMessageHolder;->vSpace:Landroid/view/View;

    .line 863
    sget p3, Lcom/hozon/R$id;->tvTabMsg:I

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzMessageHolder;->tvTabMessage:Landroid/widget/TextView;

    .line 864
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzMessageHolder;->tvTabText:Landroid/widget/TextView;

    sget p3, Lcom/hozon/R$style;->HozonTheme_TextAppearance_Body_Medium_Regular:I

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setTextAppearance(I)V

    .line 865
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzMessageHolder;->tvTabText:Landroid/widget/TextView;

    invoke-virtual {p2}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->getTextColor()Landroid/content/res/ColorStateList;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 866
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzMessageHolder;->tvTabMessage:Landroid/widget/TextView;

    invoke-virtual {p2}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->getMsgDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 867
    iget-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzMessageHolder;->tvTabText:Landroid/widget/TextView;

    const p2, 0x7fffffff

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setMaxLines(I)V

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

    .line 878
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzMessageHolder;->tvTabText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 879
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzMessageHolder;->tvTabMessage:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setEnabled(Z)V

    return-void
.end method

.method onFontScaleChanged()V
    .registers 5

    .line 884
    sget v0, Lcom/hozon/R$dimen;->text_size_medium:I

    const/4 v1, 0x1

    new-array v1, v1, [Landroid/widget/TextView;

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzMessageHolder;->tvTabText:Landroid/widget/TextView;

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

    .line 872
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzMessageHolder;->tvTabText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSelected(Z)V

    .line 873
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzMessageHolder;->tvTabMessage:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSelected(Z)V

    return-void
.end method

.method themeChanged()V
    .registers 3

    .line 889
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzFixedTabAdapter$HzMessageHolder;->tvTabText:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzViewHolder;->hzTabParams:Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabParams;

    check-cast v1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;

    invoke-virtual {v1}, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->getTextColor()Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    return-void
.end method
