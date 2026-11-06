.class public Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;
.super Landroid/view/View;
.source "IndicatorView.java"


# instance fields
.field BigHalfLength:I

.field HGap:I

.field MAXSMALLHalfLength:I

.field SmallHalfLength:I

.field currentPage:I

.field paint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 27
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 20
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->paint:Landroid/graphics/Paint;

    const/4 p1, 0x4

    .line 21
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->MAXSMALLHalfLength:I

    const/4 p1, 0x6

    .line 22
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->SmallHalfLength:I

    const/16 p1, 0x10

    .line 23
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->BigHalfLength:I

    .line 24
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->HGap:I

    .line 28
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 32
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 20
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->paint:Landroid/graphics/Paint;

    const/4 p1, 0x4

    .line 21
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->MAXSMALLHalfLength:I

    const/4 p1, 0x6

    .line 22
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->SmallHalfLength:I

    const/16 p1, 0x10

    .line 23
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->BigHalfLength:I

    .line 24
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->HGap:I

    .line 33
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 37
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 20
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->paint:Landroid/graphics/Paint;

    const/4 p1, 0x4

    .line 21
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->MAXSMALLHalfLength:I

    const/4 p1, 0x6

    .line 22
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->SmallHalfLength:I

    const/16 p1, 0x10

    .line 23
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->BigHalfLength:I

    .line 24
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->HGap:I

    .line 38
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->init()V

    return-void
.end method

