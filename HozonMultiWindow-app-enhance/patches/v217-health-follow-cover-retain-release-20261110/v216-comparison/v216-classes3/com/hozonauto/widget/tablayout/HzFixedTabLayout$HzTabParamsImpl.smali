.class public Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;
.super Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabParams;
.source "HzFixedTabLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/widget/tablayout/HzFixedTabLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "HzTabParamsImpl"
.end annotation


# instance fields
.field private backgroundRes:I
    .annotation build Landroidx/annotation/AnyRes;
    .end annotation
.end field

.field public context:Landroid/content/Context;

.field private defaultLayoutHeight:I

.field private itemMaxSpace:I

.field private itemMinSpace:I

.field private itemPaddingHorizontal:I

.field private layoutHeight:I

.field private layoutMarginHorizontal:I

.field private layoutMarginVertical:I

.field private layoutPaddingHorizontal:I

.field private layoutPaddingVertical:I

.field private maxTabCount:I

.field public tabMode:I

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
    .registers 4

    .line 1043
    invoke-direct {p0}, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabParams;-><init>()V

    const/4 v0, 0x0

    .line 1048
    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->tabMode:I

    const/4 v1, 0x5

    .line 1052
    iput v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->maxTabCount:I

    const/high16 v1, 0x42a80000    # 84.0f

    .line 1056
    invoke-static {v1}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(F)I

    move-result v2

    iput v2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->defaultLayoutHeight:I

    .line 1057
    invoke-static {v1}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(F)I

    move-result v1

    iput v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->layoutHeight:I

    .line 1073
    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->layoutMarginHorizontal:I

    .line 1077
    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->layoutMarginVertical:I

    .line 1081
    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->layoutPaddingHorizontal:I

    .line 1085
    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->layoutPaddingVertical:I

    const/high16 v1, 0x41c00000    # 24.0f

    .line 1089
    invoke-static {v1}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(F)I

    move-result v2

    iput v2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->itemPaddingHorizontal:I

    const/high16 v2, 0x41000000    # 8.0f

    .line 1097
    invoke-static {v2}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(F)I

    move-result v2

    iput v2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->itemMinSpace:I

    .line 1101
    invoke-static {v1}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(F)I

    move-result v1

    iput v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->itemMaxSpace:I

    const/high16 v1, 0x41900000    # 18.0f

    .line 1105
    invoke-static {v1}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(F)I

    .line 1109
    invoke-static {v1}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(F)I

    .line 1113
    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->textSelected:I

    .line 1118
    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->textUnSelected:I

    .line 1123
    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->textUnEnabled:I

    .line 1128
    sget v0, Lcom/hozon/R$drawable;->neutral_color_background_surface_secondary:I

    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->backgroundRes:I

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I
    .registers 1

    .line 1041
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->layoutMarginHorizontal:I

    return p0
.end method

