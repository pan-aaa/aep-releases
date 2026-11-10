.class public Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;
.super Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;
.source "RTextViewHelper.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper<",
        "Landroid/widget/TextView;",
        ">;"
    }
.end annotation


# instance fields
.field protected mHasCheckedTextColor:Z

.field protected mHasPressedTextColor:Z

.field protected mHasSelectedTextColor:Z

.field protected mHasUnableTextColor:Z

.field private mIcon:Landroid/graphics/drawable/Drawable;

.field private mIconBottom:Landroid/graphics/drawable/Drawable;

.field private mIconHeight:I

.field private mIconHeightBottom:I

.field private mIconHeightLeft:I

.field private mIconHeightRight:I

.field private mIconHeightTop:I

.field private mIconLeft:Landroid/graphics/drawable/Drawable;

.field private mIconNormal:Landroid/graphics/drawable/Drawable;

.field private mIconNormalBottom:Landroid/graphics/drawable/Drawable;

.field private mIconNormalLeft:Landroid/graphics/drawable/Drawable;

.field private mIconNormalLeftId:I

.field private mIconNormalRight:Landroid/graphics/drawable/Drawable;

.field private mIconNormalTop:Landroid/graphics/drawable/Drawable;

.field private mIconRight:Landroid/graphics/drawable/Drawable;

.field private mIconTop:Landroid/graphics/drawable/Drawable;

.field private mIconWidth:I

.field private mIconWidthBottom:I

.field private mIconWidthLeft:I

.field private mIconWidthRight:I

.field private mIconWidthTop:I

.field protected mTextColorChecked:I

.field protected mTextColorNormal:I

.field protected mTextColorPressed:I

.field protected mTextColorSelected:I

.field protected mTextColorStateList:Landroid/content/res/ColorStateList;

.field protected mTextColorUnable:I