.method private drawMaxSmallCircle(Landroid/graphics/Paint;Landroid/graphics/Canvas;I)V
    .locals 2

    .line 61
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0502c0

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 62
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->MAXSMALLHalfLength:I

    add-int/2addr p3, v0

    int-to-float p3, p3

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    add-int/lit8 v0, v0, -0x10

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->SmallHalfLength:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->MAXSMALLHalfLength:I

    int-to-float v1, v1

    invoke-virtual {p2, p3, v0, v1, p1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawRoundCircle(Landroid/graphics/Paint;Landroid/graphics/Canvas;I)V
    .locals 9

    .line 50
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0502bf

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v2, p3

    .line 51
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    add-int/lit8 v0, v0, -0x10

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->SmallHalfLength:I

    mul-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    int-to-float v3, v0

    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->BigHalfLength:I

    mul-int/lit8 v0, v0, 0x2

    add-int/2addr p3, v0

    int-to-float v4, p3

    .line 52
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p3

    add-int/lit8 p3, p3, -0x10

    int-to-float v5, p3

    iget p3, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->SmallHalfLength:I

    int-to-float v6, p3

    int-to-float v7, p3

    move-object v1, p2

    move-object v8, p1

    .line 51
    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawSmallCircle(Landroid/graphics/Paint;Landroid/graphics/Canvas;I)V
    .locals 2

    .line 56
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0502c0

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 57
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->SmallHalfLength:I

    add-int/2addr p3, v0

    int-to-float p3, p3

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    add-int/lit8 v0, v0, -0x10

    iget v1, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->SmallHalfLength:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    int-to-float v1, v1

    invoke-virtual {p2, p3, v0, v1, p1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private init()V
    .locals 2

    .line 42
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 43
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 44
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isParallelOutlet()Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    .line 45
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 3

    .line 121
    invoke-super {p0, p1}, Landroid/view/View;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 122
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p1

    add-int/lit8 p1, p1, -0x10

    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->SmallHalfLength:I

    mul-int/lit8 v0, v0, 0x2

    sub-int/2addr p1, v0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    add-int/lit8 v1, v1, -0x10

    const/4 v2, 0x0

    invoke-virtual {p0, v2, p1, v0, v1}, Landroid/view/View;->invalidate(IIII)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 68
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->BigHalfLength:I

    const/4 v1, 0x2

    mul-int/2addr v0, v1

    iget v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->SmallHalfLength:I

    mul-int/2addr v2, v1

    add-int/2addr v0, v2

    iget v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->MAXSMALLHalfLength:I

    mul-int/2addr v2, v1

    add-int/2addr v0, v2

    iget v2, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->HGap:I

    mul-int/2addr v2, v1

    add-int/2addr v0, v2

    .line 69
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v2

    sub-int/2addr v2, v0

    div-int/2addr v2, v1

    .line 70
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->currentPage:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x3

    if-nez v0, :cond_3

    :goto_0
    if-ge v3, v5, :cond_b

    if-nez v3, :cond_0

    .line 73
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->paint:Landroid/graphics/Paint;

    invoke-direct {p0, v0, p1, v2}, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->drawRoundCircle(Landroid/graphics/Paint;Landroid/graphics/Canvas;I)V

    .line 74
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->BigHalfLength:I

    mul-int/2addr v0, v1

    iget v6, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->HGap:I

    :goto_1
    add-int/2addr v0, v6

    add-int/2addr v2, v0

    goto :goto_2

    :cond_0
    if-ne v3, v4, :cond_1

    .line 76
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->paint:Landroid/graphics/Paint;

    invoke-direct {p0, v0, p1, v2}, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->drawSmallCircle(Landroid/graphics/Paint;Landroid/graphics/Canvas;I)V

    .line 77
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->SmallHalfLength:I

    mul-int/2addr v0, v1

    iget v6, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->HGap:I

    goto :goto_1

    :cond_1
    if-ne v3, v1, :cond_2

    .line 79
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->paint:Landroid/graphics/Paint;

    invoke-direct {p0, v0, p1, v2}, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->drawMaxSmallCircle(Landroid/graphics/Paint;Landroid/graphics/Canvas;I)V

    .line 80
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->MAXSMALLHalfLength:I

    mul-int/2addr v0, v1

    iget v6, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->HGap:I

    goto :goto_1

    :cond_2
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    if-ne v0, v4, :cond_7

    :goto_3
    if-ge v3, v5, :cond_b

    if-nez v3, :cond_4

    .line 86
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->paint:Landroid/graphics/Paint;

    invoke-direct {p0, v0, p1, v2}, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->drawSmallCircle(Landroid/graphics/Paint;Landroid/graphics/Canvas;I)V

    .line 87
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->SmallHalfLength:I

    mul-int/2addr v0, v1

    iget v6, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->HGap:I

    :goto_4
    add-int/2addr v0, v6

    add-int/2addr v2, v0

    goto :goto_5

    :cond_4
    if-ne v3, v4, :cond_5

    .line 89
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->paint:Landroid/graphics/Paint;

    invoke-direct {p0, v0, p1, v2}, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->drawRoundCircle(Landroid/graphics/Paint;Landroid/graphics/Canvas;I)V

    .line 90
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->BigHalfLength:I

    mul-int/2addr v0, v1

    iget v6, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->HGap:I

    goto :goto_4

    :cond_5
    if-ne v3, v1, :cond_6

    .line 92
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->paint:Landroid/graphics/Paint;

    invoke-direct {p0, v0, p1, v2}, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->drawMaxSmallCircle(Landroid/graphics/Paint;Landroid/graphics/Canvas;I)V

    .line 93
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->MAXSMALLHalfLength:I

    mul-int/2addr v0, v1

    iget v6, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->HGap:I

    goto :goto_4

    :cond_6
    :goto_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_7
    if-ne v0, v1, :cond_b

    :goto_6
    if-ge v3, v5, :cond_b

    if-nez v3, :cond_8

    .line 99
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->paint:Landroid/graphics/Paint;

    invoke-direct {p0, v0, p1, v2}, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->drawMaxSmallCircle(Landroid/graphics/Paint;Landroid/graphics/Canvas;I)V

    .line 100
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->MAXSMALLHalfLength:I

    mul-int/2addr v0, v1

    iget v6, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->HGap:I

    :goto_7
    add-int/2addr v0, v6

    add-int/2addr v2, v0

    goto :goto_8

    :cond_8
    if-ne v3, v4, :cond_9

    .line 102
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->paint:Landroid/graphics/Paint;

    invoke-direct {p0, v0, p1, v2}, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->drawSmallCircle(Landroid/graphics/Paint;Landroid/graphics/Canvas;I)V

    .line 103
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->SmallHalfLength:I

    mul-int/2addr v0, v1

    iget v6, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->HGap:I

    goto :goto_7

    :cond_9
    if-ne v3, v1, :cond_a

    .line 105
    iget-object v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->paint:Landroid/graphics/Paint;

    invoke-direct {p0, v0, p1, v2}, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->drawRoundCircle(Landroid/graphics/Paint;Landroid/graphics/Canvas;I)V

    .line 106
    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->BigHalfLength:I

    mul-int/2addr v0, v1

    iget v6, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->HGap:I

    goto :goto_7

    :cond_a
    :goto_8
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    :cond_b
    return-void
.end method

.method public updateCurrentPage(I)V
    .locals 3

    .line 113
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "persist.hozon.car.activation"

    invoke-static {v0, v2, v1}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->getBoolean(Landroid/content/Context;Ljava/lang/String;Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/16 v0, 0x8

    .line 114
    :goto_0
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 115
    iput p1, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->currentPage:I

    .line 116
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p1

    add-int/lit8 p1, p1, -0x10

    iget v0, p0, Lcom/hozonauto/multiwindow/map/nav/view/IndicatorView;->SmallHalfLength:I

    mul-int/lit8 v0, v0, 0x2

    sub-int/2addr p1, v0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v2

    add-int/lit8 v2, v2, -0x10

    invoke-virtual {p0, v1, p1, v0, v2}, Landroid/view/View;->invalidate(IIII)V

    return-void
.end method