.method static synthetic access$100(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I
    .registers 1

    .line 1041
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->layoutMarginVertical:I

    return p0
.end method

.method static synthetic access$1500(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I
    .registers 1

    .line 1041
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->itemPaddingHorizontal:I

    return p0
.end method

.method static synthetic access$1600(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I
    .registers 1

    .line 1041
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->itemMinSpace:I

    return p0
.end method

.method static synthetic access$1700(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I
    .registers 1

    .line 1041
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->itemMaxSpace:I

    return p0
.end method

.method static synthetic access$200(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I
    .registers 1

    .line 1041
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->layoutPaddingHorizontal:I

    return p0
.end method

.method static synthetic access$300(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I
    .registers 1

    .line 1041
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->layoutPaddingVertical:I

    return p0
.end method

.method static synthetic access$400(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I
    .registers 1

    .line 1041
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->defaultLayoutHeight:I

    return p0
.end method

.method static synthetic access$500(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I
    .registers 1

    .line 1041
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->layoutHeight:I

    return p0
.end method

.method static synthetic access$502(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;I)I
    .registers 2

    .line 1041
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->layoutHeight:I

    return p1
.end method

.method static synthetic access$800(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;)I
    .registers 1

    .line 1041
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->maxTabCount:I

    return p0
.end method


# virtual methods
.method public build(Landroid/content/Context;)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 1234
    iput-object p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    return-object p0
.end method

.method public getImage(Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;)Landroid/graphics/drawable/Drawable;
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "info"
        }
    .end annotation

    .line 1267
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const/4 v1, 0x1

    new-array v1, v1, [I

    const v2, 0x10100a1

    const/4 v3, 0x0

    aput v2, v1, v3

    .line 1268
    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    iget v4, p1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;->selectedIcon:I

    invoke-static {v2, v4}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    new-array v1, v3, [I

    .line 1269
    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    iget p1, p1, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabInfoImpl;->unSelectedIcon:I

    invoke-static {v2, p1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method public getIndicatorDrawable()Landroid/graphics/drawable/Drawable;
    .registers 6
    .annotation build Landroidx/annotation/RequiresApi;
        api = 0x1d
    .end annotation

    .line 1240
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const/4 v1, 0x1

    new-array v1, v1, [I

    const v2, -0x101009e

    const/4 v3, 0x0

    aput v2, v1, v3

    .line 1241
    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    sget v4, Lcom/hozon/R$drawable;->brand_color_brand_disable:I

    invoke-static {v2, v4}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    new-array v1, v3, [I

    .line 1242
    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    sget v4, Lcom/hozon/R$drawable;->brand_color_brand_default:I

    invoke-static {v2, v4}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 1243
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->tabMode:I

    if-nez v2, :cond_33

    sget v2, Lcom/hozon/R$dimen;->px_3:I

    goto :goto_35

    :cond_33
    sget v2, Lcom/hozon/R$dimen;->px_2:I

    :goto_35
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    int-to-float v1, v1

    .line 1244
    :goto_3a
    invoke-virtual {v0}, Landroid/graphics/drawable/StateListDrawable;->getStateCount()I

    move-result v2

    if-ge v3, v2, :cond_4e

    .line 1245
    invoke-virtual {v0, v3}, Landroid/graphics/drawable/StateListDrawable;->getStateDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-static {v2, v1, v1, v1, v1}, Lcom/hozonauto/widget/utils/RadiusUtil;->setDrawableRadius(Landroid/graphics/drawable/Drawable;FFFF)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_3a

    :cond_4e
    return-object v0
.end method

.method public getLayoutDrawable()Landroid/graphics/drawable/Drawable;
    .registers 4

    .line 1251
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    iget v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->backgroundRes:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 1252
    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->tabMode:I

    if-nez v2, :cond_19

    sget v2, Lcom/hozon/R$dimen;->px_4:I

    goto :goto_1b

    :cond_19
    sget v2, Lcom/hozon/R$dimen;->px_2:I

    :goto_1b
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    int-to-float v1, v1

    .line 1253
    invoke-static {v0, v1, v1, v1, v1}, Lcom/hozonauto/widget/utils/RadiusUtil;->setDrawableRadius(Landroid/graphics/drawable/Drawable;FFFF)V

    return-object v0
.end method

.method public getMsgDrawable()Landroid/graphics/drawable/Drawable;
    .registers 3

    .line 1274
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x0

    .line 1275
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 1276
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setGradientType(I)V

    const/4 v1, 0x2

    new-array v1, v1, [I

    .line 1277
    fill-array-data v1, :array_1c

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColors([I)V

    const/high16 v1, 0x42c80000    # 100.0f

    .line 1278
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0

    nop

    :array_1c
    .array-data 4
        -0x9b96
        -0x14cdc8
    .end array-data
.end method

.method public getTextColor()Landroid/content/res/ColorStateList;
    .registers 8

    const/4 v0, 0x3

    new-array v1, v0, [I

    .line 1258
    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    iget v3, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->textSelected:I

    invoke-static {v2, v3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    const/4 v3, 0x0

    aput v2, v1, v3

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    iget v4, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->textUnEnabled:I

    invoke-static {v2, v4}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    const/4 v4, 0x1

    aput v2, v1, v4

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    iget v5, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->textUnSelected:I

    invoke-static {v2, v5}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    const/4 v5, 0x2

    aput v2, v1, v5

    new-array v0, v0, [[I

    new-array v2, v5, [I

    .line 1260
    fill-array-data v2, :array_40

    aput-object v2, v0, v3

    new-array v2, v4, [I

    const v6, -0x101009e

    aput v6, v2, v3

    aput-object v2, v0, v4

    new-array v2, v3, [I

    aput-object v2, v0, v5

    .line 1263
    new-instance v2, Landroid/content/res/ColorStateList;

    invoke-direct {v2, v0, v1}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    return-object v2

    :array_40
    .array-data 4
        0x10100a1
        0x101009e
    .end array-data
.end method

.method public setBackgroundRes(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;
    .registers 2
    .param p1    # I
        .annotation build Landroidx/annotation/AnyRes;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "backgroundRes"
        }
    .end annotation

    .line 1229
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->backgroundRes:I

    return-object p0
.end method

.method public setItemCornerRadius(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "itemCornerRadius"
        }
    .end annotation

    return-object p0
.end method

.method public setItemMaxSpace(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "itemMaxSpace"
        }
    .end annotation

    .line 1199
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->itemMaxSpace:I

    return-object p0
.end method

.method public setItemMinSpace(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "itemMinSpace"
        }
    .end annotation

    .line 1194
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->itemMinSpace:I

    return-object p0
.end method

.method public setItemPaddingHorizontal(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "itemPaddingHorizontal"
        }
    .end annotation

    .line 1184
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->itemPaddingHorizontal:I

    return-object p0
.end method

.method public setItemPaddingVertical(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "itemPaddingVertical"
        }
    .end annotation

    return-object p0
.end method

.method public setLayoutCornerRadius(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;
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

.method public setLayoutHeight(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "layoutHeight"
        }
    .end annotation

    .line 1142
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->defaultLayoutHeight:I

    .line 1143
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->layoutHeight:I

    return-object p0
.end method

.method public setLayoutMarginHorizontal(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "layoutMarginHorizontal"
        }
    .end annotation

    .line 1164
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->layoutMarginHorizontal:I

    return-object p0
.end method

.method public setLayoutMarginVertical(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "layoutMarginVertical"
        }
    .end annotation

    .line 1169
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->layoutMarginVertical:I

    return-object p0
.end method

.method public setLayoutPaddingHorizontal(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "layoutPaddingHorizontal"
        }
    .end annotation

    .line 1174
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->layoutPaddingHorizontal:I

    return-object p0
.end method

.method public setLayoutPaddingVertical(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "layoutPaddingVertical"
        }
    .end annotation

    .line 1179
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->layoutPaddingVertical:I

    return-object p0
.end method

.method public setMaxTabCount(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "maxTabCount"
        }
    .end annotation

    .line 1137
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->maxTabCount:I

    return-object p0
.end method

.method public setTabMode(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mode"
        }
    .end annotation

    .line 1132
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->tabMode:I

    return-object p0
.end method

.method public setTextSelected(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;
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

    .line 1214
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->textSelected:I

    return-object p0
.end method

.method public setTextUnEnabled(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;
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

    .line 1224
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->textUnEnabled:I

    return-object p0
.end method

.method public setTextUnSelected(I)Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;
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

    .line 1219
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzFixedTabLayout$HzTabParamsImpl;->textUnSelected:I

    return-object p0
.end method
