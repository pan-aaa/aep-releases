.class final Lcom/hozonauto/multiwindow/fresh/MusicDirectory$AddIcon;
.super Landroid/graphics/drawable/Drawable;
.source "MusicDirectory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/MusicDirectory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "AddIcon"
.end annotation


# instance fields
.field private final label:Landroid/widget/TextView;

.field private final paint:Landroid/graphics/Paint;

.field private recorded:Z


# direct methods
.method constructor <init>(Landroid/widget/TextView;)V
    .locals 2

    .line 310
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 307
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$AddIcon;->paint:Landroid/graphics/Paint;

    .line 311
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$AddIcon;->label:Landroid/widget/TextView;

    .line 312
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$AddIcon;->paint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 313
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$AddIcon;->paint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 314
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 316
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$AddIcon;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 317
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    .line 318
    const/4 v2, 0x0

    cmpg-float v2, v1, v2

    if-gtz v2, :cond_0

    return-void

    .line 319
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v4

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v7

    .line 320
    const v0, 0x3e570a3d    # 0.21f

    mul-float/2addr v0, v1

    .line 321
    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$AddIcon;->paint:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$AddIcon;->label:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 322
    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$AddIcon;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x41c00000    # 24.0f

    div-float v3, v1, v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 323
    const v2, 0x3ee66666    # 0.45f

    mul-float/2addr v1, v2

    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$AddIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v7, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 324
    sub-float v6, v4, v0

    add-float v8, v4, v0

    iget-object v10, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$AddIcon;->paint:Landroid/graphics/Paint;

    move v9, v7

    move-object v5, p1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 325
    move-object v3, v5

    sub-float v5, v7, v0

    add-float/2addr v7, v0

    iget-object v8, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$AddIcon;->paint:Landroid/graphics/Paint;

    move v6, v4

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 326
    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$AddIcon;->recorded:Z

    if-nez p1, :cond_1

    .line 327
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$AddIcon;->recorded:Z

    .line 328
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$AddIcon;->label:Landroid/widget/TextView;

    const/4 v3, -0x1

    const-wide/16 v4, 0x0

    const/4 v1, 0x1

    const/4 v2, -0x1

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->buttonDraw(Landroid/widget/TextView;ZIIJ)V

    .line 330
    :cond_1
    return-void
.end method

.method public getOpacity()I
    .locals 1

    .line 333
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 331
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$AddIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 332
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$AddIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