.field protected states:[[I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/widget/TextView;Landroid/util/AttributeSet;)V
    .registers 5

    .line 78
    invoke-direct {p0, p1, p2, p3}, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;-><init>(Landroid/content/Context;Landroid/view/View;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    .line 27
    iput-object p2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIcon:Landroid/graphics/drawable/Drawable;

    .line 42
    iput-object p2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconLeft:Landroid/graphics/drawable/Drawable;

    const/4 v0, 0x0

    .line 46
    iput v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconNormalLeftId:I

    .line 48
    iput-object p2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconTop:Landroid/graphics/drawable/Drawable;

    .line 51
    iput-object p2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconBottom:Landroid/graphics/drawable/Drawable;

    .line 54
    iput-object p2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconRight:Landroid/graphics/drawable/Drawable;

    .line 58
    iput v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mTextColorNormal:I

    .line 59
    iput v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mTextColorPressed:I

    .line 60
    iput v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mTextColorUnable:I

    .line 61
    iput v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mTextColorSelected:I

    .line 62
    iput v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mTextColorChecked:I

    const/4 p2, 0x6

    new-array p2, p2, [[I

    .line 64
    iput-object p2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->states:[[I

    .line 69
    iput-boolean v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mHasPressedTextColor:Z

    .line 70
    iput-boolean v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mHasUnableTextColor:Z

    .line 71
    iput-boolean v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mHasSelectedTextColor:Z

    .line 72
    iput-boolean v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mHasCheckedTextColor:Z

    .line 79
    invoke-direct {p0, p1, p3}, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->initAttributeSet(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private getDrawable(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/graphics/drawable/Drawable;
    .registers 4
    .param p3    # I
        .annotation build Landroidx/annotation/StyleableRes;
        .end annotation
    .end param

    .line 199
    invoke-virtual {p2, p3}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method private initAttributeSet(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 10
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    if-eqz p1, :cond_f6

    if-nez p2, :cond_6

    goto/16 :goto_f6

    .line 94
    :cond_6
    sget-object v0, Lcom/hozonauto/commonbase/R$styleable;->RTextView:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 97
    sget v0, Lcom/hozonauto/commonbase/R$styleable;->RTextView_icon_normal_left:I

    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->getDrawable(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconNormalLeft:Landroid/graphics/drawable/Drawable;

    .line 98
    sget v0, Lcom/hozonauto/commonbase/R$styleable;->RTextView_icon_normal_right:I

    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->getDrawable(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconNormalRight:Landroid/graphics/drawable/Drawable;

    .line 99
    sget v0, Lcom/hozonauto/commonbase/R$styleable;->RTextView_icon_normal_top:I

    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->getDrawable(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconNormalTop:Landroid/graphics/drawable/Drawable;

    .line 100
    sget v0, Lcom/hozonauto/commonbase/R$styleable;->RTextView_icon_normal_bottom:I

    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->getDrawable(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconNormalBottom:Landroid/graphics/drawable/Drawable;

    .line 102
    sget v0, Lcom/hozonauto/commonbase/R$styleable;->RTextView_android_drawableLeft:I

    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->getDrawable(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 103
    sget v1, Lcom/hozonauto/commonbase/R$styleable;->RTextView_android_drawableRight:I

    invoke-direct {p0, p1, p2, v1}, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->getDrawable(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 104
    sget v2, Lcom/hozonauto/commonbase/R$styleable;->RTextView_android_drawableTop:I

    invoke-direct {p0, p1, p2, v2}, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->getDrawable(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 105
    sget v3, Lcom/hozonauto/commonbase/R$styleable;->RTextView_android_drawableBottom:I

    invoke-direct {p0, p1, p2, v3}, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->getDrawable(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    .line 106
    sget v4, Lcom/hozonauto/commonbase/R$styleable;->RTextView_android_drawableStart:I

    invoke-direct {p0, p1, p2, v4}, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->getDrawable(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .line 107
    sget v5, Lcom/hozonauto/commonbase/R$styleable;->RTextView_android_drawableEnd:I

    invoke-direct {p0, p1, p2, v5}, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->getDrawable(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    .line 109
    sget v6, Lcom/hozonauto/commonbase/R$styleable;->RTextView_icon_src_normal:I

    invoke-direct {p0, p1, p2, v6}, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->getDrawable(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconNormal:Landroid/graphics/drawable/Drawable;

    if-eqz v4, :cond_5b

    move-object v0, v4

    :cond_5b
    if-eqz v5, :cond_5e

    move-object v1, v5

    :cond_5e
    if-eqz v0, :cond_62

    .line 113
    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconNormalLeft:Landroid/graphics/drawable/Drawable;

    :cond_62
    if-eqz v1, :cond_66

    .line 114
    iput-object v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconNormalRight:Landroid/graphics/drawable/Drawable;

    :cond_66
    if-eqz v2, :cond_6a

    .line 115
    iput-object v2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconNormalTop:Landroid/graphics/drawable/Drawable;

    :cond_6a
    if-eqz v3, :cond_6e

    .line 116
    iput-object v3, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconNormalBottom:Landroid/graphics/drawable/Drawable;

    .line 119
    :cond_6e
    sget p1, Lcom/hozonauto/commonbase/R$styleable;->RTextView_icon_width_left:I

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconWidthLeft:I

    .line 120
    sget p1, Lcom/hozonauto/commonbase/R$styleable;->RTextView_icon_height_left:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconHeightLeft:I

    .line 121
    sget p1, Lcom/hozonauto/commonbase/R$styleable;->RTextView_icon_width_right:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconWidthRight:I

    .line 122
    sget p1, Lcom/hozonauto/commonbase/R$styleable;->RTextView_icon_height_right:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconHeightRight:I

    .line 123
    sget p1, Lcom/hozonauto/commonbase/R$styleable;->RTextView_icon_width_bottom:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconWidthBottom:I

    .line 124
    sget p1, Lcom/hozonauto/commonbase/R$styleable;->RTextView_icon_height_bottom:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconHeightBottom:I

    .line 125
    sget p1, Lcom/hozonauto/commonbase/R$styleable;->RTextView_icon_width_top:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconWidthTop:I

    .line 126
    sget p1, Lcom/hozonauto/commonbase/R$styleable;->RTextView_icon_height_top:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconHeightTop:I

    .line 128
    sget p1, Lcom/hozonauto/commonbase/R$styleable;->RTextView_icon_width:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconWidth:I

    .line 129
    sget p1, Lcom/hozonauto/commonbase/R$styleable;->RTextView_icon_height:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconHeight:I

    .line 132
    sget p1, Lcom/hozonauto/commonbase/R$styleable;->RTextView_text_color_normal:I

    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mView:Landroid/view/View;

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v1

    invoke-virtual {p2, p1, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mTextColorNormal:I

    .line 133
    sget p1, Lcom/hozonauto/commonbase/R$styleable;->RTextView_text_color_pressed:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mTextColorPressed:I

    .line 134
    sget p1, Lcom/hozonauto/commonbase/R$styleable;->RTextView_text_color_unable:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mTextColorUnable:I

    .line 135
    sget p1, Lcom/hozonauto/commonbase/R$styleable;->RTextView_text_color_selected:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mTextColorSelected:I

    .line 136
    sget p1, Lcom/hozonauto/commonbase/R$styleable;->RTextView_text_color_checked:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mTextColorChecked:I

    .line 137
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 139
    invoke-direct {p0}, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->setup()V

    return-void

    .line 91
    :cond_f6
    :goto_f6
    invoke-direct {p0}, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->setup()V

    return-void
.end method

.method private setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    .registers 8

    const/4 v0, 0x0

    if-eqz p1, :cond_a

    .line 249
    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconWidthLeft:I

    iget v2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconHeightLeft:I

    invoke-virtual {p1, v0, v0, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    :cond_a
    if-eqz p2, :cond_13

    .line 251
    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconWidthRight:I

    iget v2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconHeightRight:I

    invoke-virtual {p2, v0, v0, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    :cond_13
    if-eqz p3, :cond_1c

    .line 253
    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconWidthTop:I

    iget v2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconHeightTop:I

    invoke-virtual {p3, v0, v0, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    :cond_1c
    if-eqz p4, :cond_25

    .line 255
    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconWidthBottom:I

    iget v2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconHeightBottom:I

    invoke-virtual {p4, v0, v0, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 257
    :cond_25
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mView:Landroid/view/View;

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, p1, p3, p2, p4}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private setIcon()V
    .registers 5

    .line 204
    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconHeightLeft:I

    if-nez v0, :cond_1a

    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconWidthLeft:I

    if-nez v0, :cond_1a

    .line 205
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconLeft:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_1a

    .line 206
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    iput v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconWidthLeft:I

    .line 207
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconLeft:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    iput v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconHeightLeft:I

    .line 210
    :cond_1a
    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconHeightRight:I

    if-nez v0, :cond_34

    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconWidthRight:I

    if-nez v0, :cond_34

    .line 211
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconRight:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_34

    .line 212
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    iput v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconWidthRight:I

    .line 213
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconRight:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    iput v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconHeightRight:I

    .line 216
    :cond_34
    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconHeightTop:I

    if-nez v0, :cond_4e

    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconWidthTop:I

    if-nez v0, :cond_4e

    .line 217
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconTop:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_4e

    .line 218
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    iput v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconWidthTop:I

    .line 219
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconTop:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    iput v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconHeightTop:I

    .line 222
    :cond_4e
    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconHeightBottom:I

    if-nez v0, :cond_68

    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconWidthBottom:I

    if-nez v0, :cond_68

    .line 223
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconBottom:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_68

    .line 224
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    iput v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconWidthBottom:I

    .line 225
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconBottom:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    iput v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconHeightBottom:I

    .line 230
    :cond_68
    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconHeight:I

    if-nez v0, :cond_82

    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconWidth:I

    if-nez v0, :cond_82

    .line 231
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIcon:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_82

    .line 232
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    iput v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconWidth:I

    .line 233
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIcon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    iput v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconHeight:I

    .line 236
    :cond_82
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconLeft:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconRight:Landroid/graphics/drawable/Drawable;

    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconTop:Landroid/graphics/drawable/Drawable;

    iget-object v3, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconBottom:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private setup()V
    .registers 6

    .line 166
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconNormal:Landroid/graphics/drawable/Drawable;

    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIcon:Landroid/graphics/drawable/Drawable;

    .line 167
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconNormalLeft:Landroid/graphics/drawable/Drawable;

    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconLeft:Landroid/graphics/drawable/Drawable;

    .line 168
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconNormalRight:Landroid/graphics/drawable/Drawable;

    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconRight:Landroid/graphics/drawable/Drawable;

    .line 169
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconNormalTop:Landroid/graphics/drawable/Drawable;

    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconTop:Landroid/graphics/drawable/Drawable;

    .line 170
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconNormalBottom:Landroid/graphics/drawable/Drawable;

    iput-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconBottom:Landroid/graphics/drawable/Drawable;

    .line 173
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->states:[[I

    const/4 v1, 0x1

    new-array v2, v1, [I

    const v3, -0x101009e

    const/4 v4, 0x0

    aput v3, v2, v4

    aput-object v2, v0, v4

    new-array v2, v1, [I

    const v3, 0x101009c

    aput v3, v2, v4

    .line 174
    aput-object v2, v0, v1

    new-array v2, v1, [I

    const v3, 0x10100a7

    aput v3, v2, v4

    const/4 v3, 0x2

    .line 175
    aput-object v2, v0, v3

    new-array v2, v1, [I

    const v3, 0x10100a0

    aput v3, v2, v4

    const/4 v3, 0x3

    .line 176
    aput-object v2, v0, v3

    new-array v2, v1, [I

    const v3, 0x10100a1

    aput v3, v2, v4

    const/4 v3, 0x4

    .line 177
    aput-object v2, v0, v3

    new-array v2, v1, [I

    const v3, 0x101009e

    aput v3, v2, v4

    const/4 v3, 0x5

    .line 178
    aput-object v2, v0, v3

    .line 181
    invoke-direct {p0, v1}, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->setupDefaultValue(Z)V

    .line 184
    invoke-virtual {p0}, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->setTextColor()V

    .line 187
    invoke-direct {p0}, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->setIcon()V

    return-void
.end method

.method private setupDefaultValue(Z)V
    .registers 4

    if-eqz p1, :cond_27

    .line 145
    iget p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mTextColorPressed:I

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_a

    move p1, v0

    goto :goto_b

    :cond_a
    move p1, v1

    :goto_b
    iput-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mHasPressedTextColor:Z

    .line 146
    iget p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mTextColorUnable:I

    if-eqz p1, :cond_13

    move p1, v0

    goto :goto_14

    :cond_13
    move p1, v1

    :goto_14
    iput-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mHasUnableTextColor:Z

    .line 147
    iget p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mTextColorSelected:I

    if-eqz p1, :cond_1c

    move p1, v0

    goto :goto_1d

    :cond_1c
    move p1, v1

    :goto_1d
    iput-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mHasSelectedTextColor:Z

    .line 148
    iget p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mTextColorChecked:I

    if-eqz p1, :cond_24

    goto :goto_25

    :cond_24
    move v0, v1

    :goto_25
    iput-boolean v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mHasCheckedTextColor:Z

    .line 151
    :cond_27
    iget-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mHasPressedTextColor:Z

    if-nez p1, :cond_2f

    iget p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mTextColorNormal:I

    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mTextColorPressed:I

    .line 152
    :cond_2f
    iget-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mHasUnableTextColor:Z

    if-nez p1, :cond_37

    iget p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mTextColorNormal:I

    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mTextColorUnable:I

    .line 153
    :cond_37
    iget-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mHasSelectedTextColor:Z

    if-nez p1, :cond_3f

    iget p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mTextColorNormal:I

    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mTextColorSelected:I

    .line 154
    :cond_3f
    iget-boolean p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mHasCheckedTextColor:Z

    if-nez p1, :cond_47

    iget p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mTextColorNormal:I

    iput p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mTextColorChecked:I

    :cond_47
    return-void
.end method


# virtual methods
.method public applySkin()V
    .registers 3

    .line 298
    iget v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconNormalLeftId:I

    if-eqz v0, :cond_d

    .line 300
    iget-object v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mContext:Landroid/content/Context;

    invoke-static {v1, v0}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->setIconNormalLeft(Landroid/graphics/drawable/Drawable;)Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;

    :cond_d
    return-void
.end method

.method public onGlobalLayout()V
    .registers 2

    .line 270
    invoke-super {p0}, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->onGlobalLayout()V

    .line 272
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mView:Landroid/view/View;

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getPaddingLeft()I

    .line 273
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mView:Landroid/view/View;

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getPaddingRight()I

    .line 274
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mView:Landroid/view/View;

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getPaddingTop()I

    .line 275
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mView:Landroid/view/View;

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getPaddingBottom()I

    return-void
.end method

.method public setIconNormalLeft(Landroid/graphics/drawable/Drawable;)Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;
    .registers 2

    .line 282
    iput-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconNormalLeft:Landroid/graphics/drawable/Drawable;

    .line 283
    iput-object p1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mIconLeft:Landroid/graphics/drawable/Drawable;

    .line 284
    invoke-direct {p0}, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->setIcon()V

    return-object p0
.end method

.method protected setTextColor()V
    .registers 4

    const/4 v0, 0x6

    new-array v0, v0, [I

    .line 262
    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mTextColorUnable:I

    const/4 v2, 0x0

    aput v1, v0, v2

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mTextColorPressed:I

    const/4 v2, 0x1

    aput v1, v0, v2

    const/4 v2, 0x2

    aput v1, v0, v2

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mTextColorChecked:I

    const/4 v2, 0x3

    aput v1, v0, v2

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mTextColorSelected:I

    const/4 v2, 0x4

    aput v1, v0, v2

    iget v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mTextColorNormal:I

    const/4 v2, 0x5

    aput v1, v0, v2

    .line 263
    new-instance v1, Landroid/content/res/ColorStateList;

    iget-object v2, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->states:[[I

    invoke-direct {v1, v2, v0}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    iput-object v1, p0, Lcom/hozonauto/commonbase/rhelper/helper/RTextViewHelper;->mTextColorStateList:Landroid/content/res/ColorStateList;

    .line 264
    iget-object v0, p0, Lcom/hozonauto/commonbase/rhelper/helper/RBaseHelper;->mView:Landroid/view/View;

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    return-void
.end method
