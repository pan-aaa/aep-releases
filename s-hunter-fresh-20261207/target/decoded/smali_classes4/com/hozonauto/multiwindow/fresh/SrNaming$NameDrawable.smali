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
.field private caption:Ljava/lang/String;

.field private final original:Landroid/graphics/drawable/BitmapDrawable;

.field private final text:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/graphics/drawable/BitmapDrawable;)V
    .locals 7

    .line 137
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 135
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->text:Landroid/graphics/Paint;

    .line 138
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->original:Landroid/graphics/drawable/BitmapDrawable;

    .line 139
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->access$000()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->caption:Ljava/lang/String;

    .line 140
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->text:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 141
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->text:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {v2, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 142
    invoke-virtual {p1}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p1

    .line 144
    nop

    .line 145
    nop

    .line 146
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    mul-int/lit8 v0, v0, 0x3

    div-int/lit8 v0, v0, 0x4

    const v1, -0x777778

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    if-ge v0, v4, :cond_2

    .line 147
    move v4, v2

    :goto_1
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    if-ge v4, v5, :cond_1

    .line 148
    invoke-virtual {p1, v4, v0}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v5

    .line 149
    ushr-int/lit8 v6, v5, 0x18

    if-le v6, v3, :cond_0

    move v1, v5

    move v3, v6

    .line 147
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 146
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 152
    :cond_2
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->text:Landroid/graphics/Paint;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 153
    return-void
.end method

.method static synthetic access$1002(Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 133
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->caption:Ljava/lang/String;

    return-object p1
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 155
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 156
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v1

    .line 157
    iget v2, v0, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    iget v3, v0, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    iget v4, v0, Landroid/graphics/Rect;->right:I

    int-to-float v4, v4

    iget v5, v0, Landroid/graphics/Rect;->top:I

    int-to-float v5, v5

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v6

    int-to-float v6, v6

    const/high16 v7, 0x3f400000    # 0.75f

    mul-float/2addr v6, v7

    add-float/2addr v5, v6

    invoke-virtual {p1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 158
    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->original:Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v2, v0}, Landroid/graphics/drawable/BitmapDrawable;->setBounds(Landroid/graphics/Rect;)V

    .line 159
    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->original:Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v2, p1}, Landroid/graphics/drawable/BitmapDrawable;->draw(Landroid/graphics/Canvas;)V

    .line 160
    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 161
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->text:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3e4ccccd    # 0.2f

    mul-float/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 162
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->caption:Ljava/lang/String;

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v2

    iget v3, v0, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v0, v0

    const v4, 0x3f75c28f    # 0.96f

    mul-float/2addr v0, v4

    add-float/2addr v3, v0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->text:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 163
    return-void
.end method

.method public getIntrinsicHeight()I
    .locals 1

    .line 165
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->original:Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getIntrinsicHeight()I

    move-result v0

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    .line 164
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->original:Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getIntrinsicWidth()I

    move-result v0

    return v0
.end method

.method public getOpacity()I
    .locals 1

    .line 168
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 166
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->original:Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/BitmapDrawable;->setAlpha(I)V

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->text:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->invalidateSelf()V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 167
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->original:Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/BitmapDrawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->text:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->invalidateSelf()V

    return-void
.end method
