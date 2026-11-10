.class public Lcom/hozonauto/commonbase/rhelper/RImageView;
.super Landroid/widget/ImageView;
.source "RImageView.java"


# instance fields
.field private mBorderColor:I

.field private mBorderWidth:F

.field private mColorFilter:Landroid/graphics/ColorFilter;

.field private mCorner:F

.field private mCornerBottomLeft:F

.field private mCornerBottomRight:F

.field private mCornerTopLeft:F

.field private mCornerTopRight:F

.field private mDrawable:Landroid/graphics/drawable/Drawable;

.field private mIsCircle:Z

.field private mResource:I

.field private mScaleType:Landroid/widget/ImageView$ScaleType;

.field private mTintMode:Landroid/graphics/PorterDuff$Mode;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    .line 52
    invoke-direct {p0, p1, v0}, Lcom/hozonauto/commonbase/rhelper/RImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 56
    invoke-direct {p0, p1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/high16 p1, -0x40800000    # -1.0f

    .line 33
    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mCorner:F

    const/4 p1, 0x0

    .line 34
    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mCornerTopLeft:F

    .line 35
    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mCornerTopRight:F

    .line 36
    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mCornerBottomLeft:F

    .line 37
    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mCornerBottomRight:F

    .line 39
    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mBorderWidth:F

    const/high16 p1, -0x1000000

    .line 40
    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mBorderColor:I

    const/4 p1, 0x0

    .line 42
    iput-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mIsCircle:Z

    .line 49
    sget-object p1, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    iput-object p1, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mTintMode:Landroid/graphics/PorterDuff$Mode;

    .line 57
    invoke-direct {p0, p2}, Lcom/hozonauto/commonbase/rhelper/RImageView;->initAttributeSet(Landroid/util/AttributeSet;)V

    return-void
.end method

.method private drawEmptyBitmap()V
    .registers 5

    .line 197
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mDrawable:Landroid/graphics/drawable/Drawable;

    if-nez v0, :cond_27

    .line 198
    invoke-virtual {p0}, Landroid/widget/ImageView;->getMeasuredWidth()I

    move-result v0

    .line 199
    invoke-virtual {p0}, Landroid/widget/ImageView;->getMeasuredHeight()I

    move-result v1

    if-lez v0, :cond_27

    if-lez v1, :cond_27

    .line 201
    invoke-virtual {p0}, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    if-eqz v2, :cond_1e

    const/4 v3, 0x0

    .line 203
    invoke-virtual {v2, v3, v3, v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 204
    invoke-virtual {p0, v2}, Lcom/hozonauto/commonbase/rhelper/RImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_27

    .line 206
    :cond_1e
    sget-object v2, Landroid/graphics/Bitmap$Config;->ALPHA_8:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/hozonauto/commonbase/rhelper/RImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_27
    :goto_27
    return-void
.end method

.method private initAttributeSet(Landroid/util/AttributeSet;)V
    .registers 8

    .line 66
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lcom/hozonauto/commonbase/R$styleable;->RImageView:[I

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 67
    sget v1, Lcom/hozonauto/commonbase/R$styleable;->RImageView_is_circle:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v1

    iput-boolean v1, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mIsCircle:Z

    .line 68
    sget v1, Lcom/hozonauto/commonbase/R$styleable;->RImageView_corner_radius:I

    const/4 v3, -0x1

    invoke-virtual {v0, v1, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v1

    int-to-float v1, v1

    iput v1, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mCorner:F

    .line 69
    sget v1, Lcom/hozonauto/commonbase/R$styleable;->RImageView_corner_radius_top_left:I

    invoke-virtual {v0, v1, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v1

    int-to-float v1, v1

    iput v1, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mCornerTopLeft:F

    .line 70
    sget v1, Lcom/hozonauto/commonbase/R$styleable;->RImageView_corner_radius_top_right:I

    invoke-virtual {v0, v1, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v1

    int-to-float v1, v1

    iput v1, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mCornerTopRight:F

    .line 71
    sget v1, Lcom/hozonauto/commonbase/R$styleable;->RImageView_corner_radius_bottom_left:I

    invoke-virtual {v0, v1, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v1

    int-to-float v1, v1

    iput v1, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mCornerBottomLeft:F

    .line 72
    sget v1, Lcom/hozonauto/commonbase/R$styleable;->RImageView_corner_radius_bottom_right:I

    invoke-virtual {v0, v1, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v1

    int-to-float v1, v1

    iput v1, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mCornerBottomRight:F

    .line 73
    sget v1, Lcom/hozonauto/commonbase/R$styleable;->RImageView_border_width:I

    invoke-virtual {v0, v1, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v1

    int-to-float v1, v1

    iput v1, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mBorderWidth:F

    .line 74
    sget v1, Lcom/hozonauto/commonbase/R$styleable;->RImageView_border_color:I

    const/high16 v3, -0x1000000

    invoke-virtual {v0, v1, v3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v1

    iput v1, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mBorderColor:I

    const-string v1, "http://schemas.android.com/apk/res/android"

    const-string v3, "tint"

    .line 77
    invoke-interface {p1, v1, v3, v2}, Landroid/util/AttributeSet;->getAttributeResourceValue(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v3

    if-eqz v3, :cond_6f

    .line 79
    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    iget-object v5, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mTintMode:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v3, v5}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    iput-object v4, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mColorFilter:Landroid/graphics/ColorFilter;

    :cond_6f
    const-string v3, "tintMode"

    .line 80
    invoke-interface {p1, v1, v3, v2}, Landroid/util/AttributeSet;->getAttributeIntValue(Ljava/lang/String;Ljava/lang/String;I)I

    move-result p1

    if-eqz p1, :cond_7d

    .line 81
    invoke-direct {p0, p1}, Lcom/hozonauto/commonbase/rhelper/RImageView;->wrapTintMode(I)Landroid/graphics/PorterDuff$Mode;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mTintMode:Landroid/graphics/PorterDuff$Mode;

    .line 83
    :cond_7d
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 84
    invoke-direct {p0}, Lcom/hozonauto/commonbase/rhelper/RImageView;->updateDrawableAttrs()V

    return-void
.end method

.method private resolveResource()Landroid/graphics/drawable/Drawable;
    .registers 4

    .line 160
    invoke-virtual {p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    .line 165
    :cond_8
    iget v2, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mResource:I

    if-eqz v2, :cond_14

    .line 167
    :try_start_c
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_10} :catch_11

    goto :goto_14

    :catch_11
    const/4 v0, 0x0

    .line 169
    iput v0, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mResource:I

    .line 172
    :cond_14
    :goto_14
    invoke-static {v1}, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->fromDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method private updateAttrs(Landroid/graphics/drawable/Drawable;Landroid/widget/ImageView$ScaleType;)V
    .registers 14

    if-nez p1, :cond_3

    return-void

    .line 182
    :cond_3
    instance-of v0, p1, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;

    if-eqz v0, :cond_1f

    .line 183
    move-object v1, p1

    check-cast v1, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;

    iget v3, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mBorderWidth:F

    iget v4, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mBorderColor:I

    iget-boolean v5, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mIsCircle:Z

    iget v6, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mCorner:F

    iget v7, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mCornerTopLeft:F

    iget v8, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mCornerTopRight:F

    iget v9, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mCornerBottomLeft:F

    iget v10, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mCornerBottomRight:F

    move-object v2, p2

    invoke-virtual/range {v1 .. v10}, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->setParams(Landroid/widget/ImageView$ScaleType;FIZFFFFF)V

    goto :goto_36

    .line 184
    :cond_1f
    instance-of v0, p1, Landroid/graphics/drawable/LayerDrawable;

    if-eqz v0, :cond_36

    .line 185
    check-cast p1, Landroid/graphics/drawable/LayerDrawable;

    const/4 v0, 0x0

    .line 186
    invoke-virtual {p1}, Landroid/graphics/drawable/LayerDrawable;->getNumberOfLayers()I

    move-result v1

    :goto_2a
    if-ge v0, v1, :cond_36

    .line 187
    invoke-virtual {p1, v0}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-direct {p0, v2, p2}, Lcom/hozonauto/commonbase/rhelper/RImageView;->updateAttrs(Landroid/graphics/drawable/Drawable;Landroid/widget/ImageView$ScaleType;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_2a

    :cond_36
    :goto_36
    return-void
.end method

.method private updateDrawableAttrs()V
    .registers 3

    .line 176
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mDrawable:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mScaleType:Landroid/widget/ImageView$ScaleType;

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/commonbase/rhelper/RImageView;->updateAttrs(Landroid/graphics/drawable/Drawable;Landroid/widget/ImageView$ScaleType;)V

    .line 177
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/rhelper/RImageView;->setColorFilter()V

    return-void
.end method

.method private wrapTintMode(I)Landroid/graphics/PorterDuff$Mode;
    .registers 3

    const/4 v0, 0x3

    if-eq p1, v0, :cond_18

    const/4 v0, 0x5

    if-eq p1, v0, :cond_15

    packed-switch p1, :pswitch_data_1c

    .line 328
    sget-object p1, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    return-object p1

    .line 325
    :pswitch_c
    sget-object p1, Landroid/graphics/PorterDuff$Mode;->ADD:Landroid/graphics/PorterDuff$Mode;

    return-object p1

    .line 323
    :pswitch_f
    sget-object p1, Landroid/graphics/PorterDuff$Mode;->SCREEN:Landroid/graphics/PorterDuff$Mode;

    return-object p1

    .line 321
    :pswitch_12
    sget-object p1, Landroid/graphics/PorterDuff$Mode;->MULTIPLY:Landroid/graphics/PorterDuff$Mode;

    return-object p1

    .line 319
    :cond_15
    sget-object p1, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    return-object p1

    .line 317
    :cond_18
    sget-object p1, Landroid/graphics/PorterDuff$Mode;->SRC_OVER:Landroid/graphics/PorterDuff$Mode;

    return-object p1

    nop

    :pswitch_data_1c
    .packed-switch 0xe
        :pswitch_12
        :pswitch_f
        :pswitch_c
    .end packed-switch
.end method


# virtual methods
.method protected drawableStateChanged()V
    .registers 1

    .line 90
    invoke-super {p0}, Landroid/widget/ImageView;->drawableStateChanged()V

    .line 91
    invoke-virtual {p0}, Landroid/widget/ImageView;->invalidate()V

    return-void
.end method

.method public getBorderColor()I
    .registers 2

    .line 232
    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mBorderColor:I

    return v0
.end method

.method public getBorderWidth()F
    .registers 2

    .line 222
    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mBorderWidth:F

    return v0
.end method

.method public getCorner()F
    .registers 2

    .line 245
    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mCorner:F

    return v0
.end method

.method public getCornerBottomLeft()F
    .registers 2

    .line 277
    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mCornerBottomLeft:F

    return v0
.end method

.method public getCornerBottomRight()F
    .registers 2

    .line 288
    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mCornerBottomRight:F

    return v0
.end method

.method public getCornerTopLeft()F
    .registers 2

    .line 255
    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mCornerTopLeft:F

    return v0
.end method

.method public getCornerTopRight()F
    .registers 2

    .line 266
    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mCornerTopRight:F

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 2

    .line 155
    invoke-super {p0, p1}, Landroid/widget/ImageView;->onDraw(Landroid/graphics/Canvas;)V

    .line 156
    invoke-direct {p0}, Lcom/hozonauto/commonbase/rhelper/RImageView;->drawEmptyBitmap()V

    return-void
.end method

.method public setColorFilter()V
    .registers 3

    .line 147
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mColorFilter:Landroid/graphics/ColorFilter;

    if-eqz v0, :cond_b

    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_b

    .line 149
    invoke-virtual {v1, v0}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    :cond_b
    return-void
.end method

.method public setImageBitmap(Landroid/graphics/Bitmap;)V
    .registers 3

    const/4 v0, 0x0

    .line 106
    iput v0, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mResource:I

    .line 107
    invoke-static {p1}, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->fromBitmap(Landroid/graphics/Bitmap;)Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mDrawable:Landroid/graphics/drawable/Drawable;

    .line 108
    invoke-direct {p0}, Lcom/hozonauto/commonbase/rhelper/RImageView;->updateDrawableAttrs()V

    .line 109
    iget-object p1, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-super {p0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    .registers 3

    const/4 v0, 0x0

    .line 114
    iput v0, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mResource:I

    .line 115
    invoke-static {p1}, Lcom/hozonauto/commonbase/rhelper/rounded/RoundDrawable;->fromDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mDrawable:Landroid/graphics/drawable/Drawable;

    .line 116
    invoke-direct {p0}, Lcom/hozonauto/commonbase/rhelper/RImageView;->updateDrawableAttrs()V

    .line 117
    iget-object p1, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-super {p0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setImageResource(I)V
    .registers 3
    .param p1    # I
        .annotation build Landroidx/annotation/DrawableRes;
        .end annotation
    .end param

    .line 122
    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mResource:I

    if-eq v0, p1, :cond_14

    .line 123
    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mResource:I

    .line 124
    invoke-direct {p0}, Lcom/hozonauto/commonbase/rhelper/RImageView;->resolveResource()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mDrawable:Landroid/graphics/drawable/Drawable;

    .line 125
    invoke-direct {p0}, Lcom/hozonauto/commonbase/rhelper/RImageView;->updateDrawableAttrs()V

    .line 126
    iget-object p1, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-super {p0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_14
    return-void
.end method

.method public setImageTintList(Landroid/content/res/ColorStateList;)V
    .registers 4
    .param p1    # Landroid/content/res/ColorStateList;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 132
    invoke-super {p0, p1}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 133
    new-instance v0, Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {p1}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result p1

    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mTintMode:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, p1, v1}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mColorFilter:Landroid/graphics/ColorFilter;

    .line 134
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/rhelper/RImageView;->setColorFilter()V

    return-void
.end method

.method public setImageTintMode(Landroid/graphics/PorterDuff$Mode;)V
    .registers 2
    .param p1    # Landroid/graphics/PorterDuff$Mode;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 140
    invoke-super {p0, p1}, Landroid/widget/ImageView;->setImageTintMode(Landroid/graphics/PorterDuff$Mode;)V

    .line 141
    iput-object p1, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mTintMode:Landroid/graphics/PorterDuff$Mode;

    .line 142
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/rhelper/RImageView;->setColorFilter()V

    return-void
.end method

.method public setScaleType(Landroid/widget/ImageView$ScaleType;)V
    .registers 3

    .line 96
    invoke-super {p0, p1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 97
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mScaleType:Landroid/widget/ImageView$ScaleType;

    if-eq v0, p1, :cond_f

    .line 98
    iput-object p1, p0, Lcom/hozonauto/commonbase/rhelper/RImageView;->mScaleType:Landroid/widget/ImageView$ScaleType;

    .line 99
    invoke-direct {p0}, Lcom/hozonauto/commonbase/rhelper/RImageView;->updateDrawableAttrs()V

    .line 100
    invoke-virtual {p0}, Landroid/widget/ImageView;->invalidate()V

    :cond_f
    return-void
.end method
