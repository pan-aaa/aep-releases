.class public Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;
.super Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabParams;
.source "HzVerticalTabLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout;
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

.field private indicatorSpace:I

.field private itemHeight:I

.field private itemPaddingHorizontal:I

.field private itemPaddingVertical:I

.field private layoutMarginHorizontal:I

.field private layoutMarginVertical:I

.field private layoutPaddingHorizontal:I

.field private layoutPaddingVertical:I

.field private layoutWidth:I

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

.field private titleText:I
    .annotation build Landroidx/annotation/ColorRes;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 1149
    invoke-direct {p0}, Lcom/hozonauto/widget/tablayout/HzTabAdapter$HzTabParams;-><init>()V

    const/4 v0, 0x5

    .line 1156
    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->maxTabCount:I

    const/high16 v0, 0x43ae0000    # 348.0f

    .line 1160
    invoke-static {v0}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(F)I

    move-result v0

    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->layoutWidth:I

    const/4 v0, 0x0

    .line 1164
    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->layoutMarginHorizontal:I

    .line 1168
    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->layoutMarginVertical:I

    .line 1172
    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->layoutPaddingHorizontal:I

    .line 1176
    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->layoutPaddingVertical:I

    const/high16 v1, 0x41c00000    # 24.0f

    .line 1180
    invoke-static {v1}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(F)I

    move-result v1

    iput v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->itemPaddingHorizontal:I

    const/high16 v1, 0x41880000    # 17.0f

    .line 1184
    invoke-static {v1}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(F)I

    move-result v1

    iput v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->itemPaddingVertical:I

    const/high16 v1, 0x41900000    # 18.0f

    .line 1188
    invoke-static {v1}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(F)I

    .line 1192
    invoke-static {v1}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(F)I

    const/4 v1, -0x2

    .line 1196
    iput v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->itemHeight:I

    const/high16 v1, 0x41a00000    # 20.0f

    .line 1200
    invoke-static {v1}, Lcom/hozonauto/widget/utils/LibUtils;->dpToPx(F)I

    move-result v1

    iput v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->indicatorSpace:I

    .line 1204
    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->textSelected:I

    .line 1209
    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->textUnSelected:I

    .line 1214
    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->textUnEnabled:I

    .line 1219
    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->background:I

    .line 1224
    iput v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->titleText:I

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I
    .registers 1

    .line 1147
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->layoutMarginHorizontal:I

    return p0
.end method

