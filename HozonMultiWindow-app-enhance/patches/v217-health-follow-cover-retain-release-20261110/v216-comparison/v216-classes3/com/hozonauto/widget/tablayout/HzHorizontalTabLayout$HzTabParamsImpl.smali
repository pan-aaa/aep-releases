.class public Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;
.super Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabParams;
.source "HzHorizontalTabLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "HzTabParamsImpl"
.end annotation


# instance fields
.field private background:I
    .annotation build Landroidx/annotation/ColorRes;
    .end annotation
.end field

.field public context:Landroid/content/Context;

.field private itemCornerRadius:I

.field private itemHeight:I

.field private itemPaddingHorizontal:I

.field private itemPaddingVertical:I

.field private itemWidth:I

.field private layoutHeight:I

.field private layoutMarginHorizontal:I

.field private layoutMarginVertical:I

.field private layoutPaddingHorizontal:I

.field private layoutPaddingVertical:I

.field private maxTabCount:I

.field private textSelected:I
    .annotation build Landroidx/annotation/ColorRes;
    .end annotation
.end field

.field private textUnEnabled:I
    .annotation build Landroidx/annotation/ColorRes;
    .end annotation
.end field

.field private textUnSelected:I
    .annotation build Landroidx/annotation/ColorRes;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 869
    invoke-direct {p0}, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabParams;-><init>()V

    const/4 v0, 0x5

    .line 876
    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->maxTabCount:I

    const/high16 v0, 0x42f00000    # 120.0f

    .line 880
    invoke-static {v0}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(F)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->layoutHeight:I

    const/4 v0, 0x0

    .line 884
    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->layoutMarginHorizontal:I

    .line 888
    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->layoutMarginVertical:I

    .line 892
    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->layoutPaddingHorizontal:I

    .line 896
    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->layoutPaddingVertical:I

    const/high16 v1, 0x41c00000    # 24.0f

    .line 900
    invoke-static {v1}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(F)I

    move-result v1

    iput v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->itemPaddingHorizontal:I

    const/high16 v1, 0x41880000    # 17.0f

    .line 904
    invoke-static {v1}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(F)I

    move-result v1

    iput v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->itemPaddingVertical:I

    const/high16 v1, 0x41900000    # 18.0f

    .line 908
    invoke-static {v1}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(F)I

    .line 912
    invoke-static {v1}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(F)I

    move-result v1

    iput v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->itemCornerRadius:I

    const/4 v1, -0x2

    .line 916
    iput v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->itemHeight:I

    .line 920
    iput v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->itemWidth:I

    const/high16 v1, 0x41a00000    # 20.0f

    .line 924
    invoke-static {v1}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(F)I

    .line 928
    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->textSelected:I

    .line 933
    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->textUnSelected:I

    .line 939
    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->textUnEnabled:I

    .line 945
    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->background:I

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I
    .registers 1

    .line 867
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->layoutMarginHorizontal:I

    return p0
.end method

