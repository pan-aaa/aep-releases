.class final Lcom/hozonauto/multiwindow/fresh/RibbonOption$LanePreview;
.super Landroid/view/View;
.source "RibbonOption.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/RibbonOption;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "LanePreview"
.end annotation


# instance fields
.field private final band:Landroid/graphics/Paint;

.field private final coefficients:[F

.field private final path:Landroid/graphics/Path;


# direct methods
.method constructor <init>(Landroid/content/Context;[F)V
    .locals 1

    .line 119
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 115
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption$LanePreview;->path:Landroid/graphics/Path;

    .line 116
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption$LanePreview;->band:Landroid/graphics/Paint;

    .line 120
    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption$LanePreview;->coefficients:[F

    .line 121
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/RibbonOption$LanePreview;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    const/high16 p2, 0x43200000    # 160.0f

    mul-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/fresh/RibbonOption$LanePreview;->setMinimumHeight(I)V

    .line 122
    const p1, -0xefe2d0

    invoke-virtual {p0, p1}, Lcom/hozonauto/multiwindow/fresh/RibbonOption$LanePreview;->setBackgroundColor(I)V

    .line 123
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption$LanePreview;->band:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 124
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption$LanePreview;->band:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 125
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 2

    .line 147
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption$LanePreview;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption$LanePreview;->band:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 128
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/RibbonOption$LanePreview;->getMinimumHeight()I

    move-result v0

    invoke-static {v0, p2}, Lcom/hozonauto/multiwindow/fresh/RibbonOption$LanePreview;->resolveSize(II)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/hozonauto/multiwindow/fresh/RibbonOption$LanePreview;->setMeasuredDimension(II)V

    .line 129
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 11

    .line 132
    if-lez p1, :cond_3

    if-gtz p2, :cond_0

    goto/16 :goto_2

    .line 133
    :cond_0
    iget-object p3, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption$LanePreview;->band:Landroid/graphics/Paint;

    int-to-float v2, p2

    const p2, 0x3da3d70a    # 0.08f

    mul-float/2addr p2, v2

    invoke-virtual {p3, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 134
    iget-object p2, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption$LanePreview;->band:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    const p3, -0x2251bd

    const p4, -0xd9890

    const v1, -0x9ca501

    const v3, -0xcd6401

    const v4, -0xca1936

    filled-new-array {v1, v3, v4, p3, p4}, [I

    move-result-object v5

    const/4 v6, 0x0

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v1, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 136
    iget-object p2, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption$LanePreview;->path:Landroid/graphics/Path;

    invoke-virtual {p2}, Landroid/graphics/Path;->reset()V

    .line 137
    const/4 p2, 0x0

    move p3, p2

    :goto_0
    const/16 p4, 0x40

    if-ge p3, p4, :cond_2

    .line 138
    int-to-double v0, p3

    const-wide/high16 v3, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v0, v3

    .line 139
    iget-object p4, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption$LanePreview;->coefficients:[F

    aget p4, p4, p2

    float-to-double v3, p4

    iget-object p4, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption$LanePreview;->coefficients:[F

    const/4 v5, 0x1

    aget p4, p4, v5

    float-to-double v5, p4

    iget-object p4, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption$LanePreview;->coefficients:[F

    const/4 v7, 0x2

    aget p4, p4, v7

    float-to-double v7, p4

    iget-object p4, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption$LanePreview;->coefficients:[F

    const/4 v9, 0x3

    aget p4, p4, v9

    float-to-double v9, p4

    mul-double/2addr v9, v0

    add-double/2addr v7, v9

    mul-double/2addr v7, v0

    add-double/2addr v5, v7

    mul-double/2addr v0, v5

    add-double/2addr v3, v0

    .line 141
    int-to-float p4, p1

    const-wide/high16 v0, 0x4034000000000000L    # 20.0

    div-double/2addr v3, v0

    const-wide v0, 0x3fdccccccccccccdL    # 0.45

    invoke-static {v0, v1, v3, v4}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    const-wide v3, -0x4023333333333333L    # -0.45

    invoke-static {v3, v4, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    double-to-float v0, v0

    const/high16 v1, 0x3f000000    # 0.5f

    sub-float/2addr v1, v0

    mul-float/2addr p4, v1

    .line 142
    const v0, 0x3f4ccccd    # 0.8f

    int-to-float v1, p3

    mul-float/2addr v1, v0

    const/high16 v0, 0x427c0000    # 63.0f

    div-float/2addr v1, v0

    const v0, 0x3f666666    # 0.9f

    sub-float/2addr v0, v1

    mul-float/2addr v0, v2

    .line 143
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/RibbonOption$LanePreview;->path:Landroid/graphics/Path;

    if-nez p3, :cond_1

    invoke-virtual {v1, p4, v0}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_1

    :cond_1
    invoke-virtual {v1, p4, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 137
    :goto_1
    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    .line 145
    :cond_2
    return-void

    .line 132
    :cond_3
    :goto_2
    return-void
.end method