.method static synthetic access$100(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I
    .registers 1

    .line 1147
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->layoutMarginVertical:I

    return p0
.end method

.method static synthetic access$1900(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I
    .registers 1

    .line 1147
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->indicatorSpace:I

    return p0
.end method

.method static synthetic access$200(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I
    .registers 1

    .line 1147
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->layoutPaddingHorizontal:I

    return p0
.end method

.method static synthetic access$2000(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I
    .registers 1

    .line 1147
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->itemPaddingHorizontal:I

    return p0
.end method

.method static synthetic access$2100(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I
    .registers 1

    .line 1147
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->itemPaddingVertical:I

    return p0
.end method

.method static synthetic access$300(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I
    .registers 1

    .line 1147
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->layoutPaddingVertical:I

    return p0
.end method

.method static synthetic access$400(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I
    .registers 1

    .line 1147
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->background:I

    return p0
.end method

.method static synthetic access$500(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I
    .registers 1

    .line 1147
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->layoutWidth:I

    return p0
.end method

.method static synthetic access$502(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;I)I
    .registers 2

    .line 1147
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->layoutWidth:I

    return p1
.end method

.method static synthetic access$600(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I
    .registers 1

    .line 1147
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->itemHeight:I

    return p0
.end method

.method static synthetic access$900(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;)I
    .registers 1

    .line 1147
    iget p0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->maxTabCount:I

    return p0
.end method


# virtual methods
.method public build(Landroid/content/Context;)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 1314
    iput-object p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    return-object p0
.end method

.method public getImage(Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;)Landroid/graphics/drawable/Drawable;
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "info"
        }
    .end annotation

    .line 1365
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const/4 v1, 0x1

    new-array v1, v1, [I

    const v2, 0x10100a1

    const/4 v3, 0x0

    aput v2, v1, v3

    .line 1366
    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    iget v4, p1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;->selectedIcon:I

    invoke-static {v2, v4}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    new-array v1, v3, [I

    .line 1367
    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    iget p1, p1, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabInfoImpl;->unSelectedIcon:I

    invoke-static {v2, p1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method public getTextColor()Landroid/content/res/ColorStateList;
    .registers 8

    const/4 v0, 0x3

    new-array v1, v0, [I

    .line 1347
    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    iget v3, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->textSelected:I

    invoke-static {v2, v3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    const/4 v3, 0x0

    aput v2, v1, v3

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    iget v4, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->textUnEnabled:I

    invoke-static {v2, v4}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    const/4 v4, 0x1

    aput v2, v1, v4

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    iget v5, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->textUnSelected:I

    invoke-static {v2, v5}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    const/4 v5, 0x2

    aput v2, v1, v5

    new-array v0, v0, [[I

    new-array v2, v5, [I

    .line 1349
    fill-array-data v2, :array_40

    aput-object v2, v0, v3

    new-array v2, v4, [I

    const v6, -0x101009e

    aput v6, v2, v3

    aput-object v2, v0, v4

    new-array v2, v3, [I

    aput-object v2, v0, v5

    .line 1352
    new-instance v2, Landroid/content/res/ColorStateList;

    invoke-direct {v2, v0, v1}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    return-object v2

    :array_40
    .array-data 4
        0x10100a1
        0x101009e
    .end array-data
.end method

.method public getTitleTextColor()Landroid/content/res/ColorStateList;
    .registers 8

    const/4 v0, 0x3

    new-array v1, v0, [I

    .line 1356
    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    iget v3, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->titleText:I

    invoke-static {v2, v3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    const/4 v3, 0x0

    aput v2, v1, v3

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    iget v4, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->titleText:I

    invoke-static {v2, v4}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    const/4 v4, 0x1

    aput v2, v1, v4

    iget-object v2, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    iget v5, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->titleText:I

    invoke-static {v2, v5}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    const/4 v5, 0x2

    aput v2, v1, v5

    new-array v0, v0, [[I

    new-array v2, v5, [I

    .line 1358
    fill-array-data v2, :array_40

    aput-object v2, v0, v3

    new-array v2, v4, [I

    const v6, -0x101009e

    aput v6, v2, v3

    aput-object v2, v0, v4

    new-array v2, v3, [I

    aput-object v2, v0, v5

    .line 1361
    new-instance v2, Landroid/content/res/ColorStateList;

    invoke-direct {v2, v0, v1}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    return-object v2

    :array_40
    .array-data 4
        0x10100a1
        0x101009e
    .end array-data
.end method

.method public getVerticalIndicatorDrawable()Landroid/graphics/drawable/Drawable;
    .registers 9

    .line 1372
    new-instance v6, Landroid/graphics/drawable/LayerDrawable;

    const/4 v0, 0x1

    new-array v0, v0, [Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    sget v2, Lcom/hozon/R$drawable;->neutral_color_background_surface_secondary:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const/4 v7, 0x0

    aput-object v1, v0, v7

    invoke-direct {v6, v0}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, v6

    .line 1373
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/drawable/LayerDrawable;->setLayerInset(IIIII)V

    .line 1374
    iget-object v0, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/hozon/R$dimen;->px_30:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    invoke-virtual {v6, v7, v0}, Landroid/graphics/drawable/LayerDrawable;->setLayerHeight(II)V

    return-object v6
.end method

.method public setBackground(I)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;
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

    .line 1304
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->background:I

    return-object p0
.end method

.method public setIndicatorSpace(I)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "indicatorSpace"
        }
    .end annotation

    .line 1284
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->indicatorSpace:I

    return-object p0
.end method

.method public setItemCornerRadius(I)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;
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

.method public setItemHeight(I)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "itemHeight"
        }
    .end annotation

    .line 1279
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->itemHeight:I

    return-object p0
.end method

.method public setItemPaddingHorizontal(I)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "itemPaddingHorizontal"
        }
    .end annotation

    .line 1259
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->itemPaddingHorizontal:I

    return-object p0
.end method

.method public setItemPaddingVertical(I)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "itemPaddingVertical"
        }
    .end annotation

    .line 1264
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->itemPaddingVertical:I

    return-object p0
.end method

.method public setLayoutCornerRadius(I)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;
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

.method public setLayoutMarginHorizontal(I)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "layoutMarginHorizontal"
        }
    .end annotation

    .line 1239
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->layoutMarginHorizontal:I

    return-object p0
.end method

.method public setLayoutMarginVertical(I)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "layoutMarginVertical"
        }
    .end annotation

    .line 1244
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->layoutMarginVertical:I

    return-object p0
.end method

.method public setLayoutPaddingHorizontal(I)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "layoutPaddingHorizontal"
        }
    .end annotation

    .line 1249
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->layoutPaddingHorizontal:I

    return-object p0
.end method

.method public setLayoutPaddingVertical(I)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "layoutPaddingVertical"
        }
    .end annotation

    .line 1254
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->layoutPaddingVertical:I

    return-object p0
.end method

.method public setLayoutWidth(I)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "layoutWidth"
        }
    .end annotation

    .line 1234
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->layoutWidth:I

    return-object p0
.end method

.method public setMaxTabCount(I)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "maxTabCount"
        }
    .end annotation

    .line 1229
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->maxTabCount:I

    return-object p0
.end method

.method public setTextSelected(I)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;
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

    .line 1289
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->textSelected:I

    return-object p0
.end method

.method public setTextUnEnabled(I)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;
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

    .line 1299
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->textUnEnabled:I

    return-object p0
.end method

.method public setTextUnSelected(I)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;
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

    .line 1294
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->textUnSelected:I

    return-object p0
.end method

.method public setTitleText(I)Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;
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
            "titleText"
        }
    .end annotation

    .line 1309
    iput p1, p0, Lcom/hozonauto/widget/tablayout/HzVerticalTabLayout$HzTabParamsImpl;->titleText:I

    return-object p0
.end method