.method static synthetic access$100(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I
    .registers 1

    .line 867
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->layoutMarginVertical:I

    return p0
.end method

.method static synthetic access$1800(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I
    .registers 1

    .line 867
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->itemPaddingVertical:I

    return p0
.end method

.method static synthetic access$1900(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I
    .registers 1

    .line 867
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->itemWidth:I

    return p0
.end method

.method static synthetic access$200(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I
    .registers 1

    .line 867
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->layoutPaddingHorizontal:I

    return p0
.end method

.method static synthetic access$2000(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I
    .registers 1

    .line 867
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->itemHeight:I

    return p0
.end method

.method static synthetic access$300(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I
    .registers 1

    .line 867
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->layoutPaddingVertical:I

    return p0
.end method

.method static synthetic access$400(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I
    .registers 1

    .line 867
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->background:I

    return p0
.end method

.method static synthetic access$500(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I
    .registers 1

    .line 867
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->layoutHeight:I

    return p0
.end method

.method static synthetic access$600(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I
    .registers 1

    .line 867
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->maxTabCount:I

    return p0
.end method

.method static synthetic access$700(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;)I
    .registers 1

    .line 867
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->itemPaddingHorizontal:I

    return p0
.end method


# virtual methods
.method public build(Landroid/content/Context;)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 1035
    iput-object p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    return-object p0
.end method

.method public getBaseIndicatorDrawable()Landroid/graphics/drawable/Drawable;
    .registers 3

    .line 1090
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    sget v1, Lcom/hozon/R$drawable;->neutral_color_background_surface_tab:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/4 v1, 0x0

    .line 1091
    invoke-static {v0, v1, v1, v1, v1}, Lcom/hozonauto/widget/utils/RadiusUtil;->setDrawableRadius(Landroid/graphics/drawable/Drawable;FFFF)V

    return-object v0
.end method

.method public getDividerDrawable()Landroid/graphics/drawable/Drawable;
    .registers 4

    .line 1106
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x0

    .line 1107
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 1108
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    sget v2, Lcom/hozon/R$color;->neutral_color_splitline_primary:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1109
    iget v1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->itemCornerRadius:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method public getImage(Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabInfoImpl;)Landroid/graphics/drawable/Drawable;
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "info"
        }
    .end annotation

    .line 1083
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const/4 v1, 0x1

    new-array v1, v1, [I

    const v2, 0x10100a1

    const/4 v3, 0x0

    aput v2, v1, v3

    .line 1084
    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    iget v4, p1, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabInfoImpl;->selectedIcon:I

    invoke-static {v2, v4}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    new-array v1, v3, [I

    .line 1085
    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    iget p1, p1, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabInfoImpl;->unSelectedIcon:I

    invoke-static {v2, p1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method public getIndicatorDrawable()Landroid/graphics/drawable/Drawable;
    .registers 3

    .line 1041
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    sget v1, Lcom/hozon/R$drawable;->brand_color_brand_default:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/4 v1, 0x0

    .line 1042
    invoke-static {v0, v1, v1, v1, v1}, Lcom/hozonauto/widget/utils/RadiusUtil;->setDrawableRadius(Landroid/graphics/drawable/Drawable;FFFF)V

    return-object v0
.end method

.method public getItemPaddingHorizontal()I
    .registers 2

    .line 1114
    iget v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->itemPaddingHorizontal:I

    return v0
.end method

.method public getTextColor()Landroid/content/res/ColorStateList;
    .registers 7

    const/4 v0, 0x2

    new-array v1, v0, [I

    .line 1075
    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    iget v3, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->textSelected:I

    invoke-static {v2, v3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    const/4 v3, 0x0

    aput v2, v1, v3

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    iget v4, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->textUnSelected:I

    invoke-static {v2, v4}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    const/4 v4, 0x1

    aput v2, v1, v4

    new-array v0, v0, [[I

    new-array v2, v4, [I

    const v5, 0x10100a1

    aput v5, v2, v3

    aput-object v2, v0, v3

    new-array v2, v3, [I

    aput-object v2, v0, v4

    .line 1079
    new-instance v2, Landroid/content/res/ColorStateList;

    invoke-direct {v2, v0, v1}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    return-object v2
.end method

.method public getTextUnEnabledColor()I
    .registers 2

    .line 1070
    iget v0, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->textUnEnabled:I

    return v0
.end method

.method public getVerticalIndicatorDrawable()Landroid/graphics/drawable/Drawable;
    .registers 2

    .line 1102
    invoke-virtual {p0}, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->getIndicatorDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method public setBackground(I)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;
    .registers 2
    .param p1    # I
        .annotation build Landroidx/annotation/ColorRes;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "background"
        }
    .end annotation

    .line 1030
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->background:I

    return-object p0
.end method

.method public setItemCornerRadius(I)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "itemCornerRadius"
        }
    .end annotation

    .line 995
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->itemCornerRadius:I

    return-object p0
.end method

.method public setItemHeight(I)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "itemHeight"
        }
    .end annotation

    .line 1000
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->itemHeight:I

    return-object p0
.end method

.method public setItemPaddingHorizontal(I)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "itemPaddingHorizontal"
        }
    .end annotation

    .line 980
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->itemPaddingHorizontal:I

    return-object p0
.end method

.method public setItemPaddingVertical(I)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "itemPaddingVertical"
        }
    .end annotation

    .line 985
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->itemPaddingVertical:I

    return-object p0
.end method

.method public setItemWidth(I)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "itemWidth"
        }
    .end annotation

    .line 1005
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->itemWidth:I

    return-object p0
.end method

.method public setLayoutCornerRadius(I)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "layoutCornerRadius"
        }
    .end annotation

    return-object p0
.end method

.method public setLayoutHeight(I)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "layoutHeight"
        }
    .end annotation

    .line 955
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->layoutHeight:I

    return-object p0
.end method

.method public setLayoutMarginHorizontal(I)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "layoutMarginHorizontal"
        }
    .end annotation

    .line 960
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->layoutMarginHorizontal:I

    return-object p0
.end method

.method public setLayoutMarginVertical(I)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "layoutMarginVertical"
        }
    .end annotation

    .line 965
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->layoutMarginVertical:I

    return-object p0
.end method

.method public setLayoutPaddingHorizontal(I)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "layoutPaddingHorizontal"
        }
    .end annotation

    .line 970
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->layoutPaddingHorizontal:I

    return-object p0
.end method

.method public setLayoutPaddingVertical(I)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "layoutPaddingVertical"
        }
    .end annotation

    .line 975
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->layoutPaddingVertical:I

    return-object p0
.end method

.method public setMaxTabCount(I)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "maxTabCount"
        }
    .end annotation

    .line 950
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->maxTabCount:I

    return-object p0
.end method

.method public setTextSelected(I)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;
    .registers 2
    .param p1    # I
        .annotation build Landroidx/annotation/ColorRes;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "textSelected"
        }
    .end annotation

    .line 1015
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->textSelected:I

    return-object p0
.end method

.method public setTextUnEnabled(I)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;
    .registers 2
    .param p1    # I
        .annotation build Landroidx/annotation/ColorRes;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "textUnEnabled"
        }
    .end annotation

    .line 1025
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->textUnEnabled:I

    return-object p0
.end method

.method public setTextUnSelected(I)Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;
    .registers 2
    .param p1    # I
        .annotation build Landroidx/annotation/ColorRes;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "textUnSelected"
        }
    .end annotation

    .line 1020
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzHorizontalTabLayout$HzTabParamsImpl;->textUnSelected:I

    return-object p0
.end method
