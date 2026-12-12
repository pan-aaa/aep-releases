.class final Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "SrNaming.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/fresh/SrNaming;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "NameDrawable"
.end annotation


# instance fields
.field private final artwork:Landroid/graphics/Paint;

.field private caption:Ljava/lang/String;

.field private final captionRegion:Landroid/graphics/Rect;

.field private final cleaned:Landroid/graphics/Bitmap;

.field private drawnCaption:Ljava/lang/String;

.field private final original:Landroid/graphics/drawable/BitmapDrawable;

.field private final text:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/graphics/drawable/BitmapDrawable;)V
    .locals 18

    .line 146
    move-object/from16 v0, p0

    invoke-direct {v0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 141
    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, v0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->artwork:Landroid/graphics/Paint;

    .line 142
    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, v0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->text:Landroid/graphics/Paint;

    .line 147
    move-object/from16 v1, p1

    iput-object v1, v0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->original:Landroid/graphics/drawable/BitmapDrawable;

    .line 148
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$000()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->caption:Ljava/lang/String;

    .line 149
    iget-object v3, v0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->text:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 150
    iget-object v3, v0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->text:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {v4, v2}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 151
    invoke-virtual {v1}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v3

    .line 152
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    .line 153
    new-instance v6, Landroid/graphics/Rect;

    mul-int/lit8 v7, v4, 0x16

    div-int/lit8 v7, v7, 0x60

    mul-int/lit8 v8, v5, 0x45

    div-int/lit8 v8, v8, 0x60

    mul-int/lit8 v9, v4, 0x4a

    add-int/lit8 v9, v9, 0x5f

    div-int/lit8 v9, v9, 0x60

    mul-int/lit8 v10, v5, 0x59

    add-int/lit8 v10, v10, 0x5f

    div-int/lit8 v10, v10, 0x60

    invoke-direct {v6, v7, v8, v9, v10}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v6, v0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->captionRegion:Landroid/graphics/Rect;

    .line 155
    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-virtual {v3, v6, v2}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v6

    iput-object v6, v0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->cleaned:Landroid/graphics/Bitmap;

    .line 156
    iget-object v6, v0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->artwork:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/drawable/BitmapDrawable;->getAlpha()I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 157
    iget-object v6, v0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->artwork:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/drawable/BitmapDrawable;->getColorFilter()Landroid/graphics/ColorFilter;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 158
    div-int/lit8 v1, v4, 0x2

    invoke-virtual {v3, v1, v8}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v1

    .line 159
    ushr-int/lit8 v6, v1, 0x18

    const v7, 0xffffff

    const/4 v8, 0x0

    if-lez v6, :cond_0

    and-int v6, v1, v7

    if-ne v6, v7, :cond_0

    move v11, v2

    goto :goto_0

    :cond_0
    move v11, v8

    .line 160
    :goto_0
    nop

    .line 161
    nop

    .line 162
    nop

    .line 163
    iget-object v2, v0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->captionRegion:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    const v6, -0x777778

    move v9, v8

    move v10, v9

    :goto_1
    iget-object v12, v0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->captionRegion:Landroid/graphics/Rect;

    iget v12, v12, Landroid/graphics/Rect;->bottom:I

    if-ge v2, v12, :cond_6

    .line 164
    iget-object v12, v0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->captionRegion:Landroid/graphics/Rect;

    iget v12, v12, Landroid/graphics/Rect;->left:I

    :goto_2
    iget-object v13, v0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->captionRegion:Landroid/graphics/Rect;

    iget v13, v13, Landroid/graphics/Rect;->right:I

    if-ge v12, v13, :cond_5

    .line 165
    invoke-virtual {v3, v12, v2}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v13

    .line 166
    if-eqz v11, :cond_1

    and-int v14, v13, v7

    if-ne v14, v7, :cond_1

    goto :goto_4

    .line 167
    :cond_1
    ushr-int/lit8 v14, v13, 0x18

    if-le v14, v9, :cond_2

    move v6, v13

    move v9, v14

    .line 168
    :cond_2
    if-eqz v11, :cond_3

    move v14, v1

    goto :goto_3

    :cond_3
    move v14, v8

    .line 169
    :goto_3
    if-eq v13, v14, :cond_4

    iget-object v13, v0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->cleaned:Landroid/graphics/Bitmap;

    invoke-virtual {v13, v12, v2, v14}, Landroid/graphics/Bitmap;->setPixel(III)V

    add-int/lit8 v10, v10, 0x1

    .line 164
    :cond_4
    :goto_4
    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    .line 163
    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 172
    :cond_6
    iget-object v1, v0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->text:Landroid/graphics/Paint;

    invoke-virtual {v1, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 173
    new-instance v1, Ljava/util/zip/CRC32;

    invoke-direct {v1}, Ljava/util/zip/CRC32;-><init>()V

    .line 174
    move v2, v8

    :goto_5
    if-ge v2, v5, :cond_8

    move v6, v8

    :goto_6
    if-ge v6, v4, :cond_7

    .line 175
    invoke-virtual {v3, v6, v2}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v7

    .line 176
    ushr-int/lit8 v9, v7, 0x18

    invoke-virtual {v1, v9}, Ljava/util/zip/CRC32;->update(I)V

    ushr-int/lit8 v9, v7, 0x10

    invoke-virtual {v1, v9}, Ljava/util/zip/CRC32;->update(I)V

    .line 177
    ushr-int/lit8 v9, v7, 0x8

    invoke-virtual {v1, v9}, Ljava/util/zip/CRC32;->update(I)V

    invoke-virtual {v1, v7}, Ljava/util/zip/CRC32;->update(I)V

    .line 174
    add-int/lit8 v6, v6, 0x1

    goto :goto_6

    :cond_7
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 179
    :cond_8
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->indicator_clean:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v15, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-object v6, v0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->captionRegion:Landroid/graphics/Rect;

    iget v6, v6, Landroid/graphics/Rect;->left:I

    iget-object v7, v0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->captionRegion:Landroid/graphics/Rect;

    iget v7, v7, Landroid/graphics/Rect;->top:I

    iget-object v8, v0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->captionRegion:Landroid/graphics/Rect;

    iget v8, v8, Landroid/graphics/Rect;->right:I

    iget-object v9, v0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->captionRegion:Landroid/graphics/Rect;

    iget v9, v9, Landroid/graphics/Rect;->bottom:I

    .line 181
    nop

    .line 182
    invoke-virtual {v1}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v12

    const/16 v14, 0x10

    ushr-long/2addr v12, v14

    long-to-int v12, v12

    invoke-virtual {v1}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v13

    const-wide/32 v16, 0xffff

    and-long v13, v13, v16

    long-to-int v13, v13

    const/4 v14, 0x1

    filled-new-array/range {v4 .. v14}, [I

    move-result-object v17

    .line 179
    move-object v14, v15

    const-wide/16 v15, 0x0

    move-object v12, v2

    move-object v13, v3

    invoke-static/range {v12 .. v17}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->srGeometry(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;J[I)V

    .line 183
    return-void
.end method

.method static synthetic access$1302(Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 138
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->caption:Ljava/lang/String;

    return-object p1
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 185
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 186
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->cleaned:Landroid/graphics/Bitmap;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->artwork:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 187
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->text:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3e4ccccd    # 0.2f

    mul-float/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 188
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x42400000    # 48.0f

    mul-float/2addr v1, v2

    const/high16 v2, 0x42c00000    # 96.0f

    div-float/2addr v1, v2

    .line 189
    iget-object v3, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->text:Landroid/graphics/Paint;

    iget-object v4, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->caption:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    cmpl-float v3, v3, v1

    if-lez v3, :cond_0

    .line 190
    iget-object v3, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->text:Landroid/graphics/Paint;

    iget-object v4, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->text:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->getTextSize()F

    move-result v4

    mul-float/2addr v4, v1

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->text:Landroid/graphics/Paint;

    iget-object v5, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->caption:Ljava/lang/String;

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    div-float/2addr v4, v1

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 191
    :cond_0
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->text:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v1

    .line 192
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x41a00000    # 20.0f

    mul-float/2addr v3, v4

    div-float/2addr v3, v2

    .line 193
    iget v4, v1, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget v5, v1, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v4, v5

    cmpl-float v4, v4, v3

    if-lez v4, :cond_1

    .line 194
    iget-object v4, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->text:Landroid/graphics/Paint;

    iget-object v5, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->text:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->getTextSize()F

    move-result v5

    mul-float/2addr v5, v3

    iget v3, v1, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget v1, v1, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v3, v1

    div-float/2addr v5, v3

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 195
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->text:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v1

    .line 197
    :cond_1
    iget v3, v0, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x429e0000    # 79.0f

    mul-float/2addr v4, v5

    div-float/2addr v4, v2

    add-float/2addr v3, v4

    .line 198
    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->caption:Ljava/lang/String;

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v0

    iget v4, v1, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v1, v1, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v4, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v4, v1

    sub-float/2addr v3, v4

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->text:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v3, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 199
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->caption:Ljava/lang/String;

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->drawnCaption:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 200
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->caption:Ljava/lang/String;

    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->drawnCaption:Ljava/lang/String;

    .line 201
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->ui_draw:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$100()Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;->ordinal()I

    move-result p1

    add-int/lit8 v3, p1, -0x1

    .line 202
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$200()Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;->ordinal()I

    move-result p1

    add-int/lit8 v4, p1, -0x1

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$300()[I

    move-result-object p1

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$400()I

    move-result v5

    aget v6, p1, v5

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$400()I

    move-result v7

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$500()[J

    move-result-object p1

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$400()I

    move-result v5

    aget-wide v8, p1, v5

    .line 201
    const/4 v5, -0x1

    invoke-static/range {v0 .. v9}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->naming(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IIIIIJ)V

    .line 204
    :cond_2
    return-void
.end method

.method public getIntrinsicHeight()I
    .locals 1

    .line 206
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->original:Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getIntrinsicHeight()I

    move-result v0

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    .line 205
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->original:Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getIntrinsicWidth()I

    move-result v0

    return v0
.end method

.method public getOpacity()I
    .locals 1

    .line 209
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 207
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->artwork:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->text:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->invalidateSelf()V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 208
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->artwork:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->text:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->invalidateSelf()V

    return-void
.end method
